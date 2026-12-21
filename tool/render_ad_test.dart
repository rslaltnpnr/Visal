// 7 günlük çift dilli reklam serisi: her gün farklı metin, tema ve uygulama dili.
//   flutter test tool/render_ad_test.dart --update-goldens --dart-define=GUN=1
// Kareler tool/ad-gun<N>/ altına yazılır; ffmpeg ile 9:16 video yapılır.
import 'dart:math' as math;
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
import 'package:visal/l10n/gen/app_localizations.dart';

import 'sohbet_sim.dart';
import 'ekran_simler.dart';

/// Gün numarası (1-7): --dart-define=GUN=1
const _gunParam = int.fromEnvironment('GUN', defaultValue: 1);

/// Kare klasörüne ek (aynı günün farklı kurgusu için): --dart-define=KLASOR=-vitrin
const _klasorEk = String.fromEnvironment('KLASOR', defaultValue: '');

const _karanlik = Color(0xFF120C14);
const _fildisi = Color(0xFFF8F4EF);

/// Her günün çift dilli metni: [Türkçe başlık, İngilizce başlık, TR büyük, EN büyük]
class _GunMetni {
  const _GunMetni(this.trBaslik, this.enBaslik, this.trBuyuk, this.enBuyuk);
  final String trBaslik;
  final String enBaslik;
  final String trBuyuk;
  final String enBuyuk;
}

const _metinler = <_GunMetni>[
  _GunMetni('İkinize ait bir dünya.', 'A world of your own.', 'Kimse için değil.', 'Not for anyone else.'),
  _GunMetni('Anılar birikir.', 'Memories add up.', 'Hepsi tek yerde.', 'All in one place.'),
  _GunMetni('Sadece ikiniz.', 'Just the two of you.', 'Başka kimse yok.', 'No one else.'),
  _GunMetni('Her gün bir soru.', 'A question every day.', 'Birbirinizi tanıyın.', 'Get to know each other.'),
  _GunMetni('Planlar ortak.', 'Plans, shared.', 'Takvim ikinizin.', 'One calendar for two.'),
  _GunMetni('Geleceğe bir not.', 'A note to the future.', 'Kapsül seni bekler.', 'The capsule waits.'),
  _GunMetni('Küçük anlar.', 'Little moments.', 'Büyük bir dünya.', 'A big world.'),
];

const _vurgular = [
  Color(0xFFE7A7B1),
  Color(0xFFB68AA0),
  Color(0xFFD6A25A),
  Color(0xFF7DAF91),
  Color(0xFFB07BD0),
  Color(0xFFD98C9A),
  Color(0xFF9C8EA3),
];

final _gun = ((_gunParam - 1) % 7) + 1;
final _metin = _metinler[_gun - 1];
final _vurgu = _vurgular[_gun - 1];
final _koyuTema = _gun % 2 == 1; // tek günler koyu, çift günler açık
final _uygulamaDili = _gun % 2 == 0 ? const Locale('en') : const Locale('tr');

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
}

const _sure = Duration(seconds: 20);

double _ara(double t, double bas, double bit) => ((t - bas) / (bit - bas)).clamp(0.0, 1.0);

class Reklam extends StatefulWidget {
  const Reklam({super.key});

  @override
  State<Reklam> createState() => _ReklamState();
}

