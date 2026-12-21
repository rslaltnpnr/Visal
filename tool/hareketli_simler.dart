// Ekran kaydı hissi veren hareketli simülasyonlar: dokunma, yazma, açma-kapama.
import 'package:flutter/material.dart';
import 'package:visal/core/theme/app_colors.dart';
import 'package:visal/core/theme/app_theme.dart';
import 'package:visal/core/widgets/buttons.dart';
import 'package:visal/features/auth/presentation/widgets/auth_widgets.dart';
import 'package:visal/core/utils/date_x.dart';
import 'package:visal/core/widgets/common.dart';
import 'package:visal/core/widgets/visal_logo.dart';
import 'package:visal/core/services/app_lock_service.dart';
import 'package:visal/features/settings/presentation/lock_screen.dart';
import 'package:visal/features/calendar/presentation/plan_labels.dart';
import 'package:visal/features/calendar/domain/plan_models.dart';
import 'package:visal/features/questions/domain/question_bank.dart';
import 'package:visal/features/questions/presentation/question_labels.dart';
import 'package:visal/features/chat/domain/message.dart';
import 'package:visal/features/chat/presentation/widgets/message_bubble.dart';
import 'package:visal/features/chat/presentation/widgets/quick_love_bar.dart';
import 'package:visal/l10n/gen/app_localizations.dart';

// ---------------------------------------------------------------------------
// Yardımcılar
// ---------------------------------------------------------------------------

/// t'ye göre yumuşak görünürlük (yerleşim kaymaz).
Widget belir(double t, double bas, double bit, Widget cocuk, {double kaydir = 14}) {
  final f = ((t - bas) / (bit - bas)).clamp(0.0, 1.0);
  final e = Curves.easeOutCubic.transform(f);
  return Opacity(opacity: e, child: Transform.translate(offset: Offset(0, kaydir * (1 - e)), child: cocuk));
}

/// Metnin t'ye göre "yazılmış" kısmı.
String yazilan(String metin, double t, double bas, double bit) {
  final f = ((t - bas) / (bit - bas)).clamp(0.0, 1.0);
  return metin.substring(0, (metin.length * f).round());
}

/// Yanıp sönen imleç.
String imlec(double t) => (t * 2).floor().isEven ? '|' : ' ';

/// Dokunma dalgası.
Widget dokunus(double t, double an, {double boyut = 44}) {
  final f = ((t - an) / 0.5).clamp(0.0, 1.0);
  if (f <= 0 || f >= 1) return const SizedBox.shrink();
  return Container(
    width: boyut * (0.6 + f * 0.8),
    height: boyut * (0.6 + f * 0.8),
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: AppColors.rose.withValues(alpha: 0.35 * (1 - f)),
    ),
  );
}

/// Basit animasyon iskeleti: 10 saniyelik döngü, t saniye olarak verilir.
class HareketliEkran extends StatefulWidget {
  const HareketliEkran({super.key, required this.olustur});

  final Widget Function(BuildContext context, double t) olustur;

  @override
  State<HareketliEkran> createState() => _HareketliEkranState();
}

class _HareketliEkranState extends State<HareketliEkran> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(seconds: 10))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: _c,
        builder: (context, _) => widget.olustur(context, _c.value * 10),
      );
}

// ---------------------------------------------------------------------------
// Sohbet: mesajlar gelir, cevap yazılır ve gönderilir
// ---------------------------------------------------------------------------

class HareketliSohbet extends StatelessWidget {
  const HareketliSohbet({super.key});

  static final _simdi = DateTime.now();

  static Message _m(String id, String gonderen, MessageType tur, int dakikaOnce, String? metin, {LoveKind? sevgi}) => Message(
        id: id,
        senderId: gonderen,
        type: tur,
        createdAt: _simdi.subtract(Duration(minutes: dakikaOnce)),
        text: metin,
        loveKind: sevgi,
        seenBy: gonderen == 'u1' ? const ['u1', 'u2'] : const ['u2'],
      );

  static Widget _balon(Message m) => MessageBubble(
        message: m,
        isMine: m.senderId == 'u1',
        partnerSeen: true,
        showReadReceipts: true,
        partnerName: 'Selin',
        myUid: 'u1',
        groupedWithNext: false,
        highlighted: false,
        onLongPress: () {},
        onReply: () {},
        onTapReply: (_) {},
      );

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final yazilanMesaj = yazilan('Akşam 8\'de orada olurum', t, 7.4, 8.8);
        final gonderildi = t > 9.0;
        return Scaffold(
          backgroundColor: context.palette.chatBackground,
          appBar: AppBar(
            backgroundColor: context.palette.chatBackground,
            titleSpacing: 20,
            title: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: const BoxDecoration(shape: BoxShape.circle, gradient: AppColors.logoGradient),
                  alignment: Alignment.center,
                  child: const Text('S', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Selin', style: context.text.titleMedium),
                    Text(
                      (t >= 4.0 && t < 5.4) ? '${AppLocalizations.of(context).typing}…' : 'çevrimiçi',
                      style: context.text.bodySmall?.copyWith(color: AppColors.mauve),
                    ),
                  ],
                ),
              ],
            ),
          ),
          body: Column(
            children: [
              Expanded(
                child: ListView(
                  reverse: true,
                  padding: const EdgeInsets.only(top: 12, bottom: 8),
                  children: [
                    belir(t, 9.0, 9.6, Align(alignment: Alignment.centerRight, child: _balon(_m('6', 'u1', MessageType.text, 0, 'Akşam 8\'de orada olurum')))),
                    belir(t, 8.0, 8.8, const Center(child: Icon(Icons.favorite_rounded, size: 40, color: AppColors.rose))),
                    belir(
                      t,
                      6.4,
                      7.6,
                      Align(
                        alignment: Alignment.centerRight,
                        child: Container(
                          width: 170,
                          height: 126,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(colors: [Color(0xFF4A2742), Color(0xFFB0707A)]),
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(16),
                              topRight: Radius.circular(16),
                              bottomLeft: Radius.circular(16),
                              bottomRight: Radius.circular(4),
                            ),
                          ),
                          child: const Icon(Icons.play_circle_fill_rounded, color: Colors.white70, size: 42),
                        ),
                      ),
                    ),
                    belir(t, 5.4, 6.2, _balon(_m('4', 'u2', MessageType.text, 2, 'Harikasın, sabırsızlanıyorum'))),
                    belir(t, 4.0, 6.2, const Padding(padding: EdgeInsets.all(8), child: Align(alignment: Alignment.centerLeft, child: _YaziyorNoktalari()))),
                    belir(t, 2.2, 3.0, _balon(_m('3', 'u1', MessageType.text, 3, 'Akşam için plan yaptım, bak!'))),
                    belir(t, 1.0, 1.8, _balon(_m('2', 'u2', MessageType.text, 4, 'Günaydın hayatım'))),
                    belir(t, 0.2, 0.9, _balon(_m('1', 'u2', MessageType.love, 5, 'Seni seviyorum', sevgi: LoveKind.love))),
                    if (gonderildi) const SizedBox(height: 8),
                  ],
                ),
              ),
              QuickLoveBar(onSend: (_) {}),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(color: context.palette.card, borderRadius: BorderRadius.circular(99)),
                        child: Text(
                          yazilanMesaj.isEmpty ? 'Mesaj yaz…' : '$yazilanMesaj${imlec(t)}',
                          style: context.text.bodyMedium?.copyWith(
                            color: yazilanMesaj.isEmpty ? context.palette.textSecondary : context.palette.textPrimary,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        dokunus(t, 8.9, boyut: 48),
                        Container(
                          width: 42,
                          height: 42,
                          decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.rose),
                          child: Icon(
                            yazilanMesaj.isEmpty ? Icons.mic_none_rounded : Icons.arrow_upward_rounded,
                            color: AppColors.midnight,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _YaziyorNoktalari extends StatefulWidget {
  const _YaziyorNoktalari();

  @override
  State<_YaziyorNoktalari> createState() => _YaziyorNoktalariState();
}

class _YaziyorNoktalariState extends State<_YaziyorNoktalari> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: context.palette.card,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
          bottomRight: Radius.circular(16),
          bottomLeft: Radius.circular(4),
        ),
      ),
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) => Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            final faz = (_c.value + i * 0.18) % 1.0;
            final y = -3.0 * (1 - (faz * 2 - 1).abs());
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Transform.translate(
                offset: Offset(0, y),
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: context.palette.textSecondary),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Planlar: + ile form açılır, görev yazılır ve kaydedilir
// ---------------------------------------------------------------------------

