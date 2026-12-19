import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/session/session_providers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/common.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../profile/data/profile_repository.dart';
import '../domain/user_settings.dart';

class PrivacySettingsScreen extends ConsumerWidget {
  const PrivacySettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final privacy = ref.watch(currentUserProvider).value?.settings.privacy ?? const PrivacySettings();
    Future<void> update(PrivacySettings p) async {
      try {
        await ref.read(profileRepositoryProvider).updatePrivacy(p);
      } catch (e) {
        if (context.mounted) context.showError(e);
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context).privacyLabel)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
        children: [
          VisalCard(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Column(
              children: [
                SwitchListTile(
                  value: privacy.showOnline,
                  onChanged: (v) => update(privacy.copyWith(showOnline: v)),
                  title: Text(AppLocalizations.of(context).onlineStatus),
                  subtitle: Text(AppLocalizations.of(context).onlineStatusSub),
                ),
                SwitchListTile(
                  value: privacy.showLastSeen,
                  onChanged: (v) => update(privacy.copyWith(showLastSeen: v)),
                  title: Text(AppLocalizations.of(context).lastSeen),
                ),
                SwitchListTile(
                  value: privacy.readReceipts,
                  onChanged: (v) => update(privacy.copyWith(readReceipts: v)),
                  title: Text(AppLocalizations.of(context).readReceipts),
                  subtitle: Text(AppLocalizations.of(context).readReceiptsSub),
                ),
                SwitchListTile(
                  value: privacy.moodVisible,
                  onChanged: (v) => update(privacy.copyWith(moodVisible: v)),
                  title: Text(AppLocalizations.of(context).moodVisibility),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Text(AppLocalizations.of(context).notifContent, style: context.text.titleMedium),
          const SizedBox(height: 10),
          VisalCard(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: RadioGroup<bool>(
              groupValue: privacy.notificationPreview,
              onChanged: (v) => update(privacy.copyWith(notificationPreview: v ?? true)),
              child: Column(
                children: [
                  RadioListTile<bool>(
                    value: true,
                    title: Text(AppLocalizations.of(context).notifNormal),
                    subtitle: Text(AppLocalizations.of(context).notifNormalOrnek),
                  ),
                  RadioListTile<bool>(
                    value: false,
                    title: Text(AppLocalizations.of(context).notifHidden),
                    subtitle: Text(AppLocalizations.of(context).notifHiddenOrnek),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            AppLocalizations.of(context).privacyExplain,
            style: context.text.bodySmall,
          ),
        ],
      ),
    );
  }
}
