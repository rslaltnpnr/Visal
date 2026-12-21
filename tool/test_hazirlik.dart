// Simülasyon testleri için ortak hazırlık: sahte oturum verileri, fontlar, uygulama kabuğu.
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:visal/core/session/session_providers.dart';
import 'package:visal/core/theme/app_theme.dart';
import 'package:visal/features/auth/domain/app_user.dart';
import 'package:visal/features/calendar/data/plans_repository.dart';
import 'package:visal/features/calendar/domain/plan_models.dart';
import 'package:visal/features/memories/data/memories_repository.dart';
import 'package:visal/features/pairing/domain/couple.dart';
import 'package:visal/features/profile/data/profile_repository.dart';
import 'package:visal/features/questions/data/questions_repository.dart';
import 'package:visal/features/questions/domain/question.dart';
import 'package:visal/features/questions/domain/question_bank.dart';
import 'package:visal/l10n/gen/app_localizations.dart';

final simdi = DateTime.now();

final simOverrides = [
  currentUidProvider.overrideWithValue('u1'),
  partnerIdProvider.overrideWithValue('u2'),
  coupleIdProvider.overrideWithValue('c1'),
  currentUserProvider.overrideWith((ref) => Stream.value(const AppUser(uid: 'u1', name: 'Kaan', email: 'k@visal.app'))),
  coupleProvider.overrideWith((ref) => Stream.value(Couple(
        id: 'c1',
        members: const ['u1', 'u2'],
        relationshipStartDate: simdi.subtract(const Duration(days: 482)),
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
    UpcomingItem(title: 'Yıldönümü', date: simdi.add(const Duration(days: 23)), icon: Icons.favorite_rounded, color: const Color(0xFFE7A7B1)),
    UpcomingItem(title: 'Doğum günü', date: simdi.add(const Duration(days: 59)), icon: Icons.card_giftcard_rounded, color: const Color(0xFFB68AA0)),
  ]),
  myMoodProvider.overrideWith((ref) => Stream.value(null)),
  partnerMoodProvider.overrideWith((ref) => Stream.value(null)),
  onThisDayProvider.overrideWith((ref) => Stream.value(const [])),
];

/// Uygulama fontlarını test ortamına yükler.
Future<void> simFontlari() async {
  final loader = FontLoader('PlusJakartaSans');
  for (final w in ['Light', 'Regular', 'Medium', 'SemiBold', 'Bold']) {
    loader.addFont(rootBundle.load('assets/fonts/PlusJakartaSans-$w.ttf'));
  }
  await loader.load();
  final icons = FontLoader('MaterialIcons')..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'));
  await icons.load();
}

/// Simülasyonu uygulama teması ve diliyle sarar.
Widget simApp(Widget child, {bool koyu = true, Locale dil = const Locale('tr')}) => ProviderScope(
      overrides: simOverrides,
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
