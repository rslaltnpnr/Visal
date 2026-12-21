// Uygulama içinden farklı görüntüler: dil × tema × kaydırma konumu matrisi.
//   flutter test tool/render_gallery_test.dart --update-goldens
// Görseller tool/gorseller/ altına yazılır.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:visal/core/session/session_providers.dart';
import 'package:visal/core/theme/app_theme.dart';
import 'package:visal/features/auth/domain/app_user.dart';
import 'package:visal/features/auth/presentation/welcome_screen.dart';
import 'package:visal/features/calendar/data/plans_repository.dart';
import 'package:visal/features/calendar/domain/plan_models.dart';
import 'package:visal/features/home/presentation/home_screen.dart';
import 'package:visal/features/memories/data/memories_repository.dart';
import 'package:visal/features/pairing/domain/couple.dart';
import 'package:visal/features/profile/data/profile_repository.dart';
import 'package:visal/features/questions/data/questions_repository.dart';
import 'package:visal/features/questions/domain/question.dart';
import 'package:visal/features/questions/domain/question_bank.dart';
import 'package:visal/l10n/gen/app_localizations.dart';

import 'sohbet_sim.dart';
import 'ekran_simler.dart';

final _now = DateTime.now();

final _overrides = [
  currentUidProvider.overrideWithValue('u1'),
  partnerIdProvider.overrideWithValue('u2'),
  coupleIdProvider.overrideWithValue('c1'),
  currentUserProvider.overrideWith((ref) => Stream.value(const AppUser(uid: 'u1', name: 'Kaan', email: 'k@visal.app'))),
  coupleProvider.overrideWith((ref) => Stream.value(Couple(
        id: 'c1',
        members: const ['u1', 'u2'],
        relationshipStartDate: _now.subtract(const Duration(days: 482)),
      ))),
  partnerProfileProvider.overrideWithValue(const MemberProfile(uid: 'u2', name: 'Selin')),
  unreadInboxProvider.overrideWithValue(true),
  memoryCountProvider.overrideWith((ref) async => 36),
  eventCountProvider.overrideWith((ref) async => 5),
  dailyQuestionIdProvider.overrideWith((ref) async => 'd_x'),
  questionProvider.overrideWith((ref, id) => Stream.value(const CoupleQuestion(
        id: 'd_x',
        text: 'Birlikte tekrar yaşamak istediğin gün hangisi?',
        category: QuestionCategory.romantic,
      ))),
  upcomingProvider.overrideWithValue([
    UpcomingItem(title: 'Yıldönümü', date: _now.add(const Duration(days: 23)), icon: Icons.favorite_rounded, color: const Color(0xFFE7A7B1)),
    UpcomingItem(title: 'Doğum günü', date: _now.add(const Duration(days: 59)), icon: Icons.card_giftcard_rounded, color: const Color(0xFFB68AA0)),
  ]),
  myMoodProvider.overrideWith((ref) => Stream.value(null)),
  partnerMoodProvider.overrideWith((ref) => Stream.value(Mood(uid: 'u2', day: 'x', emoji: '😊', createdAt: DateTime.now()))),
  onThisDayProvider.overrideWith((ref) => Stream.value(const [])),
];

Future<void> loadAppFonts() async {
  final loader = FontLoader('PlusJakartaSans');
  for (final w in ['Light', 'Regular', 'Medium', 'SemiBold', 'Bold']) {
    loader.addFont(rootBundle.load('assets/fonts/PlusJakartaSans-$w.ttf'));
  }
  await loader.load();
  final icons = FontLoader('MaterialIcons')..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
  await icons.load();
  // Test ortamında emoji fontu yok; Windows'tan yükleyip kutuları gideriyoruz.
  try {
    final emoji = File(r'C:\Windows\Fonts\seguiemj.ttf');
    if (emoji.existsSync()) {
      final emojiLoader = FontLoader('PlusJakartaSans')
        ..addFont(Future.value(ByteData.sublistView(emoji.readAsBytesSync())));
      await emojiLoader.load();
    }
  } catch (_) {}
}

Widget _app(Widget child, {required bool koyu, required Locale dil}) => ProviderScope(
      overrides: _overrides,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: koyu ? ThemeMode.dark : ThemeMode.light,
        locale: dil,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: child,
      ),
    );

void main() {
  setUpAll(() async {
    await loadAppFonts();
    await initializeDateFormatting('tr_TR');
    Directory('tool/gorseller').createSync(recursive: true);
  });

  testWidgets('ekran galerisi', (tester) async {
    tester.view.physicalSize = const Size(720, 1500);
    tester.view.devicePixelRatio = 2;
    tester.view.padding = FakeViewPadding.zero;

    var sayi = 0;

    // 1) Hoş geldin ekranı - iki dil
    for (final dil in const [Locale('tr'), Locale('en')]) {
      await tester.pumpWidget(_app(const WelcomeScreen(), koyu: true, dil: dil));
      await tester.pump(const Duration(seconds: 2));
      await expectLater(find.byType(MaterialApp), matchesGoldenFile('gorseller/g${sayi.toString().padLeft(3, '0')}_hosgeldin_${dil.languageCode}.png'));
      sayi++;
    }

    // 1b) Sohbet ekranı (gerçek balon bileşenleriyle) - koyu ve açık
    for (final koyu in const [true, false]) {
      await tester.pumpWidget(_app(const SohbetSim(), koyu: koyu, dil: const Locale('tr')));
      await tester.pump(const Duration(milliseconds: 600));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('gorseller/g${sayi.toString().padLeft(3, '0')}_sohbet_${koyu ? "koyu" : "acik"}.png'),
      );
      sayi++;
    }

    // 1c) Diğer ekran simülasyonları (koyu + açık)
    final simler = <(String, Widget)>[
      ('kapsul', const KapsulSim()),
      ('planlar', const PlanlarSim()),
      ('profil', const ProfilSim()),
      ('ayarlar', const AyarlarSim()),
      ('sorudetay', const SoruDetaySim()),
    ];
    for (final (ad, sim) in simler) {
      for (final koyu in const [true, false]) {
        await tester.pumpWidget(_app(sim, koyu: koyu, dil: const Locale('tr')));
        await tester.pump(const Duration(milliseconds: 600));
        await expectLater(
          find.byType(MaterialApp),
          matchesGoldenFile('gorseller/g${sayi.toString().padLeft(3, '0')}_$ad${koyu ? "" : "_acik"}.png'),
        );
        sayi++;
      }
    }

    // 2) Ana ekran matrisi: dil × tema × kaydırma konumu
    for (final dil in const [Locale('tr'), Locale('en')]) {
      for (final koyu in const [true, false]) {
        for (var i = 0; i < 28; i++) {
          await tester.pumpWidget(_app(const HomeScreen(), koyu: koyu, dil: dil));
          await tester.pump(const Duration(milliseconds: 600));
          if (i > 0) {
            await tester.drag(find.byType(Scrollable).first, Offset(0, -100.0 * i));
            await tester.pump(const Duration(milliseconds: 600));
          }
          await expectLater(
            find.byType(MaterialApp),
            matchesGoldenFile('gorseller/g${sayi.toString().padLeft(3, '0')}_ana_${dil.languageCode}_${koyu ? "koyu" : "acik"}_$i.png'),
          );
          sayi++;
        }
      }
    }
  });
}
