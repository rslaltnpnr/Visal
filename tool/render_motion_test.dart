// Ekran kaydı hissi veren hareketli simülasyon kareleri:
//   flutter test tool/render_motion_test.dart --update-goldens --dart-define=EKRAN=sohbet
// İngilizce sürüm:  ... --dart-define=DIL=en
// Kareler tool/hareketli/<EKRAN>(-en)/ altına yazılır.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:visal/features/auth/presentation/launch_screen.dart';
import 'package:visal/features/auth/presentation/onboarding_screen.dart';

import 'hareketli_simler.dart';
import 'test_hazirlik.dart';

const _ekran = String.fromEnvironment('EKRAN', defaultValue: 'sohbet');
const _dil = String.fromEnvironment('DIL', defaultValue: 'tr');

void main() {
  final klasor = 'hareketli/$_ekran${_dil == 'en' ? '-en' : ''}';

  setUpAll(() async {
    await simFontlari();
    await initializeDateFormatting('tr_TR');
    Directory('tool/$klasor').createSync(recursive: true);
  });

  testWidgets('hareketli $_ekran ($_dil)', (tester) async {
    tester.view.physicalSize = const Size(720, 1500);
    tester.view.devicePixelRatio = 2;
    tester.view.padding = FakeViewPadding.zero;

    final icerik = switch (_ekran) {
      'planlar' => const HareketliPlanlar(),
      'profil' => const HareketliProfil(),
      'kapsul' => const HareketliKapsul(),
      'ayarlar' => const HareketliAyarlar(),
      'soru' => const HareketliSoru(),
      'anilar' => const HareketliAnilar(),
      'bildirimler' => const HareketliBildirimler(),
      'giris' => const HareketliGiris(),
      'onboarding' => const OnboardingScreen(),
      'eslesme' => const HareketliEslesme(),
      'acilis' => const LaunchScreen(),
      'kayit' => const HareketliKayit(),
      'hikayemiz' => const HareketliHikayemiz(),
      'kapsuldetay' => const HareketliKapsulDetay(),
      'anidetay' => const HareketliAniDetay(),
      'kilit' => const HareketliKilit(),
      'planeditor' => const HareketliPlanEditor(),
      'tema' => const HareketliTema(),
      'sorular' => const HareketliSorular(),
      'profilduzenle' => const HareketliProfilDuzenle(),
      'iliskimiz' => const HareketliIlikimiz(),
      'gizlilik' => const HareketliGizlilik(),
      'partneryonetimi' => const HareketliPartnerYonetimi(),
      'hesap' => const HareketliHesap(),
      'bildirimayarlari' => const HareketliBildirimAyarlari(),
      'anieditor' => const HareketliAniEditor(),
      'kutlama' => const HareketliKutlama(),
      'qrtarama' => const HareketliQrTarama(),
      'uygulamakilidi' => const HareketliUygulamaKilidi(),
      _ => const HareketliSohbet(),
    };

    await tester.pumpWidget(simApp(icerik, dil: Locale(_dil)));
    await tester.pump(const Duration(milliseconds: 300));

    for (var i = 0; i < 300; i++) {
      // Gerçek ekranlarda gerçek etkileşim: onboarding sayfalarını kaydır.
      if (_ekran == 'onboarding') {
        if (i == 60) await tester.drag(find.byType(PageView), const Offset(-320, 0));
        if (i == 170) await tester.drag(find.byType(PageView), const Offset(-320, 0));
      }
      await tester.pump(const Duration(milliseconds: 33));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('$klasor/kare_${i.toString().padLeft(3, '0')}.png'),
      );
    }
  });
}
