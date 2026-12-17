import 'dart:convert';

import 'package:cryptography/cryptography.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:visal/core/security/e2ee_service.dart';

/// Bellek içi depo (testte cihaz deposu yerine).
class BellekDeposu implements E2eeDepo {
  final _veri = <String, String>{};

  @override
  Future<String?> oku(String anahtar) async => _veri[anahtar];

  @override
  Future<void> yaz(String anahtar, String deger) async => _veri[anahtar] = deger;
}

void main() {
  late E2eeService ali;
  late E2eeService ayse;

  setUp(() {
    ali = E2eeService(depo: BellekDeposu());
    ayse = E2eeService(depo: BellekDeposu());
  });

  test('iki cihaz aynı çift anahtarını türetir', () async {
    final aliAcik = await ali.acikAnahtarim();
    final ayseAcik = await ayse.acikAnahtarim();
    final aliAnahtar = await ali.ciftAnahtari(ayseAcik);
    final ayseAnahtar = await ayse.ciftAnahtari(aliAcik);
    expect(await aliAnahtar.extract(), await ayseAnahtar.extract());
  });

  test('metin şifrelenir ve çözülür', () async {
    final anahtar = await ali.ciftAnahtari(await ayse.acikAnahtarim());
    const mesaj = 'Günaydın hayatım ❤️';
    final sifreli = await ali.metinSifrele(mesaj, anahtar);
    expect(sifreli, isNot(contains('Günaydın')));
    expect(await ayse.metinCoz(sifreli, anahtar), mesaj);
  });

  test('dosya baytları şifrelenir ve çözülür', () async {
    final anahtar = await ali.ciftAnahtari(await ayse.acikAnahtarim());
    final dosya = [...utf8.encode('gizli fotoğraf verisi'), ...List.filled(1000, 7)];
    final sifreli = await ali.baytSifrele(dosya, anahtar);
    expect(sifreli.length, dosya.length + 28); // nonce + mac
    expect(await ayse.baytCoz(sifreli, anahtar), dosya);
  });

  test('yanlış anahtar içeriği çözemez', () async {    final dogru = await ali.ciftAnahtari(await ayse.acikAnahtarim());
    final yabanci = E2eeService(depo: BellekDeposu());
    final digeri = E2eeService(depo: BellekDeposu());
    final yanlis = await yabanci.ciftAnahtari(await digeri.acikAnahtarim());

    final sifreli = await ali.metinSifrele('sır', dogru);
    expect(() => ali.metinCoz(sifreli, yanlis), throwsA(isA<SecretBoxAuthenticationError>()));
  });

  test('kurtarma kodu anahtarı geri yükler', () async {
    final kod = await ali.kurtarmaKodu();
    final yeniCihaz = E2eeService(depo: BellekDeposu());
    expect(await yeniCihaz.kurtarmadanKur(kod), isTrue);
    // Aynı kimlik geri geldi: partnerle aynı çift anahtarı türetilir.
    final ayseAcik = await ayse.acikAnahtarim();
    final a = await ali.ciftAnahtari(ayseAcik);
    final b = await yeniCihaz.ciftAnahtari(ayseAcik);
    expect(await a.extract(), await b.extract());
  });
}
