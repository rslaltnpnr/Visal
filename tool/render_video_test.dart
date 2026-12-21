// Gerçek uygulama ekranlarından video kareleri üretir (ekran kaydı engeline takılmadan):
//   flutter test tool/render_video_test.dart --update-goldens
// Kareler tool/frames/ altına yazılır; ffmpeg ile birleştirilir.
import 'dart:io';

import 'package:flutter/material.dart';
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
import 'package:flutter/services.dart';
import 'package:visal/features/questions/domain/question_bank.dart';
import 'package:visal/l10n/gen/app_localizations.dart';

Future<void> loadAppFonts() async {
  final loader = FontLoader('PlusJakartaSans');
  for (final w in ['Light', 'Regular', 'Medium', 'SemiBold', 'Bold']) {
    loader.addFont(rootBundle.load('assets/fonts/PlusJakartaSans-$w.ttf'));
  }
  await loader.load();
  final icons = FontLoader('MaterialIcons')..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
  await icons.load();
}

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
    UpcomingItem(
      title: 'Yıldönümü',
      date: _now.add(const Duration(days: 23)),
      icon: Icons.favorite_rounded,
      color: const Color(0xFFE7A7B1),
    ),
    UpcomingItem(
      title: 'Doğum günü',
      date: _now.add(const Duration(days: 59)),
      icon: Icons.card_giftcard_rounded,
      color: const Color(0xFFB68AA0),
    ),
  ]),
  myMoodProvider.overrideWith((ref) => Stream.value(null)),
  partnerMoodProvider.overrideWith((ref) => Stream.value(Mood(uid: 'u2', day: 'x', emoji: '😊', createdAt: DateTime.now()))),
  onThisDayProvider.overrideWith((ref) => Stream.value(const [])),
];

Widget _app(Widget child, {bool dark = true}) => ProviderScope(
      overrides: _overrides,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light(),
        darkTheme: AppTheme.dark(),
        themeMode: dark ? ThemeMode.dark : ThemeMode.light,
        locale: const Locale('tr'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: child,
      ),
    );

void main() {
  setUpAll(() async {
    await loadAppFonts();
    await initializeDateFormatting('tr_TR');
    Directory('tool/frames').createSync(recursive: true);
  });

  testWidgets('video kareleri', (tester) async {
    tester.view.physicalSize = const Size(393 * 2, 852 * 2);
    tester.view.devicePixelRatio = 2;
    tester.view.padding = const FakeViewPadding(top: 47 * 2, bottom: 34 * 2);

    var kare = 0;

    Future<void> yakala(int adet, {Future<void> Function(int i)? once}) async {
      for (var i = 0; i < adet; i++) {
        if (once != null) await once(i);
        await tester.pump(const Duration(milliseconds: 33));
        final ad = 'kare_${kare.toString().padLeft(3, '0')}';
        await expectLater(find.byType(MaterialApp), matchesGoldenFile('frames/$ad.png'));
        kare++;
      }
    }

    // 1) Hoş geldin ekranı - 1 sn
    await tester.pumpWidget(_app(const WelcomeScreen()));
    await tester.pump(const Duration(seconds: 1));
    await yakala(30);

    // 2) Ana ekran (koyu) - yukarı ve aşağı kaydırma
    await tester.pumpWidget(_app(const HomeScreen()));
    await tester.pump(const Duration(seconds: 1));
    await yakala(30);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -220));
    await yakala(24);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -320));
    await yakala(24);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, 520));
    await yakala(20);

    // 3) Ana ekran (açık tema)
    await tester.pumpWidget(_app(const HomeScreen(), dark: false));
    await tester.pump(const Duration(seconds: 1));
    await yakala(26);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -260));
    await yakala(18);
  });
}