class HareketliPlanlar extends StatelessWidget {
  const HareketliPlanlar({super.key});

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final acik = ((t - 1.6) / 0.6).clamp(0.0, 1.0) - ((t - 6.4) / 0.6).clamp(0.0, 1.0);
        final baslik = yazilan('Sinema gecesi', t, 3.0, 4.4);
        final kaydedildi = ((t - 6.0) / 0.5).clamp(0.0, 1.0);
        final l = AppLocalizations.of(context);
        return Scaffold(
          appBar: AppBar(title: Text(l.plansTitle)),
          floatingActionButton: Stack(
            alignment: Alignment.center,
            children: [
              dokunus(t, 1.2, boyut: 64),
              FloatingActionButton(
                onPressed: () {},
                backgroundColor: AppColors.rose,
                foregroundColor: AppColors.midnight,
                child: const Icon(Icons.add_rounded),
              ),
            ],
          ),
          body: Stack(
            children: [
              ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 110),
                children: [
                  VisalCard(
                    child: Column(
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.chevron_left_rounded),
                            Expanded(child: Text('Aralık 2026', textAlign: TextAlign.center, style: context.text.titleMedium)),
                            const Icon(Icons.chevron_right_rounded),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            for (final g in l.weekdaysShort.split('|'))
                              Expanded(child: Center(child: Text(g, style: context.text.labelSmall))),
                          ],
                        ),
                        const SizedBox(height: 6),
                        GridView.count(
                          crossAxisCount: 7,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          children: [
                            for (var i = 1; i <= 31; i++)
                              Container(
                                alignment: Alignment.center,
                                decoration: i == 20 ? const BoxDecoration(shape: BoxShape.circle, color: AppColors.rose) : null,
                                child: Text('$i', style: context.text.bodySmall?.copyWith(color: i == 20 ? AppColors.midnight : null)),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  SectionHeader(title: l.today),
                  VisalCard(
                    child: Column(
                      children: [
                        Row(
                          children: [
                            const SoftIcon(Icons.event_outlined, size: 40),
                            const SizedBox(width: 12),
                            Expanded(child: Text('Mum ışığında akşam yemeği', style: context.text.titleSmall)),
                          ],
                        ),
                        ClipRect(
                          child: Align(
                            heightFactor: kaydedildi,
                            child: Opacity(
                              opacity: kaydedildi,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 12),
                                child: Row(
                                  children: [
                                    const SoftIcon(Icons.movie_outlined, size: 40),
                                    const SizedBox(width: 12),
                                    Expanded(child: Text('Sinema gecesi', style: context.text.titleSmall)),
                                    const Icon(Icons.check_circle_rounded, color: AppColors.success, size: 20),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  SectionHeader(title: l.upcoming),
                  VisalCard(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Column(
                      children: [
                        ListTile(leading: const Icon(Icons.favorite_rounded, color: AppColors.rose), title: Text(l.anniversaryLabel), subtitle: const Text('8 Şubat 2027 · 51 gün kaldı')),
                        ListTile(leading: const Icon(Icons.card_giftcard_rounded, color: AppColors.mauve), title: Text(l.birthdayLabel), subtitle: const Text('3 Haziran 2027 · 166 gün kaldı')),
                      ],
                    ),
                  ),
                ],
              ),
              // Açılır form
              if (acik > 0)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Transform.translate(
                    offset: Offset(0, 420 * (1 - acik)),
                    child: Opacity(
                      opacity: acik.clamp(0.0, 1.0),
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                        decoration: BoxDecoration(
                          color: context.palette.card,
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                          boxShadow: const [BoxShadow(color: Colors.black38, blurRadius: 30)],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: context.palette.textSecondary.withValues(alpha: .4), borderRadius: BorderRadius.circular(99)))),
                            const SizedBox(height: 14),
                            Text(l.newPlan, style: context.text.titleMedium),
                            const SizedBox(height: 14),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                              decoration: BoxDecoration(
                                border: Border.all(color: baslik.isEmpty ? context.palette.textSecondary.withValues(alpha: .4) : AppColors.rose),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Text(
                                baslik.isEmpty ? l.titleField : '$baslik${t < 4.6 ? imlec(t) : ''}',
                                style: context.text.bodyMedium?.copyWith(
                                  color: baslik.isEmpty ? context.palette.textSecondary : context.palette.textPrimary,
                                ),
                              ),
                            ),
                            const SizedBox(height: 18),
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                dokunus(t, 5.4, boyut: 64),
                                PrimaryButton(label: l.save, onPressed: () {}),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Profil: Hesap satırı açılır, alt menüye girilir ve kapanır
// ---------------------------------------------------------------------------

class HareketliProfil extends StatelessWidget {
  const HareketliProfil({super.key});

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final hesapAcik = ((t - 1.8) / 0.5).clamp(0.0, 1.0) - ((t - 7.2) / 0.5).clamp(0.0, 1.0);
        final sifreAcik = ((t - 4.0) / 0.4).clamp(0.0, 1.0) - ((t - 6.0) / 0.4).clamp(0.0, 1.0);
        final secili = t >= 1.5 && t < 2.2;

        Widget satir(IconData ikon, String ad, {String? deger, bool seciliMi = false}) => Container(
              color: seciliMi ? AppColors.rose.withValues(alpha: 0.12) : null,
              child: ListTile(
                leading: SoftIcon(ikon, size: 36),
                title: Text(ad, style: context.text.bodyLarge),
                trailing: deger != null
                    ? Text(deger, style: context.text.labelMedium)
                    : const Icon(Icons.chevron_right_rounded, size: 20),
              ),
            );

        return Scaffold(
          appBar: AppBar(title: Text(l.profileTitle)),
          body: Stack(
            children: [
              ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
                children: [
                  Center(child: AppAvatar(name: 'Kaan', size: 104, ring: true)),
                  const SizedBox(height: 14),
                  Center(child: Text('Kaan', style: context.text.headlineSmall)),
                  Center(child: Text('k@visal.app', style: context.text.bodySmall)),
                  const SizedBox(height: 24),
                  VisalCard(
                    gradient: AppColors.chatPlumTile,
                    child: Row(
                      children: [
                        SizedBox(
                          width: 76,
                          height: 44,
                          child: Stack(children: const [
                            AppAvatar(name: 'Kaan', size: 44),
                            Positioned(left: 30, child: AppAvatar(name: 'Selin', size: 44)),
                          ]),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(l.yourPartner, style: context.text.labelSmall?.copyWith(color: AppColors.rose)),
                              Text('Selin', style: context.text.titleMedium?.copyWith(color: Colors.white)),
                            ],
                          ),
                        ),
                        const Icon(Icons.chevron_right_rounded, color: Colors.white70),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  VisalCard(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Column(
                      children: [
                        satir(Icons.favorite_border_rounded, l.relationshipStartLabel, deger: '12.03.2025'),
                        satir(Icons.celebration_outlined, l.anniversaryLabel, deger: '8 Şubat'),
                        satir(Icons.cake_outlined, l.yourBirthday, deger: '3 Haziran'),
                        satir(Icons.person_outline_rounded, l.accountLabel, seciliMi: secili),
                      ],
                    ),
                  ),
                ],
              ),
              // Hesap menüsü
              if (hesapAcik > 0)
                Positioned(
                  left: 0, right: 0, bottom: 0,
                  child: Transform.translate(
                    offset: Offset(0, 460 * (1 - hesapAcik)),
                    child: Opacity(
                      opacity: hesapAcik.clamp(0.0, 1.0),
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                        decoration: BoxDecoration(
                          color: context.palette.card,
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                          boxShadow: const [BoxShadow(color: Colors.black38, blurRadius: 30)],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: context.palette.textSecondary.withValues(alpha: .4), borderRadius: BorderRadius.circular(99)))),
                            const SizedBox(height: 14),
                            Text(l.accountLabel, style: context.text.titleMedium),
                            const SizedBox(height: 6),
                            satir(Icons.alternate_email_rounded, l.email, deger: 'k@visal.app'),
                            satir(Icons.key_rounded, l.changePassword),
                            satir(Icons.download_rounded, l.downloadData),
                            satir(Icons.delete_forever_outlined, l.deleteAccount),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              // Alt pencere (şifre değiştir)
              if (sifreAcik > 0)
                Center(
                  child: Opacity(
                    opacity: sifreAcik.clamp(0.0, 1.0),
                    child: Transform.scale(
                      scale: 0.9 + 0.1 * sifreAcik.clamp(0.0, 1.0),
                      child: Container(
                        margin: const EdgeInsets.all(28),
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(color: context.palette.card, borderRadius: BorderRadius.circular(24)),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(l.changePassword, style: context.text.titleMedium),
                            const SizedBox(height: 12),
                            Text(l.currentPassword, style: context.text.bodySmall),
                            const SizedBox(height: 6),
                            Text('••••••••', style: context.text.bodyLarge),
                            const SizedBox(height: 12),
                            Text(l.newPassword, style: context.text.bodySmall),
                            const SizedBox(height: 6),
                            Text('${yazilan('yeni-gizli-sifre', t, 4.6, 5.6)}${t < 5.8 ? imlec(t) : ''}', style: context.text.bodyLarge),
                            const SizedBox(height: 16),
                            PrimaryButton(label: l.updateButton, onPressed: () {}),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Kapsül: oluştur, mesaj yaz, kilitle ve onayla
// ---------------------------------------------------------------------------

class HareketliKapsul extends StatelessWidget {
  const HareketliKapsul({super.key});

  Widget _kapsulKart(BuildContext context, String baslik, String alt, String tarih, {required bool kilitli}) {
    return VisalCard(
      gradient: kilitli ? AppColors.chatPlumTile : AppColors.mauveTile,
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.15)),
            child: Icon(kilitli ? Icons.lock_rounded : Icons.lock_open_rounded, color: Colors.white),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(baslik, style: context.text.titleMedium?.copyWith(color: Colors.white)),
                Text('$alt · $tarih', style: context.text.bodySmall?.copyWith(color: Colors.white70)),
              ],
            ),
          ),
          Icon(kilitli ? Icons.hourglass_top_rounded : Icons.chevron_right_rounded, color: Colors.white70, size: 18),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final formAcik = ((t - 1.8) / 0.6).clamp(0.0, 1.0) - ((t - 8.4) / 0.5).clamp(0.0, 1.0);
        final baslik = yazilan('Yıldönümümüz için', t, 2.6, 3.8);
        final mesaj = yazilan('Seni seviyorum, hep yanımda ol.', t, 4.0, 6.2);
        final onayAcik = ((t - 7.0) / 0.4).clamp(0.0, 1.0) - ((t - 8.2) / 0.4).clamp(0.0, 1.0);
        final eklendi = ((t - 8.8) / 0.6).clamp(0.0, 1.0);
        return Scaffold(
          appBar: AppBar(title: Text(l.memoryCapsule)),
          floatingActionButton: Stack(
            alignment: Alignment.center,
            children: [
              dokunus(t, 1.4, boyut: 64),
              FloatingActionButton.extended(onPressed: () {}, icon: const Icon(Icons.lock_clock_outlined), label: Text(l.createCapsule)),
            ],
          ),
          body: Stack(
            children: [
              ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 110),
                children: [
                  SectionHeader(title: l.forYouHeader),
                  _kapsulKart(context, 'Yıldönümümüz için', 'Selin bıraktı', '8 Şubat 2027', kilitli: true),
                  const SizedBox(height: 18),
                  SectionHeader(title: l.forPartnerHeader('Selin')),
                  _kapsulKart(context, 'Doğum günün için', l.youLeft, '15 Şubat 2027', kilitli: false),
                  if (eklendi > 0)
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Opacity(
                        opacity: eklendi,
                        child: _kapsulKart(context, baslik.isEmpty ? 'Bir kapsül' : baslik, l.youLeft, '1 Ocak 2027', kilitli: true),
                      ),
                    ),
                ],
              ),
              if (formAcik > 0)
                Positioned(
                  left: 0, right: 0, bottom: 0,
                  child: Transform.translate(
                    offset: Offset(0, 460 * (1 - formAcik)),
                    child: Opacity(
                      opacity: formAcik.clamp(0.0, 1.0),
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                        decoration: BoxDecoration(
                          color: context.palette.card,
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                          boxShadow: const [BoxShadow(color: Colors.black38, blurRadius: 30)],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: context.palette.textSecondary.withValues(alpha: .4), borderRadius: BorderRadius.circular(99)))),
                            const SizedBox(height: 14),
                            Text(l.newCapsule, style: context.text.titleMedium),
                            const SizedBox(height: 14),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                              decoration: BoxDecoration(border: Border.all(color: baslik.isEmpty ? context.palette.textSecondary.withValues(alpha: .4) : AppColors.rose), borderRadius: BorderRadius.circular(14)),
                              child: Text(baslik.isEmpty ? l.capsuleTitleField : '$baslik${t < 4.0 ? imlec(t) : ''}', style: context.text.bodyMedium),
                            ),
                            const SizedBox(height: 10),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                              decoration: BoxDecoration(border: Border.all(color: mesaj.isEmpty ? context.palette.textSecondary.withValues(alpha: .4) : AppColors.rose), borderRadius: BorderRadius.circular(14)),
                              child: Text(mesaj.isEmpty ? l.messageLabel : '$mesaj${t < 6.4 ? imlec(t) : ''}', style: context.text.bodyMedium),
                            ),
                            const SizedBox(height: 18),
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                dokunus(t, 6.6, boyut: 64),
                                PrimaryButton(label: l.lockCapsule, onPressed: () {}),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              // Onay penceresi
              if (onayAcik > 0)
                Center(
                  child: Opacity(
                    opacity: onayAcik.clamp(0.0, 1.0),
                    child: Container(
                      margin: const EdgeInsets.all(28),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(color: context.palette.card, borderRadius: BorderRadius.circular(24)),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l.lockConfirmTitle, style: context.text.titleMedium),
                          const SizedBox(height: 8),
                          Text(l.lockConfirmBody('1 Ocak 2027 20:30'), style: context.text.bodyMedium),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextButton(onPressed: () {}, child: Text(l.cancel)),
                              const SizedBox(width: 8),
                              Stack(
                                alignment: Alignment.center,
                                children: [
                                  dokunus(t, 7.8, boyut: 48),
                                  FilledButton(onPressed: () {}, child: Text(l.lockConfirm)),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Ayarlar: anahtar aç-kapa ve tema seçimi
// ---------------------------------------------------------------------------

class HareketliAyarlar extends StatelessWidget {
  const HareketliAyarlar({super.key});

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final anahtarAcik = !(t >= 2.0 && t < 4.2);
        final temaAcik = ((t - 4.8) / 0.5).clamp(0.0, 1.0) - ((t - 8.2) / 0.5).clamp(0.0, 1.0);
        final temaSecildi = t > 6.4;

        Widget satir(IconData ikon, String ad, {String? deger}) => ListTile(
              leading: SoftIcon(ikon, size: 36),
              title: Text(ad, style: context.text.bodyLarge),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (deger != null) Text(deger, style: context.text.labelMedium),
                  const Icon(Icons.chevron_right_rounded, size: 20),
                ],
              ),
            );

        Widget temaSecenegi(String ad, String alt, {required bool secili}) => Container(
              color: secili ? AppColors.rose.withValues(alpha: 0.10) : null,
              child: ListTile(
                title: Text(ad, style: context.text.bodyLarge),
                subtitle: Text(alt, style: context.text.bodySmall),
                trailing: secili ? const Icon(Icons.check_rounded, color: AppColors.rose) : null,
              ),
            );

        return Scaffold(
          appBar: AppBar(title: Text(l.settingsTitle)),
          body: Stack(
            children: [
              ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
                children: [
                  VisalCard(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            SwitchListTile(
                              value: anahtarAcik,
                              onChanged: (_) {},
                              secondary: const SoftIcon(Icons.notifications_none_rounded, size: 36),
                              title: Text(l.notificationsLabel, style: context.text.bodyLarge),
                            ),
                            Positioned(right: 12, top: 8, child: dokunus(t, 1.8, boyut: 44)),
                          ],
                        ),
                        satir(Icons.shield_outlined, l.privacyLabel),
                        Stack(
                          children: [
                            satir(Icons.dark_mode_outlined, l.themeLabel, deger: temaSecildi ? 'VISAL Dark' : l.themeSystem),
                            Positioned(right: 12, top: 8, child: dokunus(t, 4.6, boyut: 44)),
                          ],
                        ),
                        satir(Icons.fingerprint_rounded, l.appLockLabel, deger: l.onLabel),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  VisalCard(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Column(
                      children: [
                        satir(Icons.people_outline_rounded, l.partnerManagement),
                        satir(Icons.person_outline_rounded, l.accountLabel),
                      ],
                    ),
                  ),
                ],
              ),
              if (temaAcik > 0)
                Positioned(
                  left: 0, right: 0, bottom: 0,
                  child: Transform.translate(
                    offset: Offset(0, 320 * (1 - temaAcik)),
                    child: Opacity(
                      opacity: temaAcik.clamp(0.0, 1.0),
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(12, 16, 12, 24),
                        decoration: BoxDecoration(
                          color: context.palette.card,
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                          boxShadow: const [BoxShadow(color: Colors.black38, blurRadius: 30)],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 12, bottom: 8),
                              child: Text(l.themeLabel, style: context.text.titleMedium),
                            ),
                            temaSecenegi(l.themeSystem, l.systemThemeSub, secili: false),
                            temaSecenegi(l.themeLight, l.lightThemeSub, secili: false),
                            temaSecenegi('VISAL Dark', l.darkThemeSub, secili: temaSecildi),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Soru: cevap yazılır ve gönderilir
// ---------------------------------------------------------------------------

class HareketliSoru extends StatelessWidget {
  const HareketliSoru({super.key});

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final cevap = yazilan("Kapadokya'da balon turu - seninle her yer güzeldi.", t, 1.6, 5.6);
        final gonderildi = t > 7.0;
        return Scaffold(
          appBar: AppBar(),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
            children: [
              Text('🌹 ${l.qcatRomantic}'.toUpperCase(), style: context.text.labelSmall?.copyWith(color: AppColors.mauve, letterSpacing: 1.2)),
              const SizedBox(height: 12),
              Text('Birlikte tekrar yaşamak istediğin gün hangisi?', style: context.text.headlineMedium),
              const SizedBox(height: 28),
              if (!gonderildi) ...[
                Container(
                  constraints: const BoxConstraints(minHeight: 110),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    border: Border.all(color: cevap.isEmpty ? context.palette.textSecondary.withValues(alpha: .4) : AppColors.rose),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    cevap.isEmpty ? l.answerHint : '$cevap${t < 5.8 ? imlec(t) : ''}',
                    style: context.text.bodyLarge?.copyWith(color: cevap.isEmpty ? context.palette.textSecondary : context.palette.textPrimary),
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Icons.lock_outline_rounded, size: 16, color: AppColors.lavenderGrey),
                    const SizedBox(width: 6),
                    Expanded(child: Text(l.answerHiddenUntilPartner('Selin'), style: context.text.bodySmall)),
                  ],
                ),
                const SizedBox(height: 20),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    dokunus(t, 6.2, boyut: 64),
                    PrimaryButton(label: l.shareYourAnswer, icon: Icons.arrow_forward_rounded, onPressed: () {}),
                  ],
                ),
              ] else ...[
                VisalCard(
                  gradient: AppColors.roseTile,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.check_circle_rounded, color: AppColors.midnight, size: 20),
                          const SizedBox(width: 8),
                          Text(l.answerSent, style: context.text.titleSmall?.copyWith(color: AppColors.midnight)),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text("Kapadokya'da balon turu - seninle her yer güzeldi.", style: context.text.bodyMedium?.copyWith(color: AppColors.midnight)),
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                VisalCard(
                  child: Row(
                    children: [
                      const SoftIcon(Icons.hourglass_top_rounded, size: 44),
                      const SizedBox(width: 14),
                      Expanded(child: Text(l.partnerNotAnswered('Selin'), style: context.text.bodyMedium)),
                    ],
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
// ---------------------------------------------------------------------------
// Anılar: filtre değişir, anı açılır, yana kaydırılır
// ---------------------------------------------------------------------------

class HareketliAnilar extends StatelessWidget {
  const HareketliAnilar({super.key});

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final videoFiltre = t >= 2.4;
        final acik = ((t - 4.0) / 0.5).clamp(0.0, 1.0) - ((t - 8.6) / 0.5).clamp(0.0, 1.0);
        final kaydirma = Curves.easeInOut.transform(((t - 6.0) / 0.7).clamp(0.0, 1.0));

        Widget kutu(List<Color> renkler, String tarih, {double opaklik = 1}) => Opacity(
              opacity: opaklik,
              child: AspectRatio(
                aspectRatio: 1,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    gradient: LinearGradient(colors: renkler),
                  ),
                  padding: const EdgeInsets.all(8),
                  alignment: Alignment.bottomLeft,
                  child: Text(tarih, style: const TextStyle(color: Colors.white, fontSize: 11)),
                ),
              ),
            );

        Widget secenek(String ad, bool secili) => Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: secili ? AppColors.rose : null,
                border: Border.all(color: secili ? AppColors.rose : context.palette.textSecondary.withValues(alpha: .3)),
                borderRadius: BorderRadius.circular(99),
              ),
              child: Text(ad, style: TextStyle(fontSize: 12, color: secili ? AppColors.midnight : null)),
            );

        return Scaffold(
          appBar: AppBar(
            title: Text(l.memoriesTitle, style: context.text.headlineSmall),
            actions: const [
              Padding(padding: EdgeInsets.only(right: 8), child: Icon(Icons.auto_stories_outlined)),
              Padding(padding: EdgeInsets.only(right: 16), child: Icon(Icons.grid_view_rounded)),
            ],
          ),
          body: Stack(
            children: [
              ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
                children: [
                  Row(
                    children: [
                      secenek(l.all, !videoFiltre),
                      const SizedBox(width: 8),
                      secenek(l.photo, false),
                      const SizedBox(width: 8),
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          dokunus(t, 2.0),
                          secenek(l.video, videoFiltre),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(children: [Expanded(child: kutu(const [Color(0xFFEBB2BA), Color(0xFF93657D)], '14.02.2026', opaklik: 1)), const SizedBox(width: 10), Expanded(child: kutu(const [Color(0xFF4A2742), Color(0xFFB0707A)], '08.02.2026'))]),
                  const SizedBox(height: 10),
                  Row(children: [Expanded(child: kutu(const [Color(0xFFB68AA0), Color(0xFF4A2A40)], '24.12.2025', opaklik: videoFiltre ? 0 : 1)), const SizedBox(width: 10), Expanded(child: kutu(const [Color(0xFFF8EDE6), Color(0xFFD7919D)], '12.09.2025', opaklik: videoFiltre ? 0 : 1))]),
                  const SizedBox(height: 10),
                  Row(children: [Expanded(child: kutu(const [Color(0xFFD6A25A), Color(0xFF7DAF91)], '03.08.2025', opaklik: videoFiltre ? 0 : 1)), const SizedBox(width: 10), Expanded(child: kutu(const [Color(0xFF5B274B), Color(0xFFB07BD0)], '21.06.2025', opaklik: videoFiltre ? 0 : 1))]),
                ],
              ),
              // Tam ekran görüntüleyici
              if (acik > 0)
                Positioned.fill(
                  child: Opacity(
                    opacity: acik.clamp(0.0, 1.0),
                    child: Container(
                      color: Colors.black,
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: ClipRect(
                              child: OverflowBox(
                                alignment: Alignment.centerLeft,
                                maxWidth: double.infinity,
                                child: Transform.translate(
                                  offset: Offset(-MediaQuery.sizeOf(context).width * kaydirma, 0),
                                  child: Row(
                                    children: [
                                      Container(width: MediaQuery.sizeOf(context).width, decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFFEBB2BA), Color(0xFF4A2742)]))),
                                      Container(width: MediaQuery.sizeOf(context).width, decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF4A2742), Color(0xFFB0707A)]))),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const Positioned(top: 24, left: 16, child: Icon(Icons.arrow_back_rounded, color: Colors.white)),
                          Positioned(
                            left: 16, right: 16, bottom: 32,
                            child: Text(
                              kaydirma < 0.5 ? '14 Şubat 2026 · Kapadokya' : '8 Şubat 2026 · İlk yolculuk',
                              style: const TextStyle(color: Colors.white70, fontSize: 13),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Bildirimler: satırlar gelir, okunur, yeni bildirim düşer
// ---------------------------------------------------------------------------

class HareketliBildirimler extends StatelessWidget {
  const HareketliBildirimler({super.key});

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final yeni = ((t - 5.6) / 0.6).clamp(0.0, 1.0);
        final okundu = t >= 3.6;

        Widget satir(IconData ikon, String baslik, String alt, {bool yeniMi = false, bool okunmadi = false, double bas = 0}) {
          final icerik = Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: yeniMi ? AppColors.rose.withValues(alpha: 0.14) : context.palette.card,
              borderRadius: BorderRadius.circular(16),
              border: yeniMi ? Border.all(color: AppColors.rose.withValues(alpha: 0.5)) : null,
            ),
            child: Row(
              children: [
                SoftIcon(ikon, size: 40),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(baslik, style: context.text.titleSmall),
                      Text(alt, style: context.text.bodySmall),
                    ],
                  ),
                ),
                if (okunmadi) Container(width: 8, height: 8, decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.rose)),
              ],
            ),
          );
          return belir(t, bas, bas + 0.7, icerik);
        }

        return Scaffold(
          appBar: AppBar(title: Text(l.notificationsLabel)),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
            children: [
              if (yeni > 0)
                Opacity(
                  opacity: yeni,
                  child: Transform.translate(
                    offset: Offset(0, -16 * (1 - yeni)),
                    child: satir(Icons.favorite_rounded, 'Selin seni düşünüyor', 'az önce', yeniMi: true),
                  ),
                ),
              satir(Icons.chat_bubble_outline_rounded, 'Yeni mesaj · Selin', '2 dk önce', okunmadi: !okundu, bas: 0.3),
              satir(Icons.photo_outlined, 'Yeni anı eklendi', '10 dk önce', okunmadi: !okundu, bas: 0.7),
              satir(Icons.hourglass_bottom_rounded, 'Kapsül açıldı', '1 sa önce', bas: 1.1),
              satir(Icons.event_outlined, 'Yaklaşan: Yıldönümü', 'yarın', bas: 1.5),
              satir(Icons.help_outline_rounded, 'Günün sorusu hazır', 'bugün', bas: 1.9),
            ],
          ),
        );
      },
    );
  }
}
// ---------------------------------------------------------------------------
// Giriş: e-posta ve şifre yazılır, butona basılır
// ---------------------------------------------------------------------------

class HareketliGiris extends StatelessWidget {
  const HareketliGiris({super.key});

  Widget _alan(BuildContext context, {required String ipucu, required String deger, required IconData ikon, required bool sifre, required bool imlecGorunur, bool odak = false}) {
    final goster = sifre ? List.filled(deger.length, "•").join() : deger;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        border: Border.all(
          color: odak ? AppColors.rose : context.palette.textSecondary.withValues(alpha: .35),
          width: odak ? 1.6 : 1,
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(ikon, size: 18, color: odak ? AppColors.rose : context.palette.textSecondary),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              deger.isEmpty ? ipucu : '$goster${imlecGorunur ? imlec(DateTime.now().millisecond / 1000) : ''}',
              style: context.text.bodyMedium?.copyWith(color: deger.isEmpty ? context.palette.textSecondary : context.palette.textPrimary),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final eposta = yazilan('selin@visal.app', t, 1.0, 2.6);
        final sifre = yazilan('cok-gizli-sifre', t, 3.2, 4.8);
        return AuthScaffold(
          title: l.loginTitle,
          subtitle: l.loginSubtitle,
          children: [
            _alan(context, ipucu: l.email, deger: eposta, ikon: Icons.alternate_email_rounded, sifre: false, imlecGorunur: t >= 1.0 && t < 3.2, odak: t >= 1.0 && t < 3.2),
            const SizedBox(height: 14),
            _alan(context, ipucu: l.password, deger: sifre, ikon: Icons.lock_outline_rounded, sifre: true, imlecGorunur: t >= 3.2 && t < 5.4, odak: t >= 3.2 && t < 5.4),
            const SizedBox(height: 8),
            Align(
              alignment: Alignment.centerRight,
              child: Text(l.forgotPassword, style: context.text.bodySmall?.copyWith(color: AppColors.rose)),
            ),
            const SizedBox(height: 20),
            Stack(
              alignment: Alignment.center,
              children: [
                dokunus(t, 5.8, boyut: 64),
                PrimaryButton(label: l.signIn, onPressed: () {}, loading: t > 6.0 && t < 7.2),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(l.noAccount, style: context.text.bodyMedium),
                TextButton(onPressed: () {}, child: Text(l.createAccount)),
              ],
            ),
          ],
        );
      },
    );
  }
}
// ---------------------------------------------------------------------------
// Eşleşme: davet kodu oluşturulur, kod girilir, istek gönderilir
// ---------------------------------------------------------------------------

class HareketliEslesme extends StatelessWidget {
  const HareketliEslesme({super.key});

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final davetEkran = ((t - 3.0) / 0.5).clamp(0.0, 1.0);
        final kodEkran = ((t - 6.5) / 0.5).clamp(0.0, 1.0);
        final kod = yazilan('4X72Q', t, 7.6, 9.0);
        final gonderildi = t > 9.2;

        Widget kart({required IconData ikon, required String baslik, required String alt, required Gradient gradyan, required bool koyu, double dokunusAn = -1}) {
          return Stack(
            alignment: Alignment.center,
            children: [
              if (dokunusAn > 0) Positioned(right: 30, child: dokunus(t, dokunusAn, boyut: 56)),
              VisalCard(
                gradient: gradyan,
                child: Row(
                  children: [
                    Icon(ikon, color: koyu ? Colors.white : AppColors.midnight),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(baslik, style: context.text.titleSmall?.copyWith(color: koyu ? Colors.white : AppColors.midnight)),
                          const SizedBox(height: 2),
                          Text(alt, style: context.text.bodySmall?.copyWith(color: (koyu ? Colors.white : AppColors.midnight).withValues(alpha: .75))),
                        ],
                      ),
                    ),
                    Icon(Icons.chevron_right_rounded, color: koyu ? Colors.white70 : AppColors.midnight),
                  ],
                ),
              ),
            ],
          );
        }

        Widget baslikSatiri(String metin) => Row(
              children: [
                const Icon(Icons.arrow_back_rounded, size: 22),
                const SizedBox(width: 12),
                Text(metin, style: context.text.titleMedium),
              ],
            );

        final a = Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text('VISAL', style: context.text.titleMedium?.copyWith(letterSpacing: 4, fontWeight: FontWeight.w700)),
                  const Spacer(),
                  TextButton(onPressed: () {}, child: Text(l.signOut)),
                ],
              ),
              const SizedBox(height: 40),
              Text(l.pairGreeting('Selin'), style: context.text.titleMedium?.copyWith(color: context.palette.textSecondary)),
              const SizedBox(height: 8),
              Text(l.pairHeadline, style: context.text.displaySmall),
              const SizedBox(height: 12),
              Text(l.pairExplain, style: context.text.bodyMedium?.copyWith(color: context.palette.textSecondary)),
              const SizedBox(height: 32),
              kart(ikon: Icons.qr_code_2_rounded, baslik: l.createInvite, alt: l.shareCodeSubtitle, gradyan: AppColors.chatPlumTile, koyu: true, dokunusAn: 2.2),
              const SizedBox(height: 14),
              kart(ikon: Icons.keyboard_alt_outlined, baslik: l.enterPartnerCodeTitle, alt: l.enterCodeSubtitle, gradyan: AppColors.roseTile, koyu: false),
            ],
          ),
        );

        final b = Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              baslikSatiri(l.inviteTitle),
              const SizedBox(height: 24),
              Text(l.inviteBody, style: context.text.bodyMedium?.copyWith(color: context.palette.textSecondary)),
              const SizedBox(height: 24),
              VisalCard(
                radius: AppRadii.cardLarge,
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Text('VISAL-4X72Q', style: context.text.headlineSmall?.copyWith(letterSpacing: 3, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 8),
                    Text(l.pairingCodeTitle, style: context.text.bodySmall?.copyWith(color: context.palette.textSecondary)),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Center(child: _SahteQr()),
              const SizedBox(height: 20),
              Stack(
                alignment: Alignment.center,
                children: [
                  dokunus(t, 5.4, boyut: 64),
                  PrimaryButton(label: l.shareCode, onPressed: () {}),
                ],
              ),
            ],
          ),
        );

        final c = Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              baslikSatiri(l.enterPartnerCodeTitle),
              const SizedBox(height: 24),
              Text(l.enterPartnerCode, style: context.text.bodyMedium?.copyWith(color: context.palette.textSecondary)),
              const SizedBox(height: 28),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < 5; i++)
                    Container(
                      width: 46,
                      height: 56,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: i < kod.length ? AppColors.rose : context.palette.textSecondary.withValues(alpha: .35),
                          width: i < kod.length ? 1.6 : 1,
                        ),
                      ),
                      child: Text(i < kod.length ? kod[i] : '', style: context.text.headlineSmall),
                    ),
                ],
              ),
              const SizedBox(height: 28),
              if (gonderildi)
                VisalCard(
                  child: Column(
                    children: [
                      const Icon(Icons.mark_email_read_outlined, color: AppColors.rose, size: 32),
                      const SizedBox(height: 10),
                      Text(l.requestSent, style: context.text.titleMedium),
                      const SizedBox(height: 6),
                      Text(l.requestSentBody('Selin'), textAlign: TextAlign.center, style: context.text.bodySmall),
                    ],
                  ),
                )
              else
                PrimaryButton(label: l.continueLabel, onPressed: () {}),
            ],
          ),
        );

