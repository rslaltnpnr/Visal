import 'dart:convert';
import 'dart:typed_data';

import 'package:cryptography/cryptography.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// E2EE anahtarlarının saklandığı küçük depo arayüzü.
/// Üretimde [GuvenliDepo], testlerde bellek içi bir uygulama kullanılır.
abstract class E2eeDepo {
  Future<String?> oku(String anahtar);
  Future<void> yaz(String anahtar, String deger);
}

/// Cihazın şifreli deposu (Android Keystore / iOS Keychain).
class GuvenliDepo implements E2eeDepo {
  const GuvenliDepo([this._depo = const FlutterSecureStorage()]);
  final FlutterSecureStorage _depo;

  @override
  Future<String?> oku(String anahtar) => _depo.read(key: anahtar);

  @override
  Future<void> yaz(String anahtar, String deger) => _depo.write(key: anahtar, value: deger);
}

/// Uçtan uca şifreleme (E2EE) çekirdeği.
///
/// - Her cihaz bir X25519 anahtar çifti üretir; özel anahtar cihazda kalır,
///   sunucuya asla gitmez.
/// - Partnerin açık anahtarıyla ECDH + HKDF üzerinden ortak "çift anahtarı"
///   türetilir: iki taraf da aynı anahtarı bulur.
/// - Metin ve dosyalar AES-GCM ile şifrelenir; sunucu yalnızca şifreli veri görür.
class E2eeService {
  E2eeService({E2eeDepo? depo}) : _depo = depo ?? const GuvenliDepo();

  final E2eeDepo _depo;
  static const _ozelAnahtarAdi = 'e2ee-ozel-anahtar';
  static const _bilgi = 'visal-e2ee-v1';

  final _algoritma = X25519();
  final _aes = AesGcm.with256bits();

  // ---------- anahtarlar ----------

  /// Cihazın kalıcı anahtar çifti (ilk çağrıda üretilir, sonra hatırlanır).
  Future<SimpleKeyPair> anahtarCifti() async {
    final kayitli = await _depo.oku(_ozelAnahtarAdi);
    if (kayitli != null) {
      return _algoritma.newKeyPairFromSeed(base64Decode(kayitli));
    }
    final cift = await _algoritma.newKeyPair();
    final tohum = await cift.extractPrivateKeyBytes();
    await _depo.yaz(_ozelAnahtarAdi, base64Encode(tohum));
    return cift;
  }

  /// QR kod / paylaşım için cihazın açık anahtarı (base64).
  Future<String> acikAnahtarim() async {
    final cift = await anahtarCifti();
    final acik = await cift.extractPublicKey();
    return base64Encode(acik.bytes);
  }

  /// Partnerin açık anahtarından çift anahtarını türetir.
  /// İki taraf da aynı anahtara ulaşır (test edilir).
  Future<SecretKey> ciftAnahtari(String partnerAcikAnahtar) async {
    final benim = await anahtarCifti();
    final partner = SimplePublicKey(base64Decode(partnerAcikAnahtar), type: KeyPairType.x25519);
    final ortak = await _algoritma.sharedSecretKey(keyPair: benim, remotePublicKey: partner);
    final hkdf = Hkdf(hmac: Hmac.sha256(), outputLength: 32);
    return hkdf.deriveKey(secretKey: ortak, nonce: const [], info: utf8.encode(_bilgi));
  }

  // ---------- metin ----------

  /// Metni şifreler: base64(nonce + ciphertext + mac).
  Future<String> metinSifrele(String metin, SecretKey anahtar) async {
    final kutu = await _aes.encrypt(utf8.encode(metin), secretKey: anahtar);
    return base64Encode([...kutu.nonce, ...kutu.cipherText, ...kutu.mac.bytes]);
  }

  /// Şifreli metni çözer; anahtar yanlışsa hata fırlatır.
  Future<String> metinCoz(String sifreli, SecretKey anahtar) async {
    final acik = await _aes.decrypt(_kutu(base64Decode(sifreli)), secretKey: anahtar);
    return utf8.decode(acik);
  }

  // ---------- dosya / bayt ----------

  /// Dosya baytlarını şifreler (fotoğraf, video, ses, kapsül içerikleri).
  Future<Uint8List> baytSifrele(List<int> bayt, SecretKey anahtar) async {
    final kutu = await _aes.encrypt(bayt, secretKey: anahtar);
    return Uint8List.fromList([...kutu.nonce, ...kutu.cipherText, ...kutu.mac.bytes]);
  }

  Future<Uint8List> baytCoz(List<int> sifreli, SecretKey anahtar) async {
    return Uint8List.fromList(await _aes.decrypt(_kutu(sifreli), secretKey: anahtar));
  }

  // ---------- kurtarma ----------

  /// Cihaz anahtarının kurtarma kodu (base64url). Başka bir cihaza girerek
  /// aynı kimliği geri kurabilirsin. Kimseyle paylaşma - anahtarın kendisidir.
  Future<String> kurtarmaKodu() async {
    final cift = await anahtarCifti();
    return base64UrlEncode(await cift.extractPrivateKeyBytes());
  }

  /// Kurtarma kodundan anahtarı geri yükler. Geçersizse false döner.
  Future<bool> kurtarmadanKur(String kod) async {
    try {
      final tohum = base64Url.decode(kod.trim());
      if (tohum.length != 32) return false;
      await _depo.yaz(_ozelAnahtarAdi, base64Encode(tohum));
      return true;
    } catch (_) {
      return false;
    }
  }

  // ---------- yardımcı ----------

  /// nonce(12) + içerik + mac(16) dizisini SecretBox'a çevirir.
  SecretBox _kutu(List<int> ham) {
    const nonceUzunluk = 12;
    const macUzunluk = 16;
    if (ham.length <= nonceUzunluk + macUzunluk) {
      throw ArgumentError('Şifreli veri çok kısa.');
    }
    return SecretBox(
      ham.sublist(nonceUzunluk, ham.length - macUzunluk),
      nonce: ham.sublist(0, nonceUzunluk),
      mac: Mac(ham.sublist(ham.length - macUzunluk)),
    );
  }
}
