import 'package:cryptography/cryptography.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../services/supabase_providers.dart';
import '../session/session_providers.dart';
import 'e2ee_service.dart';

/// E2EE anahtar yönetimi: cihaz anahtarı, partnerin açık anahtarı ve çift anahtarı.
///
/// Akış: bir partner uygulamada kendi açık anahtarını görür (Ayarlar →
/// Şifreleme anahtarları), diğeri aynı ekranda o anahtarı yapıştırıp kaydeder.
/// Anahtarlar cihazın şifreli deposunda tutulur, sunucuya gönderilmez.

const _storage = FlutterSecureStorage();
const partnerAnahtarAdi = 'e2ee-partner-acik';

final e2eeServiceProvider = Provider<E2eeService>((ref) => E2eeService());

/// Partnerin açık anahtarı (base64) - bir kez paylaşılır.
final partnerAcikAnahtarProvider = FutureProvider<String?>((ref) async {
  return _storage.read(key: partnerAnahtarAdi);
});

/// Ortak çift anahtarı; partner anahtarı yoksa null (o zaman şifreleme yapılmaz).
final ciftAnahtariProvider = FutureProvider<SecretKey?>((ref) async {
  final partner = await ref.watch(partnerAcikAnahtarProvider.future);
  if (partner == null || partner.isEmpty) return null;
  return ref.watch(e2eeServiceProvider).ciftAnahtari(partner);
});

Future<void> partnerAnahtarKaydet(String anahtar) => _storage.write(key: partnerAnahtarAdi, value: anahtar.trim());

Future<void> partnerAnahtarSil() => _storage.delete(key: partnerAnahtarAdi);

/// Metinleri çift anahtarıyla şifreler/çözer.
/// Anahtar yoksa düz metin döner (eski kayıtlar ve anahtarsız cihazlar çalışmaya devam eder).
class SifreYardim {
  SifreYardim(this._ref);

  final Ref _ref;
  static const onEk = 'e2e:';

  Future<String> sifrele(String metin) async {
    final anahtar = await _ref.read(ciftAnahtariProvider.future);
    if (anahtar == null) return metin;
    return onEk + await _ref.read(e2eeServiceProvider).metinSifrele(metin, anahtar);
  }

  Future<String> coz(String deger) async {
    if (!deger.startsWith(onEk)) return deger; // eski düz metin
    final anahtar = await _ref.read(ciftAnahtariProvider.future);
    if (anahtar == null) return deger;
    try {
      return await _ref.read(e2eeServiceProvider).metinCoz(deger.substring(onEk.length), anahtar);
    } catch (_) {
      return deger;
    }
  }
}

final sifreleYardimProvider = Provider<SifreYardim>((ref) => SifreYardim(ref));

/// Uygulama açılınca anahtarları otomatik paylaş:
/// kendi açık anahtarını sunucuya yazar, partnerinkini indirir.
/// Özel anahtar cihazda kalır; sunucu yalnızca açık anahtarı görür.
final e2eeSenkronProvider = FutureProvider<void>((ref) async {
  final uid = ref.watch(currentUidProvider);
  final partner = ref.watch(partnerIdProvider);
  if (uid == null || partner == null) return;

  final supabase = ref.watch(supabaseProvider);
  final servis = ref.watch(e2eeServiceProvider);
  final benim = await servis.acikAnahtarim();

  await supabase.from("e2ee_public_keys").upsert({
    "user_id": uid,
    "public_key": benim,
    "updated_at": DateTime.now().toUtc().toIso8601String(),
  });

  final satir = await supabase.from("e2ee_public_keys").select("public_key").eq("user_id", partner).maybeSingle();
  final anahtar = satir?["public_key"] as String?;
  if (anahtar != null && anahtar.isNotEmpty) {
    final mevcut = await _storage.read(key: partnerAnahtarAdi);
    if (mevcut != anahtar) {
      await _storage.write(key: partnerAnahtarAdi, value: anahtar);
      ref.invalidate(partnerAcikAnahtarProvider);
      ref.invalidate(ciftAnahtariProvider);
    }
  }
});
