import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../services/update_service.dart';
import '../../l10n/gen/app_localizations.dart';

/// Yeni sürüm varsa gösterilen açılır pencere.
/// "İndir" APK indirme sayfasını açar; "Sonra" kapatır.
Future<void> guncellemeDiyalogu(BuildContext context, SurumBilgi bilgi) async {
  final indir = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text(AppLocalizations.of(context).updateReadyTitle(bilgi.build)),
      content: SingleChildScrollView(
        child: Text(
          bilgi.notlar.isEmpty ? 'Visal güncellendi. Yeni sürümü indirip kurabilirsin.' : bilgi.notlar,
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(c, false), child: Text(AppLocalizations.of(c).later)),
        FilledButton(
          onPressed: () => Navigator.pop(c, true),
          child: Text(AppLocalizations.of(c).downloadMb(bilgi.boyutMb)),
        ),
      ],
    ),
  );
  if (indir != true) return;
  final ok = await launchUrl(Uri.parse(bilgi.apkUrl), mode: LaunchMode.externalApplication);
  if (!ok && context.mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppLocalizations.of(context).downloadFailed)),
    );
  }
}
