import 'dart:io' show Platform;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/security/e2ee_keys.dart';

import '../../../core/router/routes.dart';
import '../../../core/services/notification_service.dart';
import '../../../core/services/preferences_service.dart';
import '../../../core/services/presence_service.dart';
import '../../../core/services/update_service.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/common.dart';
import '../../auth/data/auth_repository.dart';
import 'lock_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Ayarlar')),
        body: ListView(padding: const EdgeInsets.fromLTRB(20, 8, 20, 40), children: const [SettingsList()]),
      );
}

/// Profil sekmesinde de kullanılan ayar listesi.
class SettingsList extends ConsumerWidget {
  const SettingsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final lock = ref.watch(appLockControllerProvider).value;
    Widget tile(IconData icon, String title, String route, {String? value}) => ListTile(
          leading: SoftIcon(icon, size: 36),
          title: Text(title, style: context.text.bodyLarge),
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (value != null) Text(value, style: context.text.labelMedium),
              const Icon(Icons.chevron_right_rounded, size: 20),
            ],
          ),
          onTap: () => context.push(route),
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 10),
          child: Text('Ayarlar', style: context.text.titleLarge),
        ),
        VisalCard(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            children: [
              tile(Icons.notifications_none_rounded, 'Bildirimler', Routes.settingsNotifications),
              tile(Icons.shield_outlined, 'Gizlilik', Routes.settingsPrivacy),
              tile(
                Icons.dark_mode_outlined,
                'Tema',
                Routes.settingsTheme,
                value: switch (themeMode) {
                  ThemeMode.system => 'Sistem',
                  ThemeMode.light => 'Açık',
                  ThemeMode.dark => 'Koyu',
                },
              ),
              tile(Icons.fingerprint_rounded, 'Uygulama kilidi', Routes.settingsLock,
                  value: (lock?.enabled ?? false) ? 'Açık' : 'Kapalı'),
            ],
          ),
        ),
        const SizedBox(height: 14),
        VisalCard(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            children: [
              tile(Icons.people_outline_rounded, 'Partner yönetimi', Routes.settingsPartner),
              tile(Icons.person_outline_rounded, 'Hesap', Routes.settingsAccount),
              ListTile(
                leading: const SoftIcon(Icons.chat_bubble_outline_rounded, size: 36),
                title: Text('Geri bildirim', style: context.text.bodyLarge),
                subtitle: Text('Beta hakkında ne düşünüyorsun?', style: context.text.labelMedium),
                trailing: const Icon(Icons.open_in_new_rounded, size: 18),
                onTap: () async {
                  final uri = Uri(
                    scheme: 'mailto',
                    path: 'admin@rslaltnpnr.com.tr',
                    queryParameters: {
                      'subject': 'Visal beta geri bildirimi',
                      'body': 'Ne oldu:\n\n\nBeklediğim:\n\n\nCihaz: ${Platform.operatingSystem} ${Platform.operatingSystemVersion}',
                    },
                  );
                  final ok = await launchUrl(uri);
                  if (!ok && context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('E-posta uygulaması açılamadı. Bize admin@rslaltnpnr.com.tr adresinden yazabilirsin.')),
                    );
                  }
                },
              ),
              ListTile(
                leading: const SoftIcon(Icons.system_update_alt_rounded, size: 36),
                title: Text('Güncellemeler', style: context.text.bodyLarge),
                trailing: const Icon(Icons.chevron_right_rounded, size: 20),
                onTap: () => guncellemeKontrol(context, ref),
              ),
              ListTile(
                leading: const SoftIcon(Icons.lock_outline_rounded, size: 36),
                title: Text('Şifreleme anahtarları', style: context.text.bodyLarge),
                subtitle: Text('Uçtan uca şifreleme için anahtar paylaşımı', style: context.text.labelMedium),
                trailing: const Icon(Icons.chevron_right_rounded, size: 20),
                onTap: () => sifrelemeAnahtarlari(context, ref),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        VisalCard(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: ListTile(
            leading: const SoftIcon(Icons.logout_rounded, size: 36, color: AppColors.error),
            title: Text('Çıkış yap', style: context.text.bodyLarge?.copyWith(color: AppColors.error)),
            onTap: () async {
              final ok = await context.confirm(title: 'Çıkış yapılsın mı?', confirmLabel: 'Çıkış yap');
              if (!ok) return;
              await ref.read(presenceServiceProvider).signOut();
              await ref.read(notificationServiceProvider).unregister();
              await ref.read(authRepositoryProvider).signOut();
            },
          ),
        ),
        const SizedBox(height: 24),
        Center(
          child: Text(
            'VISAL · İkinize ait bir dünya.',
            style: context.text.labelSmall,
          ),
        ),
      ],
    );
  }
}

