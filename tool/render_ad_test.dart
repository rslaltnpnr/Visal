// Reklam filmi kareleri: gerçek marka varlıkları + gerçek uygulama ekranı + hareket tasarımı.
//   flutter test tool/render_ad_test.dart --update-goldens
// Kareler tool/ad-frames/ altına yazılır; ffmpeg ile video yapılır.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:visal/core/session/session_providers.dart';
import 'package:visal/core/theme/app_theme.dart';
import 'package:visal/features/auth/domain/app_user.dart';
import 'package:visal/features/calendar/data/plans_repository.dart';
import 'package:visal/features/calendar/domain/plan_models.dart';
import 'package:visal/features/home/presentation/home_screen.dart';
import 'package:visal/features/memories/data/memories_repository.dart';
import 'package:visal/features/pairing/domain/couple.dart';
import 'package:visal/features/profile/data/profile_repository.dart';
import 'package:visal/features/questions/data/questions_repository.dart';
import 'package:visal/features/questions/domain/question.dart';
import 'package:visal/features/questions/domain/question_bank.dart';

const _gul = Color(0xFFE7A7B1);
const _murdum = Color(0xFFB68AA0);
const _karanlik = Color(0xFF120C14);
const _fildisi = Color(0xFFF8F4EF);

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
    UpcomingItem(title: 'Yıldönümü', date: _now.add(const Duration(days: 23)), icon: Icons.favorite_rounded, color: _gul),
    UpcomingItem(title: 'Doğum günü', date: _now.add(const Duration(days: 59)), icon: Icons.card_giftcard_rounded, color: _murdum),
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
}

const _sure = Duration(seconds: 20);

double _ara(double t, double bas, double bit) => ((t - bas) / (bit - bas)).clamp(0.0, 1.0);

/// Reklam filmi - 20 saniyelik tek bir animasyon. [ingilizce] ile metinler EN olur.
class Reklam extends StatefulWidget {
  const Reklam({super.key, this.ingilizce = false});

  final bool ingilizce;

  @override
  State<Reklam> createState() => _ReklamState();
}