class _ReklamState extends State<Reklam> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: _sure)..forward();

  /// Telefon sahnesinde dönen ekranlar (yumuşak geçişle).
  Widget _ekran(double t) {
    final ekranlar = <Widget>[
      const HomeScreen(),
      const SohbetSim(),
      const KapsulSim(),
      const PlanlarSim(),
      const ProfilSim(),
    ];
    const bas = 3.2;
    const her = 2.1;
    final ham = ((t - bas) / her).clamp(0.0, (ekranlar.length - 1).toDouble());
    final i = ham.floor();
    final j = (i + 1).clamp(0, ekranlar.length - 1);
    // Her ekran önce tam görünür (%70), sonra hızlıca geçer (%30).
    final hamF = (ham - i).clamp(0.0, 1.0);
    final f = Curves.easeInOut.transform(((hamF - 0.7) / 0.3).clamp(0.0, 1.0));
    if (j == i || f == 0) return ekranlar[i];
    return Stack(
      children: [
        Opacity(opacity: 1 - f, child: ekranlar[i]),
        Opacity(opacity: f, child: Transform.scale(scale: 0.97 + 0.03 * f, child: ekranlar[j])),
      ],
    );
  }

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
        final t = _c.value * _sure.inSeconds.toDouble();

        final logoGir = _ara(t, 0.2, 1.4);
        final yaziGir = _ara(t, 0.8, 1.8);
        final sloganGir = _ara(t, 1.4, 2.4);
        final acilisCikis = 1 - _ara(t, 3.0, 3.7);

        final telefonGir = _ara(t, 3.2, 4.4);
        final telefonCikis = 1 - _ara(t, 13.4, 14.2);

        final buyukYaziGir = _ara(t, 14.6, 15.6);
        final buyukYaziCikis = 1 - _ara(t, 17.2, 17.9);

        final kapanisGir = _ara(t, 18.1, 19.2);

        return Material(
          color: Colors.transparent,
          child: Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0.8, -0.9),
                radius: 1.4,
                colors: [_vurgu.withValues(alpha: 0.22), _karanlik],
              ),
            ),
            child: Stack(
              children: [
                // 1 · açılış: çift dilli
                Opacity(
                  opacity: acilisCikis,
                  child: Align(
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
                            child: Text(
                              _metin.trBaslik,
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 30, color: _fildisi, fontWeight: FontWeight.w600),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Opacity(
                          opacity: sloganGir,
                          child: Text(
                            _metin.enBaslik,
                            textAlign: TextAlign.center,
                            style: TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 16, color: _vurgu),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // 2 · gerçek uygulama ekranı telefonda (dil ve tema güne göre değişir)
                Opacity(
                  opacity: (telefonGir * telefonCikis).clamp(0.0, 1.0),
                  child: Transform.translate(
                    offset: Offset(0, 60 * (1 - Curves.easeOutCubic.transform(telefonGir)) + 5 * math.sin(t * 1.6)),
                    child: Transform.scale(
                      scale: 1 + 0.02 * math.sin(t * 1.1),
                      child: Center(
                        child: Container(
                          width: 330,
                          height: 690,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(38),
                            border: Border.all(color: const Color(0xFF2A1F2E), width: 7),
                            boxShadow: [
                              const BoxShadow(color: Colors.black54, blurRadius: 40, offset: Offset(0, 24)),
                              BoxShadow(color: _vurgu.withValues(alpha: 0.22), blurRadius: 80, spreadRadius: 6),
                            ],
                          ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(32),
                          child: MediaQuery(
                            data: const MediaQueryData(size: Size(330, 690), devicePixelRatio: 2),
                            child: Theme(
                              data: _koyuTema ? AppTheme.dark() : AppTheme.light(),
                              // Telefonun içinde ekranlar sırayla döner.
                              child: _ekran(t),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                ),

                // 3 · büyük yazı: çift dilli
                Opacity(
                  opacity: (buyukYaziGir * buyukYaziCikis).clamp(0.0, 1.0),
                  child: Center(
                    child: Transform.translate(
                      offset: Offset(0, 24 * (1 - Curves.easeOutCubic.transform(buyukYaziGir))),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _metin.trBuyuk,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 32, fontWeight: FontWeight.w600, color: _fildisi, height: 1.2),
                          ),
                          const SizedBox(height: 8),
                          ShaderMask(
                            shaderCallback: (r) => LinearGradient(colors: [_vurgu, const Color(0xFFB07BD0)]).createShader(r),
                            child: Text(
                              _metin.enBuyuk,
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 22, fontWeight: FontWeight.w500, color: Colors.white, height: 1.2),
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
                            border: Border.all(color: _vurgu.withValues(alpha: 0.6)),
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            'kapalı beta · closed beta',
                            style: TextStyle(fontFamily: 'PlusJakartaSans', fontSize: 13, color: _vurgu, letterSpacing: 1.2),
                          ),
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
  final klasor = 'ad-gun$_gun$_klasorEk';

  setUpAll(() async {
    await loadAppFonts();
    await initializeDateFormatting('tr_TR');
    Directory('tool/$klasor').createSync(recursive: true);
  });

  testWidgets('gün $_gun reklam kareleri', (tester) async {
    tester.view.physicalSize = const Size(1080, 1920);
    tester.view.devicePixelRatio = 2;
    tester.view.padding = FakeViewPadding.zero;

    await tester.pumpWidget(ProviderScope(
      overrides: _overrides,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: _uygulamaDili,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: const Reklam(),
      ),
    ));

    // Günlere göre farklı kaydırma miktarı: her gün başka bir bölüm görünür.
    const kaydirma = [0, -180, 0, -360, -260, 0, -540];
    final buGunKaydir = kaydirma[_gun - 1];

    for (var i = 0; i < 600; i++) {
      if (i == 160 && buGunKaydir != 0) {
        await tester.drag(find.byType(Scrollable).first, Offset(0, buGunKaydir.toDouble()));
        await tester.pump(const Duration(milliseconds: 33));
      }
      await tester.pump(const Duration(milliseconds: 33));
      final ad = 'kare_${i.toString().padLeft(3, '0')}';
      await expectLater(find.byType(Reklam), matchesGoldenFile('$klasor/$ad.png'));
    }
  });
}
