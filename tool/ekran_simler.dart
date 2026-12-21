// Uygulamanın gerçek widget'larıyla yeniden oluşturulmuş ekran simülasyonları.
// Gerçek ekranlar Supabase'e bağlı olduğu için bunlar tanıtım amaçlı kurgulardır.
import 'package:flutter/material.dart';
import 'package:visal/core/theme/app_colors.dart';
import 'package:visal/core/theme/app_theme.dart';
import 'package:visal/core/widgets/buttons.dart';
import 'package:visal/core/widgets/common.dart';
import 'package:visal/l10n/gen/app_localizations.dart';

/// Anı Kapsülü ekranı.
class KapsulSim extends StatelessWidget {
  const KapsulSim({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.memoryCapsule)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.lock_clock_outlined),
        label: Text(l.createCapsule),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 110),
        children: [
          SectionHeader(title: l.forYouHeader),
          _kapsul(context, 'Yıldönümümüz için', 'Selin bıraktı', '8 Şubat 2027', kilitli: true),
          const SizedBox(height: 18),
          SectionHeader(title: l.forPartnerHeader('Selin')),
          _kapsul(context, 'Doğum günün için', l.youLeft, '15 Şubat 2027', kilitli: false),
        ],
      ),
    );
  }

  Widget _kapsul(BuildContext context, String baslik, String alt, String tarih, {required bool kilitli}) {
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
}

/// Planlar / takvim ekranı.
class PlanlarSim extends StatelessWidget {
  const PlanlarSim({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final gunler = l.weekdaysShort.split('|');
    return Scaffold(
      appBar: AppBar(title: Text(l.plansTitle)),
      body: ListView(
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
                Row(children: [for (final g in gunler) Expanded(child: Center(child: Text(g, style: context.text.labelSmall)))]),
                const SizedBox(height: 6),
                GridView.count(
                  crossAxisCount: 7,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 2,
                  children: [
                    for (var i = 1; i <= 31; i++)
                      Container(
                        alignment: Alignment.center,
                        decoration: i == 19 ? const BoxDecoration(shape: BoxShape.circle, color: AppColors.rose) : null,
                        child: Text('$i', style: context.text.bodySmall?.copyWith(
                          color: i == 19 ? AppColors.midnight : null,
                          fontWeight: i == 19 ? FontWeight.w700 : null,
                        )),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          SectionHeader(title: l.today),
          VisalCard(
            child: Row(
              children: [
                const SoftIcon(Icons.event_outlined, size: 40),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Mum ışığında akşam yemeği', style: context.text.titleSmall),
                      Text('20:30 · Rezervasyon var', style: context.text.bodySmall),
                    ],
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
    );
  }
}

/// Profil ekranı.
class ProfilSim extends StatelessWidget {
  const ProfilSim({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.profileTitle)),
      body: ListView(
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
                  child: Stack(
                    children: const [
                      AppAvatar(name: 'Kaan', size: 44),
                      Positioned(left: 30, child: AppAvatar(name: 'Selin', size: 44)),
                    ],
                  ),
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
                ListTile(leading: const SoftIcon(Icons.favorite_border_rounded, size: 36), title: Text(l.relationshipStartLabel), trailing: const Text('12.03.2025')),
                ListTile(leading: const SoftIcon(Icons.celebration_outlined, size: 36), title: Text(l.anniversaryLabel), trailing: const Text('8 Şubat')),
                ListTile(leading: const SoftIcon(Icons.cake_outlined, size: 36), title: Text(l.yourBirthday), trailing: const Text('3 Haziran')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Ayarlar ekranı.
class AyarlarSim extends StatelessWidget {
  const AyarlarSim({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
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
    return Scaffold(
      appBar: AppBar(title: Text(l.settingsTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
        children: [
          VisalCard(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Column(
              children: [
                satir(Icons.notifications_none_rounded, l.notificationsLabel),
                satir(Icons.shield_outlined, l.privacyLabel),
                satir(Icons.dark_mode_outlined, l.themeLabel, deger: l.themeDark),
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
          const SizedBox(height: 14),
          VisalCard(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: ListTile(
              leading: const SoftIcon(Icons.logout_rounded, size: 36, color: AppColors.error),
              title: Text(l.signOut, style: context.text.bodyLarge?.copyWith(color: AppColors.error)),
            ),
          ),
        ],
      ),
    );
  }
}

/// Soru detayı ekranı.
class SoruDetaySim extends StatelessWidget {
  const SoruDetaySim({super.key});

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 40),
        children: [
          Text('🌹 ${l.qcatRomantic}'.toUpperCase(), style: context.text.labelSmall?.copyWith(color: AppColors.mauve, letterSpacing: 1.2)),
          const SizedBox(height: 12),
          Text('Birlikte tekrar yaşamak istediğin gün hangisi?', style: context.text.headlineMedium),
          const SizedBox(height: 28),
          TextField(
            minLines: 4,
            maxLines: 10,
            decoration: InputDecoration(hintText: l.answerHint, alignLabelWithHint: true),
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
          PrimaryButton(label: l.shareYourAnswer, icon: Icons.arrow_forward_rounded, onPressed: () {}),
        ],
      ),
    );
  }
}