class _ReklamState extends State<Reklam> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: _sure)..forward();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        final t = _c.value * _sure.inSeconds.toDouble(); // saniye
        final ing = widget.ingilizce;
        final slogan = ing ? 'A world of your own.' : 'İkinize ait bir dünya.';
        final buyuk1 = ing ? 'Not for anyone else.' : 'Kimse için değil.';
        final buyuk2 = ing ? 'Just the two of you.' : 'İkiniz için.';
        final beta = ing ? 'closed beta' : 'kapalı beta';

        // sahneler
        final logoGir = _ara(t, 0.2, 1.4);
        final yaziGir = _ara(t, 0.8, 1.8);
        final sloganGir = _ara(t, 1.4, 2.4);
        final acilisCikis = 1 - _ara(t, 3.0, 3.7);

        final telefonGir = _ara(t, 3.2, 4.4);
        final telefonCikis = 1 - _ara(t, 10.6, 11.3);

        final ekranGecis = _ara(t, 7.0, 8.0); // koyu -> açık tema
        final buyukYaziGir = _ara(t, 11.6, 12.6);
        final buyukYaziCikis = 1 - _ara(t, 14.6, 15.3);

        final kapanisGir = _ara(t, 15.6, 16.8);

        return Material(
          color: Colors.transparent,
          child: Container(
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(0.8, -0.9),
              radius: 1.4,
              colors: [Color(0xFF2A1526), _karanlik],
            ),
          ),
          child: Stack(
            children: [
              // 1 · açılış
              Opacity(
                opacity: (1.0).clamp(0.0, 1.0) * acilisCikis,
                child: Align(
                  alignment: Alignment.center,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Transform.scale(
                        scale: Curves.easeOutBack.transform(logoGir).clamp(0.0, 1.3),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(28),
                          child: Image.asset('assets/icon/app_icon.png', width: 132, height: 132),
                        ),
                      ),
                      const SizedBox(height: 28),
                      Transform.translate(
                        offset: Offset(0, 18 * (1 - Curves.easeOutCubic.transform(yaziGir))),
                        child: Opacity(
                          opacity: yaziGir,
                          child: const Text(
                            'V I S A L',
                            style: TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 42, letterSpacing: 4, color: _fildisi, fontWeight: FontWeight.w600),
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),
                      Opacity(
                        opacity: sloganGir,
                        child: Text(
                          slogan,
                          style: const TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 17, color: _gul),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // 2 · gerçek uygulama ekranı telefonda
              Opacity(
                opacity: (telefonGir * telefonCikis).clamp(0.0, 1.0),
                child: Transform.translate(
                  offset: Offset(0, 60 * (1 - Curves.easeOutCubic.transform(telefonGir))),
                  child: Center(
                    child: Transform.rotate(
                      angle: 0.02 * (1 - ekranGecis),
                      child: Container(
                        width: 330,
                        height: 690,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(38),
                          border: Border.all(color: const Color(0xFF2A1F2E), width: 7),
                          boxShadow: const [BoxShadow(color: Colors.black54, blurRadius: 40, offset: Offset(0, 24))],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(32),
                          child: MediaQuery(
                            data: const MediaQueryData(size: Size(330, 690), devicePixelRatio: 2),
                            child: Theme(
                              data: ekranGecis < 0.5 ? AppTheme.dark() : AppTheme.light(),
                              child: const HomeScreen(),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              // 3 · büyük yazı
              Opacity(
                opacity: (buyukYaziGir * buyukYaziCikis).clamp(0.0, 1.0),
                child: Center(
                  child: Transform.translate(
                    offset: Offset(0, 24 * (1 - Curves.easeOutCubic.transform(buyukYaziGir))),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          buyuk1,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 34, fontWeight: FontWeight.w600, color: _fildisi, height: 1.2),
                        ),
                        const SizedBox(height: 6),
                        ShaderMask(
                          shaderCallback: (r) => const LinearGradient(colors: [_gul, Color(0xFFB07BD0)]).createShader(r),
                          child: Text(
                            buyuk2,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 34, fontWeight: FontWeight.w600, color: Colors.white, height: 1.2),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // 4 · kapanış
              Opacity(
                opacity: kapanisGir,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'V I S A L',
                        style: TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 34, letterSpacing: 3, fontWeight: FontWeight.w600, color: _fildisi),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                        decoration: BoxDecoration(
                          border: Border.all(color: _gul.withValues(alpha: 0.6)),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(beta, style: const TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 13, color: _gul, letterSpacing: 1.5)),
                      ),
                      const SizedBox(height: 14),
                      const Text('rslaltnpnr.com.tr', style: TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 15, color: Color(0xFFB9A8BC))),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
      },
    );
  }
}

void main() {
  setUpAll(() async {
    await loadAppFonts();
    await initializeDateFormatting('tr_TR');
    Directory('tool/ad-frames').createSync(recursive: true);
    Directory('tool/ad-frames-en').createSync(recursive: true);
  });

  Future<void> kaydet(WidgetTester tester, {required bool ingilizce, required String klasor}) async {
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 2;
    tester.view.padding = FakeViewPadding.zero;

    await tester.pumpWidget(ProviderScope(
      overrides: _overrides,
      child: MaterialApp(debugShowCheckedModeBanner: false, home: Reklam(ingilizce: ingilizce)),
    ));

    for (var i = 0; i < 600; i++) {
      await tester.pump(const Duration(milliseconds: 33));
      final ad = 'kare_${i.toString().padLeft(3, '0')}';
      await expectLater(find.byType(Reklam), matchesGoldenFile('$klasor/$ad.png'));
    }
  }

  testWidgets('reklam kareleri (TR)', (t) => kaydet(t, ingilizce: false, klasor: 'ad-frames'));
  testWidgets('reklam kareleri (EN)', (t) => kaydet(t, ingilizce: true, klasor: 'ad-frames-en'));
}