/// GitHub Releases'te yeni sürüm var mı diye bakar; varsa indirme sayfasını açar.
Future<void> guncellemeKontrol(BuildContext context, WidgetRef ref) async {
  final bilgi = await ref.read(updateServiceProvider).kontrol();
  if (!context.mounted) return;
  if (bilgi == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Yeni sürüm yok - en güncel Visal'dasın.")),
    );
    return;
  }
  final indir = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text('Yeni sürüm: ${bilgi.etiket}'),
      content: SingleChildScrollView(
        child: Text(bilgi.notlar.isEmpty ? 'Yeni sürüm hazır.' : bilgi.notlar),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Sonra')),
        FilledButton(
          onPressed: () => Navigator.pop(c, true),
          child: Text('İndir (${bilgi.boyutMb} MB)'),
        ),
      ],
    ),
  );
  if (indir != true) return;
  final ok = await launchUrl(Uri.parse(bilgi.apkUrl), mode: LaunchMode.externalApplication);
  if (!ok && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('İndirme sayfası açılamadı.')),
    );
  }
}

/// Uçtan uca şifreleme anahtarlarının paylaşım ekranı.
Future<void> sifrelemeAnahtarlari(BuildContext context, WidgetRef ref) async {
  final benim = await ref.read(e2eeServiceProvider).acikAnahtarim();
  final partner = ref.read(partnerAcikAnahtarProvider).value ?? '';
  if (!context.mounted) return;
  final giris = TextEditingController(text: partner);
  final kurtarma = TextEditingController();
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (ctx) => Padding(
      padding: EdgeInsets.fromLTRB(24, 0, 24, 24 + MediaQuery.of(ctx).viewInsets.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Şifreleme anahtarları', style: Theme.of(ctx).textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(
            'Anahtarlar cihazında kalır, sunucuya gönderilmez. '
            'Önce sen bu anahtarı partnerine gönder (ör. WhatsApp), '
            'o kendi telefonunda "partnerin anahtarı" alanına yapıştırıp kaydetsin. '
            'Sonra o da kendi anahtarını sana göndersin - sen de buraya yapıştır.',
            style: Theme.of(ctx).textTheme.bodySmall,
          ),
          const SizedBox(height: 14),
          Text('Senin açık anahtarın', style: Theme.of(ctx).textTheme.labelMedium),
          Row(
            children: [
              Expanded(
                child: SelectableText(
                  benim,
                  style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
                  maxLines: 3,
                ),
              ),
              IconButton(
                tooltip: 'Kopyala',
                onPressed: () => Clipboard.setData(ClipboardData(text: benim)),
                icon: const Icon(Icons.copy_rounded),
              ),
            ],
          ),
          const SizedBox(height: 10),
          TextField(
            controller: giris,
            decoration: const InputDecoration(labelText: 'Partnerin anahtarı'),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              FilledButton(
                onPressed: () async {
                  await partnerAnahtarKaydet(giris.text);
                  ref.invalidate(partnerAcikAnahtarProvider);
                  ref.invalidate(ciftAnahtariProvider);
                  if (ctx.mounted) Navigator.pop(ctx);
                },
                child: const Text('Kaydet'),
              ),
              const SizedBox(width: 10),
              TextButton(
                onPressed: () async {
                  await partnerAnahtarSil();
                  ref.invalidate(partnerAcikAnahtarProvider);
                  ref.invalidate(ciftAnahtariProvider);
                  if (ctx.mounted) Navigator.pop(ctx);
                },
                child: const Text('Anahtarı sil'),
              ),
            ],
          ),
          const Divider(height: 28),
          Text('Kurtarma kodu', style: Theme.of(ctx).textTheme.labelMedium),
          const SizedBox(height: 4),
          Text(
            'Cihaz değiştirirsen anahtarını bu kodla geri yükleyebilirsin. Kod, anahtarının kendisidir - kimseyle paylaşma, güvenli bir yerde sakla.',
            style: Theme.of(ctx).textTheme.bodySmall,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              OutlinedButton(
                onPressed: () async {
                  final kod = await ref.read(e2eeServiceProvider).kurtarmaKodu();
                  if (!ctx.mounted) return;
                  await showDialog<void>(
                    context: ctx,
                    builder: (d) => AlertDialog(
                      title: const Text('Kurtarma kodu'),
                      content: SingleChildScrollView(
                        child: SelectableText(kod, style: const TextStyle(fontFamily: 'monospace', fontSize: 12)),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Clipboard.setData(ClipboardData(text: kod)),
                          child: const Text('Kopyala'),
                        ),
                        TextButton(onPressed: () => Navigator.pop(d), child: const Text('Kapat')),
                      ],
                    ),
                  );
                },
                child: const Text('Göster'),
              ),
            ],
          ),
          const SizedBox(height: 6),
          TextField(
            controller: kurtarma,
            decoration: const InputDecoration(labelText: 'Kurtarma kodunu yapıştır'),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              FilledButton(
                onPressed: () async {
                  final ok = await ref.read(e2eeServiceProvider).kurtarmadanKur(kurtarma.text);
                  ref.invalidate(partnerAcikAnahtarProvider);
                  ref.invalidate(ciftAnahtariProvider);
                  if (ctx.mounted) {
                    ScaffoldMessenger.of(ctx).showSnackBar(
                      SnackBar(content: Text(ok ? 'Anahtar geri yüklendi.' : 'Kod geçersiz.')),
                    );
                  }
                },
                child: const Text('Geri yükle'),
              ),
            ],
          ),
        ],
      ),
    ),
  );
  giris.dispose();
  kurtarma.dispose();
}