        return Scaffold(
          body: Stack(
            children: [
              if (davetEkran < 1) Positioned.fill(child: a),
              if (davetEkran > 0 && kodEkran < 1)
                Positioned.fill(
                  child: Transform.translate(
                    offset: Offset(0, (1 - davetEkran) * 700),
                    child: Container(color: Theme.of(context).scaffoldBackgroundColor, child: b),
                  ),
                ),
              if (kodEkran > 0)
                Positioned.fill(
                  child: Transform.translate(
                    offset: Offset(0, (1 - kodEkran) * 700),
                    child: Container(color: Theme.of(context).scaffoldBackgroundColor, child: c),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

/// Süs amaçlı sahte QR deseni (gerçek kod değildir).
class _SahteQr extends StatelessWidget {
  const _SahteQr();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 150,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14)),
      child: CustomPaint(painter: _QrBoyaci()),
    );
  }
}

class _QrBoyaci extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const hucre = 21;
    final boy = size.width / hucre;
    final boya = Paint()..color = Colors.black;
    bool kose(int x, int y) {
      final dx = x < 7 ? x : (x >= hucre - 7 ? x - (hucre - 7) : -1);
      final dy = y < 7 ? y : (y >= hucre - 7 ? y - (hucre - 7) : -1);
      if (dx < 0 || dy < 0) return false;
      return dx == 0 || dy == 0 || dx == 6 || dy == 6 || (dx >= 2 && dx <= 4 && dy >= 2 && dy <= 4);
    }
    for (var y = 0; y < hucre; y++) {
      for (var x = 0; x < hucre; x++) {
        final dolu = kose(x, y) || ((x * 7 + y * 13) % 5 < 2 && !(x < 8 && y < 8) && !(x >= hucre - 8 && y < 8));
        if (dolu) canvas.drawRect(Rect.fromLTWH(x * boy, y * boy, boy, boy), boya);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
// ---------------------------------------------------------------------------
// Kayıt: ad, e-posta, beta kodu ve şifre yazılır
// ---------------------------------------------------------------------------

class HareketliKayit extends StatelessWidget {
  const HareketliKayit({super.key});

  Widget _kutu(BuildContext context, String ipucu, String deger, bool odak, {bool sifre = false}) {
    final goster = sifre ? List.filled(deger.length, "•").join() : deger;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        border: Border.all(color: odak ? AppColors.rose : context.palette.textSecondary.withValues(alpha: .35), width: odak ? 1.6 : 1),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              deger.isEmpty ? ipucu : goster,
              style: context.text.bodyMedium?.copyWith(color: deger.isEmpty ? context.palette.textSecondary : context.palette.textPrimary),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final ad = yazilan('Selin', t, 0.8, 2.0);
        final eposta = yazilan('selin@visal.app', t, 2.4, 3.8);
        final beta = yazilan('BETA-SQTP-A8VR', t, 4.2, 5.8);
        final sifre = yazilan('cok-gizli-sifre', t, 6.2, 7.8);
        return AuthScaffold(
          title: l.createAccount,
          subtitle: l.registerSubtitle,
          children: [
            _kutu(context, l.nameLabel, ad, t >= 0.8 && t < 2.4),
            const SizedBox(height: 12),
            _kutu(context, l.email, eposta, t >= 2.4 && t < 4.2),
            const SizedBox(height: 12),
            _kutu(context, l.betaCodeLabel, beta, t >= 4.2 && t < 6.2),
            const SizedBox(height: 12),
            _kutu(context, l.password, sifre, t >= 6.2 && t < 8.2, sifre: true),
            const SizedBox(height: 20),
            Stack(
              alignment: Alignment.center,
              children: [
                dokunus(t, 8.6, boyut: 64),
                PrimaryButton(label: l.createAccount, onPressed: () {}, loading: t > 8.8 && t < 9.6),
              ],
            ),
          ],
        );
      },
    );
  }
}
// ---------------------------------------------------------------------------
// Hikâyemiz: zaman çizelgesi ve yeni an ekleme
// ---------------------------------------------------------------------------

class HareketliHikayemiz extends StatelessWidget {
  const HareketliHikayemiz({super.key});

  Widget _olay(BuildContext context, String yil, String ad, String aciklama, {required bool aktif}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 14,
              height: 14,
              margin: const EdgeInsets.only(top: 4),
              decoration: BoxDecoration(shape: BoxShape.circle, color: aktif ? AppColors.rose : context.palette.textSecondary),
            ),
            Container(width: 1, height: 54, color: context.palette.textSecondary.withValues(alpha: .3)),
          ],
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(yil, style: context.text.labelSmall?.copyWith(color: AppColors.rose, letterSpacing: 2)),
                Text(ad, style: context.text.titleSmall),
                Text(aciklama, style: context.text.bodySmall),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final formAcik = ((t - 4.4) / 0.5).clamp(0.0, 1.0) - ((t - 7.8) / 0.5).clamp(0.0, 1.0);
        final baslik = yazilan('İlk evimiz', t, 5.4, 7.0);
        final eklendi = ((t - 8.2) / 0.6).clamp(0.0, 1.0);
        final olaylar = [
          ('2023', 'İlk tanışma', 'Kahve molasında başlayan her şey.', 0.3),
          ('2024', 'İlk yolculuk', 'Kapadokya - ilk balon, ilk fotoğraf.', 0.8),
          ('2025', 'Nişan', 'Aileler tanıştı, halka takıldı.', 1.3),
          ('2026', 'Düğün', 'Bizim günümüz - yakında!', 1.8),
        ];
        return Scaffold(
          appBar: AppBar(title: Text(l.ourStory)),
          floatingActionButton: Stack(
            alignment: Alignment.center,
            children: [
              dokunus(t, 4.2, boyut: 64),
              FloatingActionButton.extended(onPressed: () {}, icon: const Icon(Icons.add_rounded), label: Text(l.addToStory)),
            ],
          ),
          body: Stack(
            children: [
              ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 110),
                children: [
                  for (final (yil, ad, aciklama, bas) in olaylar)
                    belir(t, bas, bas + 0.7, _olay(context, yil, ad, aciklama, aktif: true)),
                  if (eklendi > 0)
                    Opacity(
                      opacity: eklendi,
                      child: _olay(context, '2026', baslik.isEmpty ? 'Yeni an' : baslik, 'Hikâyeye eklendi', aktif: false),
                    ),
                ],
              ),
              if (formAcik > 0)
                Positioned(
                  left: 0, right: 0, bottom: 0,
                  child: Transform.translate(
                    offset: Offset(0, 420 * (1 - formAcik)),
                    child: Opacity(
                      opacity: formAcik.clamp(0.0, 1.0),
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                        decoration: BoxDecoration(
                          color: context.palette.card,
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                          boxShadow: const [BoxShadow(color: Colors.black38, blurRadius: 30)],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: context.palette.textSecondary.withValues(alpha: .4), borderRadius: BorderRadius.circular(99)))),
                            const SizedBox(height: 14),
                            Text(l.addToStoryTitle, style: context.text.titleMedium),
                            const SizedBox(height: 14),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                              decoration: BoxDecoration(border: Border.all(color: baslik.isEmpty ? context.palette.textSecondary.withValues(alpha: .4) : AppColors.rose), borderRadius: BorderRadius.circular(14)),
                              child: Text(baslik.isEmpty ? l.titleField : '$baslik${t < 7.2 ? imlec(t) : ''}', style: context.text.bodyMedium),
                            ),
                            const SizedBox(height: 16),
                            PrimaryButton(label: l.save, onPressed: () {}),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Kapsül detayı: geri sayım ve açılma anı
// ---------------------------------------------------------------------------

class HareketliKapsulDetay extends StatelessWidget {
  const HareketliKapsulDetay({super.key});

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final acildi = t > 5.5;
        final kalanSn = ((52 * 24 * 3600) - (t * 900)).round().clamp(0, 1 << 31);
        final gun = kalanSn ~/ 86400;
        final saat = (kalanSn % 86400) ~/ 3600;
        final dakika = (kalanSn % 3600) ~/ 60;
        final saniye = kalanSn % 60;

        Widget birim(int deger, String etiket) => Column(
              children: [
                Text('$deger', style: context.text.displaySmall?.copyWith(color: AppColors.ivory, fontWeight: FontWeight.w600)),
                Text(etiket, style: context.text.labelSmall?.copyWith(color: AppColors.ivory.withValues(alpha: .7))),
              ],
            );

        return Scaffold(
          backgroundColor: AppColors.midnight,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            title: Row(
              children: [
                const VisalMark(size: 26),
                const SizedBox(width: 10),
                Text(l.memoryCapsule, style: context.text.titleMedium?.copyWith(color: AppColors.ivory)),
              ],
            ),
          ),
          body: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: 0.08),
                    border: Border.all(color: AppColors.rose.withValues(alpha: .5)),
                  ),
                  child: Icon(acildi ? Icons.lock_open_rounded : Icons.lock_rounded, color: AppColors.rose, size: 48),
                ),
                const SizedBox(height: 28),
                Text('Yıldönümümüz için', textAlign: TextAlign.center, style: context.text.headlineSmall?.copyWith(color: AppColors.ivory)),
                const SizedBox(height: 8),
                Text('8 Şubat 2027 · 20:30', style: context.text.bodyMedium?.copyWith(color: AppColors.ivory.withValues(alpha: .7))),
                const SizedBox(height: 36),
                if (!acildi) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      birim(gun, l.dayUnit),
                      birim(saat, l.hourUnit),
                      birim(dakika, l.minuteUnit),
                      birim(saniye, l.secondUnit),
                    ],
                  ),
                  const SizedBox(height: 36),
                  Text(l.willNotifyYou, style: context.text.bodySmall?.copyWith(color: AppColors.ivory.withValues(alpha: .6))),
                ] else ...[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [Color(0xFF4A2742), Color(0xFFB0707A)]),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.photo_outlined, color: Colors.white70),
                        const SizedBox(height: 40),
                        Text(
                          'Seni seviyorum. Bu kapsülü açtığın gün yanımda ol.',
                          style: context.text.bodyLarge?.copyWith(color: Colors.white, fontStyle: FontStyle.italic),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(l.opened, style: context.text.labelMedium?.copyWith(color: AppColors.rose)),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
// ---------------------------------------------------------------------------
// Anı detayı: fotoğraf açılır, bilgi kartı gelir, kalp işaretlenir
// ---------------------------------------------------------------------------

class HareketliAniDetay extends StatelessWidget {
  const HareketliAniDetay({super.key});

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final kart = ((t - 2.2) / 0.6).clamp(0.0, 1.0);
        final favori = t > 4.6;
        return Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            children: [
              Positioned.fill(
                child: Transform.scale(
                  scale: 1 + 0.05 * (t / 10),
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFFEBB2BA), Color(0xFF4A2742), Color(0xFF120C14)], stops: [0, .55, 1]),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 24, left: 16, right: 16,
                child: Row(
                  children: [
                    const Icon(Icons.arrow_back_rounded, color: Colors.white),
                    const Spacer(),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        dokunus(t, 4.4, boyut: 48),
                        Icon(favori ? Icons.favorite_rounded : Icons.favorite_border_rounded, color: favori ? AppColors.rose : Colors.white, size: 26),
                      ],
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 0, right: 0, bottom: 0,
                child: Transform.translate(
                  offset: Offset(0, 220 * (1 - kart)),
                  child: Opacity(
                    opacity: kart.clamp(0.0, 1.0),
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
                      decoration: const BoxDecoration(
                        color: Color(0xFF171019),
                        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Kapadokya balon turu', style: context.text.headlineSmall?.copyWith(color: AppColors.ivory)),
                          const SizedBox(height: 4),
                          Text('14 Şubat 2026 · Kapadokya', style: context.text.bodySmall?.copyWith(color: AppColors.ivory.withValues(alpha: .65))),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 8,
                            children: [
                              Chip(label: Text(l.specialChip)),
                              Chip(label: Text(l.travelChip)),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            children: [
                              const CircleAvatar(radius: 12, backgroundColor: AppColors.rose, child: Text('S', style: TextStyle(fontSize: 11, color: AppColors.midnight))),
                              const SizedBox(width: 8),
                              Text(l.addedByMe, style: context.text.bodySmall?.copyWith(color: AppColors.ivory.withValues(alpha: .7))),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              const Icon(Icons.music_note_rounded, size: 16, color: AppColors.rose),
                              const SizedBox(width: 6),
                              Text(l.listenSong, style: context.text.bodySmall?.copyWith(color: AppColors.rose)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Kilit ekranı: PIN girilir ve kilit açılır
// ---------------------------------------------------------------------------

class HareketliKilit extends StatelessWidget {
  const HareketliKilit({super.key});

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final hane = ((t - 0.8) / 0.6).floor().clamp(0, 4);
        final acildi = t > 4.2;
        return Scaffold(
          backgroundColor: AppColors.midnight,
          body: Stack(
            children: [
              Positioned.fill(
                child: Opacity(
                  opacity: acildi ? (1 - ((t - 4.2) / 0.8).clamp(0.0, 1.0)) : 1,
                  child: SafeArea(
                    child: Column(
                      children: [
                        const Spacer(flex: 2),
                        const VisalMark(size: 72),
                        const SizedBox(height: 22),
                        Text(l.appLocked, style: context.text.headlineSmall?.copyWith(color: AppColors.ivory)),
                        const SizedBox(height: 8),
                        Text(l.enterPin, style: context.text.bodyMedium?.copyWith(color: AppColors.ivory.withValues(alpha: .7))),
                        const SizedBox(height: 30),
                        PinDots(length: hane, error: false),
                        const Spacer(),
                        PinPad(
                          onDigit: (_) {},
                          onDelete: () {},
                          biometricKind: BiometricKind.fingerprint,
                        ),
                        const SizedBox(height: 24),
                      ],
                    ),
                  ),
                ),
              ),
              if (acildi)
                Center(
                  child: Opacity(
                    opacity: ((t - 4.4) / 0.6).clamp(0.0, 1.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.lock_open_rounded, color: AppColors.rose, size: 64),
                        const SizedBox(height: 12),
                        Text(l.loginTitle, style: context.text.headlineSmall?.copyWith(color: AppColors.ivory)),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
// ---------------------------------------------------------------------------
// Plan editörü: alanlar doldurulur ve kaydedilir
// ---------------------------------------------------------------------------

class HareketliPlanEditor extends StatelessWidget {
  const HareketliPlanEditor({super.key});

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final baslik = yazilan('Mum ışığında akşam yemeği', t, 1.0, 3.0);
        final konum = yazilan('Sahil Restoranı', t, 4.8, 6.2);
        final not = yazilan('Rezervasyon var', t, 6.6, 7.6);
        final kaydedildi = t > 8.8;
        Widget alan(String ipucu, String deger, {bool odak = false, IconData? ikon}) => Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                border: Border.all(color: odak ? AppColors.rose : context.palette.textSecondary.withValues(alpha: .35), width: odak ? 1.6 : 1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  if (ikon != null) ...[
                    Icon(ikon, size: 18, color: odak ? AppColors.rose : context.palette.textSecondary),
                    const SizedBox(width: 8),
                  ],
                  Expanded(
                    child: Text(
                      deger.isEmpty ? ipucu : deger,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.bodyMedium?.copyWith(color: deger.isEmpty ? context.palette.textSecondary : context.palette.textPrimary),
                    ),
                  ),
                ],
              ),
            );
        return Scaffold(
          appBar: AppBar(title: Text(l.newPlan)),
          body: Stack(
            children: [
              ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                children: [
                  alan(l.titleField, baslik, odak: t >= 1 && t < 3.2),
                  const SizedBox(height: 18),
                  Text(l.categoryLabel, style: context.text.titleSmall),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final c in [EventCategory.special, EventCategory.date, EventCategory.travel])
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            if (c == EventCategory.date) dokunus(t, 3.6),
                            PillChip(
                              label: '${c.emoji} ${eventCategoryLabel(l, c)}',
                              selected: c == EventCategory.date && t > 3.4,
                              onTap: () {},
                            ),
                          ],
                        ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Expanded(child: alan(l.dateLabel, t > 4.2 ? '14 Şubat 2027' : '', ikon: Icons.calendar_today_rounded, odak: t >= 4.0 && t < 4.8)),
                      const SizedBox(width: 10),
                      Expanded(child: alan(l.timeLabel, t > 4.4 ? '20:30' : '', ikon: Icons.schedule_rounded, odak: t >= 4.2 && t < 5.0)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  alan(l.locationField, konum, ikon: Icons.place_outlined, odak: t >= 4.8 && t < 6.4),
                  const SizedBox(height: 12),
                  alan(l.noteLabel, not, odak: t >= 6.6 && t < 7.8),
                  const SizedBox(height: 24),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      dokunus(t, 8.4, boyut: 64),
                      PrimaryButton(label: l.save, onPressed: () {}),
                    ],
                  ),
                ],
              ),
              if (kaydedildi)
                Center(
                  child: Opacity(
                    opacity: ((t - 8.8) / 0.4).clamp(0.0, 1.0),
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(color: context.palette.card, shape: BoxShape.circle),
                      child: const Icon(Icons.check_rounded, color: AppColors.success, size: 48),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Tema seçimi: seçenekler sırayla seçilir
// ---------------------------------------------------------------------------

class HareketliTema extends StatelessWidget {
  const HareketliTema({super.key});

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final secim = t < 3 ? 0 : (t < 6 ? 1 : 2);
        Widget secenek(int i, String ad, String alt) => Container(
              color: secim == i ? AppColors.rose.withValues(alpha: .10) : null,
              child: ListTile(
                leading: Icon(secim == i ? Icons.radio_button_checked : Icons.radio_button_off, color: secim == i ? AppColors.rose : null),
                title: Text(ad, style: context.text.bodyLarge),
                subtitle: Text(alt, style: context.text.bodySmall),
                trailing: secim == i ? const Icon(Icons.check_rounded, color: AppColors.rose) : null,
              ),
            );
        return Scaffold(
          appBar: AppBar(title: Text(l.themeLabel)),
          body: ListView(
            children: [
              Stack(children: [secenek(0, l.themeSystem, l.systemThemeSub), Positioned(right: 20, top: 12, child: dokunus(t, 2.2))]),
              Stack(children: [secenek(1, l.themeLight, l.lightThemeSub), Positioned(right: 20, top: 12, child: dokunus(t, 5.2))]),
              Stack(children: [secenek(2, 'VISAL Dark', l.darkThemeSub), Positioned(right: 20, top: 12, child: dokunus(t, 8.2))]),
            ],
          ),
        );
      },
    );
  }
}
// ---------------------------------------------------------------------------
// Sorular listesi: kategori açılır ve soru seçilir
// ---------------------------------------------------------------------------

class HareketliSorular extends StatelessWidget {
  const HareketliSorular({super.key});

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final sayfaAcik = ((t - 2.0) / 0.5).clamp(0.0, 1.0) - ((t - 7.6) / 0.5).clamp(0.0, 1.0);
        final secili = t > 4.4;
        final kategoriler = [QuestionCategory.romantic, QuestionCategory.fun, QuestionCategory.past, QuestionCategory.future];
        return Scaffold(
          appBar: AppBar(title: Text(l.questionsTitle)),
          body: Stack(
            children: [
              ListView(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 40),
                children: [
                  VisalCard(
                    gradient: AppColors.chatPlumTile,
                    radius: AppRadii.cardLarge,
                    padding: const EdgeInsets.all(22),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.wb_sunny_outlined, color: AppColors.rose, size: 20),
                            const SizedBox(width: 8),
                            Text(l.questionOfTheDay, style: context.text.labelLarge?.copyWith(color: AppColors.rose)),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text('Birlikte tekrar yaşamak istediğin gün hangisi?', style: context.text.headlineSmall?.copyWith(color: Colors.white, fontWeight: FontWeight.w500)),
                        const SizedBox(height: 18),
                        SizedBox(
                          width: double.infinity,
                          child: GradientButton(label: l.shareYourAnswer, height: 50, onPressed: () {}),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  SectionHeader(title: l.categoriesHeader),
                  GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 2.6,
                    children: [
                      for (var i = 0; i < kategoriler.length; i++)
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            if (i == 1) dokunus(t, 1.8, boyut: 52),
                            VisalCard(
                              padding: const EdgeInsets.symmetric(horizontal: 14),
                              radius: AppRadii.tile,
                              child: Row(
                                children: [
                                  Text(kategoriler[i].emoji, style: const TextStyle(fontSize: 22)),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Text(
                                      questionCategoryLabel(l, kategoriler[i]),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: context.text.titleSmall?.copyWith(fontSize: 13),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                ],
              ),
              if (sayfaAcik > 0)
                Positioned(
                  left: 0, right: 0, bottom: 0, top: 0.35 * MediaQuery.sizeOf(context).height,
                  child: Transform.translate(
                    offset: Offset(0, 500 * (1 - sayfaAcik)),
                    child: Opacity(
                      opacity: sayfaAcik.clamp(0.0, 1.0),
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                        decoration: BoxDecoration(
                          color: context.palette.card,
                          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: context.palette.textSecondary.withValues(alpha: .4), borderRadius: BorderRadius.circular(99)))),
                            const SizedBox(height: 12),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: Text('${kategoriler[1].emoji} ${questionCategoryLabel(l, kategoriler[1])}', style: context.text.titleMedium),
                            ),
                            const SizedBox(height: 8),
                            for (final soru in ['En komik ortak anınız hangisi?', 'Bir günlüğüne yer değiştirseniz ne yapardınız?', 'İlk izlenimin neydi?'])
                              Container(
                                color: secili && soru.startsWith('Bir') ? AppColors.rose.withValues(alpha: .12) : null,
                                child: ListTile(
                                  title: Text(soru, style: context.text.bodyMedium),
                                  trailing: const Icon(Icons.chevron_right_rounded),
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Profil düzenleme: ad değiştirilir, doğum günü seçilir, kaydedilir
// ---------------------------------------------------------------------------

class HareketliProfilDuzenle extends StatelessWidget {
  const HareketliProfilDuzenle({super.key});

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final ek = yazilan(' A.', t, 1.2, 2.2);
        final dogum = t > 3.6;
        final kaydedildi = t > 6.6;
        return Scaffold(
          appBar: AppBar(title: Text(l.editProfileTitle)),
          body: Stack(
            children: [
              ListView(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
                children: [
                  Center(
                    child: Stack(
                      children: [
                        AppAvatar(name: 'Kaan', size: 112, ring: true),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: const BoxDecoration(color: AppColors.midnight, shape: BoxShape.circle),
                            child: const Icon(Icons.photo_camera_outlined, size: 16, color: AppColors.rose),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                    decoration: BoxDecoration(
                      border: Border.all(color: t >= 0.8 && t < 2.6 ? AppColors.rose : context.palette.textSecondary.withValues(alpha: .35)),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text('Kaan$ek', style: context.text.bodyLarge),
                  ),
                  const SizedBox(height: 12),
                  Stack(
                    alignment: Alignment.centerRight,
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                        decoration: BoxDecoration(
                          border: Border.all(color: t >= 3.0 && t < 4.2 ? AppColors.rose : context.palette.textSecondary.withValues(alpha: .35)),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(dogum ? '3 Haziran 1995' : l.birthdayLabel, style: context.text.bodyLarge),
                      ),
                      Padding(padding: const EdgeInsets.only(right: 12), child: dokunus(t, 3.0, boyut: 40)),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      dokunus(t, 6.2, boyut: 64),
                      PrimaryButton(label: l.save, onPressed: () {}),
                    ],
                  ),
                ],
              ),
              if (kaydedildi)
                Center(
                  child: Opacity(
                    opacity: ((t - 6.6) / 0.4).clamp(0.0, 1.0),
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(color: context.palette.card, shape: BoxShape.circle),
                      child: const Icon(Icons.check_rounded, color: AppColors.success, size: 48),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// İlişkimiz: tarihler seçilir, gün sayacı artar
// ---------------------------------------------------------------------------

class HareketliIlikimiz extends StatelessWidget {
  const HareketliIlikimiz({super.key});

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final baslangic = t > 1.8;
        final yildonumu = t > 3.6;
        final gun = baslangic ? (482 * ((t - 1.8) / 4.0).clamp(0.0, 1.0)).round() : 0;
        return Scaffold(
          appBar: AppBar(title: Text(l.relationshipTitle)),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
            children: [
              Text(l.relationshipExplain, style: context.text.bodyMedium?.copyWith(color: context.palette.textSecondary)),
              const SizedBox(height: 24),
              Stack(
                alignment: Alignment.centerRight,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                    decoration: BoxDecoration(
                      border: Border.all(color: t >= 1.2 && t < 2.2 ? AppColors.rose : context.palette.textSecondary.withValues(alpha: .35)),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(baslangic ? '12 Mart 2025' : l.relationshipStartDateLabel, style: context.text.bodyLarge),
                  ),
                  Padding(padding: const EdgeInsets.only(right: 12), child: dokunus(t, 1.2, boyut: 40)),
                ],
              ),
              if (baslangic) ...[
                const SizedBox(height: 8),
                Text(l.daysTogetherLong(formatThousands(gun)), style: context.text.labelMedium),
              ],
              const SizedBox(height: 16),
              Stack(
                alignment: Alignment.centerRight,
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                    decoration: BoxDecoration(
                      border: Border.all(color: t >= 3.0 && t < 4.0 ? AppColors.rose : context.palette.textSecondary.withValues(alpha: .35)),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(yildonumu ? '8 Şubat' : l.anniversaryLabel, style: context.text.bodyLarge),
                  ),
                  Padding(padding: const EdgeInsets.only(right: 12), child: dokunus(t, 3.0, boyut: 40)),
                ],
              ),
              const SizedBox(height: 24),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.wallpaper_rounded, size: 18),
                label: Text(l.homeCoverPhoto),
              ),
              const SizedBox(height: 28),
              PrimaryButton(label: l.save, onPressed: () {}),
            ],
          ),
        );
      },
    );
  }
}
// ---------------------------------------------------------------------------
// Gizlilik: anahtarlar açılır/kapanır, bildirim içeriği seçilir
// ---------------------------------------------------------------------------

class HareketliGizlilik extends StatelessWidget {
  const HareketliGizlilik({super.key});

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final cevrimici = !(t >= 1.6 && t < 3.6);
        final okundu = t >= 4.6;
        final gizli = t >= 7.2;
        return Scaffold(
          appBar: AppBar(title: Text(l.privacyLabel)),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
            children: [
              VisalCard(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Column(
                  children: [
                    Stack(
                      children: [
                        SwitchListTile(
                          value: cevrimici,
                          onChanged: (_) {},
                          title: Text(l.onlineStatus),
                          subtitle: Text(l.onlineStatusSub),
                        ),
                        Positioned(right: 12, top: 10, child: dokunus(t, 1.4, boyut: 44)),
                      ],
                    ),
                    SwitchListTile(value: true, onChanged: (_) {}, title: Text(l.lastSeen)),
                    Stack(
                      children: [
                        SwitchListTile(
                          value: okundu,
                          onChanged: (_) {},
                          title: Text(l.readReceipts),
                          subtitle: Text(l.readReceiptsSub),
                        ),
                        Positioned(right: 12, top: 10, child: dokunus(t, 4.4, boyut: 44)),
                      ],
                    ),
                    SwitchListTile(value: true, onChanged: (_) {}, title: Text(l.moodVisibility)),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(l.notifContent, style: context.text.titleMedium),
              const SizedBox(height: 10),
              VisalCard(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Column(
                  children: [
                    RadioListTile<bool>(
                      value: true,
                      groupValue: gizli ? false : true,
                      onChanged: (_) {},
                      title: Text(l.notifNormal),
                      subtitle: Text(l.notifNormalOrnek),
                    ),
                    Stack(
                      children: [
                        RadioListTile<bool>(
                          value: false,
                          groupValue: gizli ? false : true,
                          onChanged: (_) {},
                          title: Text(l.notifHidden),
                          subtitle: Text(l.notifHiddenOrnek),
                        ),
                        Positioned(right: 20, top: 16, child: dokunus(t, 7.0, boyut: 44)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(l.privacyExplain, style: context.text.bodySmall),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Partner yönetimi: eşleşmeyi sonlandırma onayı
// ---------------------------------------------------------------------------

class HareketliPartnerYonetimi extends StatelessWidget {
  const HareketliPartnerYonetimi({super.key});

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final onay = ((t - 6.6) / 0.4).clamp(0.0, 1.0) - ((t - 9.0) / 0.4).clamp(0.0, 1.0);
        return Scaffold(
          appBar: AppBar(title: Text(l.partnerManagementTitle)),
          body: Stack(
            children: [
              ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
                children: [
                  VisalCard(
                    child: Column(
                      children: [
                        AppAvatar(name: 'Selin', size: 84, ring: true),
                        const SizedBox(height: 12),
                        Text('Selin', style: context.text.titleLarge),
                        const SizedBox(height: 4),
                        Text(l.togetherSince('12.03.2025'), style: context.text.bodySmall),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(l.partnerExplain, style: context.text.bodySmall),
                  const SizedBox(height: 20),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      dokunus(t, 6.2, boyut: 64),
                      OutlinedButton.icon(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(foregroundColor: AppColors.error),
                        icon: const Icon(Icons.link_off_rounded),
                        label: Text(l.endPairingButton),
                      ),
                    ],
                  ),
                ],
              ),
              if (onay > 0)
                Center(
                  child: Opacity(
                    opacity: onay.clamp(0.0, 1.0),
                    child: Container(
                      margin: const EdgeInsets.all(28),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(color: context.palette.card, borderRadius: BorderRadius.circular(24)),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l.endPairingTitle, style: context.text.titleMedium),
                          const SizedBox(height: 8),
                          Text(l.endPairingBody('Selin'), style: context.text.bodyMedium),
                          const SizedBox(height: 16),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextButton(onPressed: () {}, child: Text(l.cancel)),
                              const SizedBox(width: 8),
                              Stack(
                                alignment: Alignment.center,
                                children: [
                                  dokunus(t, 8.6, boyut: 48),
                                  FilledButton(
                                    style: FilledButton.styleFrom(backgroundColor: AppColors.error),
                                    onPressed: () {},
                                    child: Text(l.endPairingConfirm),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}
// ---------------------------------------------------------------------------
// Hesap: şifre değiştirilir, hesap silme onayı açılır
// ---------------------------------------------------------------------------

class HareketliHesap extends StatelessWidget {
  const HareketliHesap({super.key});

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final sheet = ((t - 1.8) / 0.4).clamp(0.0, 1.0) - ((t - 6.8) / 0.4).clamp(0.0, 1.0);
        final silOnay = ((t - 7.8) / 0.4).clamp(0.0, 1.0) - ((t - 9.0) / 0.4).clamp(0.0, 1.0);
        final mevcut = yazilan('eski-sifre', t, 2.6, 3.6);
        final yeni = yazilan('yeni-sifre', t, 3.8, 5.2);
        return Scaffold(
          appBar: AppBar(title: Text(l.accountLabel)),
          body: Stack(
            children: [
              ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
                children: [
                  VisalCard(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Column(
                      children: [
                        ListTile(leading: const SoftIcon(Icons.alternate_email_rounded, size: 36), title: Text(l.email), subtitle: const Text('k@visal.app')),
                        Stack(
                          children: [
                            ListTile(leading: const SoftIcon(Icons.key_rounded, size: 36), title: Text(l.changePassword), trailing: const Icon(Icons.chevron_right_rounded)),
                            Positioned(right: 20, top: 12, child: dokunus(t, 1.4, boyut: 44)),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  VisalCard(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Column(
                      children: [
                        ListTile(leading: const SoftIcon(Icons.download_rounded, size: 36), title: Text(l.downloadData), subtitle: Text(l.downloadDataSub)),
                        Stack(
                          children: [
                            ListTile(leading: const SoftIcon(Icons.delete_forever_outlined, size: 36, color: AppColors.error), title: Text(l.deleteAccount, style: const TextStyle(color: AppColors.error)), subtitle: Text(l.deleteAccountSub)),
                            Positioned(right: 20, top: 12, child: dokunus(t, 7.4, boyut: 44)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (sheet > 0)
                Positioned(
                  left: 0, right: 0, bottom: 0,
                  child: Transform.translate(
                    offset: Offset(0, 420 * (1 - sheet)),
                    child: Opacity(
                      opacity: sheet.clamp(0.0, 1.0),
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                        decoration: BoxDecoration(color: context.palette.card, borderRadius: const BorderRadius.vertical(top: Radius.circular(24)), boxShadow: const [BoxShadow(color: Colors.black38, blurRadius: 30)]),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: context.palette.textSecondary.withValues(alpha: .4), borderRadius: BorderRadius.circular(99)))),
                            const SizedBox(height: 14),
                            Text(l.changePassword, style: context.text.titleMedium),
                            const SizedBox(height: 14),
                            Container(width: double.infinity, padding: const EdgeInsets.all(12), decoration: BoxDecoration(border: Border.all(color: mevcut.isEmpty ? context.palette.textSecondary.withValues(alpha: .4) : AppColors.rose), borderRadius: BorderRadius.circular(14)), child: Text(mevcut.isEmpty ? l.currentPassword : List.filled(mevcut.length, "•").join(), style: context.text.bodyMedium)),
                            const SizedBox(height: 10),
                            Container(width: double.infinity, padding: const EdgeInsets.all(12), decoration: BoxDecoration(border: Border.all(color: yeni.isEmpty ? context.palette.textSecondary.withValues(alpha: .4) : AppColors.rose), borderRadius: BorderRadius.circular(14)), child: Text(yeni.isEmpty ? l.newPassword : List.filled(yeni.length, "•").join(), style: context.text.bodyMedium)),
                            const SizedBox(height: 16),
                            Stack(alignment: Alignment.center, children: [dokunus(t, 5.6, boyut: 64), PrimaryButton(label: l.updateButton, onPressed: () {})]),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              if (silOnay > 0)
                Center(
                  child: Opacity(
                    opacity: silOnay.clamp(0.0, 1.0),
                    child: Container(
                      margin: const EdgeInsets.all(28),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(color: context.palette.card, borderRadius: BorderRadius.circular(24)),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l.deleteConfirmTitle, style: context.text.titleMedium),
                          const SizedBox(height: 8),
                          Text(l.deleteConfirmBody, style: context.text.bodyMedium),
                          const SizedBox(height: 10),
                          Text(l.deleteConfirmHint, style: context.text.bodySmall),
                          const SizedBox(height: 14),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextButton(onPressed: () {}, child: Text(l.cancel)),
                              const SizedBox(width: 8),
                              FilledButton(style: FilledButton.styleFrom(backgroundColor: AppColors.error), onPressed: () {}, child: Text(l.deleteAccount)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Bildirim ayarları: anahtarlar açılır/kapanır
// ---------------------------------------------------------------------------

class HareketliBildirimAyarlari extends StatelessWidget {
  const HareketliBildirimAyarlari({super.key});

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final mesaj = !(t >= 1.6 && t < 3.2);
        final sevgi = !(t >= 3.6 && t < 5.2);
        final ani = !(t >= 5.6 && t < 7.2);
        Widget anahtar(int sira, String ad, bool deger) {
          return Stack(
            children: [
              SwitchListTile(value: deger, onChanged: (_) {}, title: Text(ad)),
              if (sira >= 0) Positioned(right: 12, top: 10, child: dokunus(t, 1.4 + sira * 2.0, boyut: 44)),
            ],
          );
        }
        return Scaffold(
          appBar: AppBar(title: Text(l.notificationsLabel)),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
            children: [
              VisalCard(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Column(
                  children: [
                    anahtar(0, l.newMessage, mesaj),
                    anahtar(1, l.partnerThinking, sevgi),
                    anahtar(2, l.newMemory, ani),
                    SwitchListTile(value: true, onChanged: (_) {}, title: Text(l.capsuleOpened)),
                    SwitchListTile(value: true, onChanged: (_) {}, title: Text(l.upcomingSpecial)),
                    SwitchListTile(value: true, onChanged: (_) {}, title: Text(l.dailyQuestion)),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
// ---------------------------------------------------------------------------
// Anı editörü: medya yüklenir, başlık/açıklama yazılır, kaydedilir
// ---------------------------------------------------------------------------

class HareketliAniEditor extends StatelessWidget {
  const HareketliAniEditor({super.key});

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final yukleme = ((t - 1.4) / 2.6).clamp(0.0, 1.0);
        final baslik = yazilan('Gün batımı', t, 4.4, 5.6);
        final aciklama = yazilan('Sahilde ilk akşamımız', t, 5.8, 7.0);
        final ozel = t > 7.6;
        final kaydedildi = t > 9.0;
        return Scaffold(
          appBar: AppBar(title: Text(l.newMemory)),
          body: Stack(
            children: [
              ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      if (yukleme == 0)
                        Container(
                          height: 180,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: context.palette.textSecondary.withValues(alpha: .35)),
                          ),
                          child: const Center(child: Icon(Icons.add_photo_alternate_outlined, size: 40)),
                        )
                      else
                        Container(
                          height: 180,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            gradient: const LinearGradient(colors: [Color(0xFFEBB2BA), Color(0xFF4A2742)]),
                          ),
                          padding: const EdgeInsets.all(14),
                          alignment: Alignment.bottomCenter,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              LinearProgressIndicator(value: yukleme, minHeight: 5, borderRadius: BorderRadius.circular(4)),
                              const SizedBox(height: 6),
                              Text(l.uploading((yukleme * 100).round()), style: const TextStyle(color: Colors.white, fontSize: 12)),
                            ],
                          ),
                        ),
                      Positioned(right: 10, top: 10, child: dokunus(t, 1.2, boyut: 44)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(border: Border.all(color: t >= 4.4 && t < 5.8 ? AppColors.rose : context.palette.textSecondary.withValues(alpha: .35)), borderRadius: BorderRadius.circular(14)),
                    child: Text(baslik.isEmpty ? l.titleField : baslik, style: context.text.bodyMedium),
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(border: Border.all(color: t >= 5.8 && t < 7.2 ? AppColors.rose : context.palette.textSecondary.withValues(alpha: .35)), borderRadius: BorderRadius.circular(14)),
                    child: Text(aciklama.isEmpty ? l.descriptionField : aciklama, style: context.text.bodyMedium),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                          decoration: BoxDecoration(border: Border.all(color: context.palette.textSecondary.withValues(alpha: .35)), borderRadius: BorderRadius.circular(14)),
                          child: Row(children: [const Icon(Icons.calendar_today_rounded, size: 16), const SizedBox(width: 8), Text(l.dateLabel, style: context.text.bodyMedium)]),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(border: Border.all(color: context.palette.textSecondary.withValues(alpha: .35)), borderRadius: BorderRadius.circular(14)),
                        child: const Text('🌅', style: TextStyle(fontSize: 18)),
                      ),
                    ],
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    value: ozel,
                    onChanged: (_) {},
                    title: Text(l.specialSwitch),
                    subtitle: Text(l.specialSwitchSub),
                  ),
                  const SizedBox(height: 12),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      dokunus(t, 8.6, boyut: 64),
                      PrimaryButton(label: l.saveMemory, onPressed: () {}),
                    ],
                  ),
                ],
              ),
              if (kaydedildi)
                Center(
                  child: Opacity(
                    opacity: ((t - 9.0) / 0.4).clamp(0.0, 1.0),
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(color: context.palette.card, shape: BoxShape.circle),
                      child: const Icon(Icons.check_rounded, color: AppColors.success, size: 48),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Eşleşme kutlaması: kalpler uçuşur, başla butonuna basılır
// ---------------------------------------------------------------------------

class HareketliKutlama extends StatelessWidget {
  const HareketliKutlama({super.key});

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        return Scaffold(
          backgroundColor: AppColors.midnight,
          body: Stack(
            children: [
              for (var i = 0; i < 14; i++)
                Positioned(
                  left: ((i * 73) % 320).toDouble(),
                  bottom: ((t * 46 + i * 37) % 620),
                  child: Opacity(
                    opacity: (0.25 + (i % 4) * 0.15),
                    child: Icon(
                      Icons.favorite_rounded,
                      size: 12.0 + (i % 3) * 7,
                      color: i.isEven ? AppColors.rose : AppColors.mauve,
                    ),
                  ),
                ),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const VisalMark(size: 64),
                    const SizedBox(height: 24),
                    Text(l.pairedTitle, textAlign: TextAlign.center, style: context.text.headlineMedium?.copyWith(color: AppColors.ivory)),
                    const SizedBox(height: 8),
                    Text('Kaan & Selin', style: context.text.bodyLarge?.copyWith(color: AppColors.rose, letterSpacing: 1)),
                    const SizedBox(height: 32),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        dokunus(t, 4.0, boyut: 72),
                        GradientButton(label: l.startExploring, onPressed: () {}),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
// ---------------------------------------------------------------------------
// QR tarama: kamera çerçevesi taranır, kod bulunur ve istek gönderilir
// ---------------------------------------------------------------------------

class HareketliQrTarama extends StatelessWidget {
  const HareketliQrTarama({super.key});

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final tarandi = t > 4.4;
        final gecis = ((t - 6.0) / 0.5).clamp(0.0, 1.0);
        final taramaCizgisi = 120 + ((t * 90) % 200);
        return Scaffold(
          backgroundColor: Colors.black,
          body: Stack(
            children: [
              Positioned.fill(
                child: Opacity(
                  opacity: 1 - gecis,
                  child: Column(
                    children: [
                      SafeArea(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          child: Row(
                            children: [
                              const Icon(Icons.close_rounded, color: Colors.white),
                              const SizedBox(width: 16),
                              Text(l.scanTitle, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: Center(
                          child: SizedBox(
                            width: 240,
                            height: 240,
                            child: Stack(
                              children: [
                                // köşe çerçeveleri
                                for (final kose in [
                                  Alignment.topLeft, Alignment.topRight, Alignment.bottomLeft, Alignment.bottomRight,
                                ])
                                  Align(
                                    alignment: kose,
                                    child: Container(
                                      width: 36,
                                      height: 36,
                                      decoration: BoxDecoration(
                                        border: Border(
                                          top: kose.y < 0 ? BorderSide(color: tarandi ? AppColors.success : Colors.white, width: 3) : BorderSide.none,
                                          bottom: kose.y > 0 ? BorderSide(color: tarandi ? AppColors.success : Colors.white, width: 3) : BorderSide.none,
                                          left: kose.x < 0 ? BorderSide(color: tarandi ? AppColors.success : Colors.white, width: 3) : BorderSide.none,
                                          right: kose.x > 0 ? BorderSide(color: tarandi ? AppColors.success : Colors.white, width: 3) : BorderSide.none,
                                        ),
                                      ),
                                    ),
                                  ),
                                if (tarandi)
                                  const Center(child: _SahteQr())
                                else
                                  Container(width: 200, height: 200, margin: const EdgeInsets.all(20), color: Colors.white.withValues(alpha: 0.04)),
                                if (!tarandi)
                                  Positioned(
                                    top: taramaCizgisi.clamp(20, 220).toDouble(),
                                    left: 20,
                                    right: 20,
                                    child: Container(height: 2, color: AppColors.rose.withValues(alpha: .7)),
                                  ),
                                if (tarandi)
                                  const Align(alignment: Alignment(0, 0.75), child: Icon(Icons.check_circle_rounded, color: AppColors.success, size: 40)),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 40),
                        child: Text(l.scanHint, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white70)),
                      ),
                    ],
                  ),
                ),
              ),
              // kod girme ekranına geçiş
              if (gecis > 0)
                Positioned.fill(
                  child: Transform.translate(
                    offset: Offset(0, (1 - gecis) * 700),
                    child: Container(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      padding: const EdgeInsets.fromLTRB(24, 60, 24, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(children: [const Icon(Icons.arrow_back_rounded), const SizedBox(width: 12), Text(l.enterPartnerCodeTitle, style: context.text.titleMedium)]),
                          const SizedBox(height: 24),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              for (var i = 0; i < 5; i++)
                                Container(
                                  width: 46,
                                  height: 56,
                                  margin: const EdgeInsets.symmetric(horizontal: 4),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(12), border: Border.all(color: i < 5 ? AppColors.rose : Colors.grey)),
                                  child: Text('4X72Q'[i], style: context.text.headlineSmall),
                                ),
                            ],
                          ),
                          const SizedBox(height: 28),
                          VisalCard(
                            child: Column(
                              children: [
                                const Icon(Icons.mark_email_read_outlined, color: AppColors.rose, size: 32),
                                const SizedBox(height: 10),
                                Text(l.requestSent, style: context.text.titleMedium),
                                const SizedBox(height: 6),
                                Text(l.requestSentBody('Selin'), textAlign: TextAlign.center, style: context.text.bodySmall),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// Uygulama kilidi ayarları: PIN belirlenir
// ---------------------------------------------------------------------------

class HareketliUygulamaKilidi extends StatelessWidget {
  const HareketliUygulamaKilidi({super.key});

  @override
  Widget build(BuildContext context) {
    return HareketliEkran(
      olustur: (context, t) {
        final l = AppLocalizations.of(context);
        final pinEkrani = ((t - 2.4) / 0.5).clamp(0.0, 1.0) - ((t - 9.0) / 0.5).clamp(0.0, 1.0);
        final onay = t > 6.0;
        final hane = onay ? ((t - 6.2) / 0.5).floor().clamp(0, 4) : ((t - 3.4) / 0.5).floor().clamp(0, 4);
        final bitti = t > 9.4;
        return Scaffold(
          appBar: AppBar(title: Text(l.appLockTitle)),
          body: Stack(
            children: [
              ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
                children: [
                  VisalCard(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Column(
                      children: [
                        Stack(
                          children: [
                            SwitchListTile(value: bitti, onChanged: (_) {}, title: Text(l.pinLock), subtitle: Text(l.pinLockSub)),
                            Positioned(right: 12, top: 10, child: dokunus(t, 1.6, boyut: 44)),
                          ],
                        ),
                        SwitchListTile(value: true, onChanged: (_) {}, title: Text(l.openWithBio(l.fingerprintLabel))),
                        ListTile(title: Text(l.changePin), trailing: const Icon(Icons.chevron_right_rounded)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(l.autoLock, style: context.text.titleMedium),
                  const SizedBox(height: 10),
                  VisalCard(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Column(
                      children: [
                        RadioListTile<int>(value: 0, groupValue: 30, onChanged: (_) {}, title: Text(l.immediately)),
                        RadioListTile<int>(value: 30, groupValue: 30, onChanged: (_) {}, title: Text(l.after30)),
                        RadioListTile<int>(value: 300, groupValue: 30, onChanged: (_) {}, title: Text(l.after5min)),
                      ],
                    ),
                  ),
                ],
              ),
              if (pinEkrani > 0)
                Positioned.fill(
                  child: Opacity(
                    opacity: pinEkrani.clamp(0.0, 1.0),
                    child: Container(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      child: Column(
                        children: [
                          const SizedBox(height: 80),
                          Text(onay ? l.reenterPin : l.setNewPin, style: context.text.headlineSmall),
                          const SizedBox(height: 8),
                          Text(onay ? l.pinsDontMatch.replaceAll('PIN\'ler eşleşmedi, baştan dene', '') : l.choose4Pin, style: context.text.bodyMedium?.copyWith(color: context.palette.textSecondary)),
                          const SizedBox(height: 28),
                          PinDots(length: hane, error: false, dark: false),
                          const Spacer(),
                          PinPad(dark: false, onDigit: (_) {}, onDelete: () {}),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}