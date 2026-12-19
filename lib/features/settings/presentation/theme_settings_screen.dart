import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/services/preferences_service.dart';
import '../../../core/widgets/common.dart';
import '../../../l10n/gen/app_localizations.dart';

class ThemeSettingsScreen extends ConsumerWidget {
  const ThemeSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeModeProvider);
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context).themeLabel)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
        children: [
          VisalCard(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: RadioGroup<ThemeMode>(
              groupValue: mode,
              onChanged: (m) => ref.read(themeModeProvider.notifier).set(m ?? ThemeMode.system),
              child: Column(
                children: [
                  RadioListTile(value: ThemeMode.system, title: Text(AppLocalizations.of(context).themeSystem), subtitle: Text(AppLocalizations.of(context).systemThemeSub)),
                  RadioListTile(value: ThemeMode.light, title: Text(AppLocalizations.of(context).themeLight), subtitle: Text(AppLocalizations.of(context).lightThemeSub)),
                  RadioListTile(value: ThemeMode.dark, title: const Text('VISAL Dark'), subtitle: Text(AppLocalizations.of(context).darkThemeSub)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
