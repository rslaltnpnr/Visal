import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/services/supabase_providers.dart';
import '../../../core/session/session_providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/common.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../auth/presentation/widgets/auth_widgets.dart';
import '../../profile/data/profile_repository.dart';

class AccountScreen extends ConsumerStatefulWidget {
  const AccountScreen({super.key});

  @override
  ConsumerState<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends ConsumerState<AccountScreen> {
  bool _exporting = false;
  bool _deleting = false;

  Future<void> _export() async {
    setState(() => _exporting = true);
    try {
      final file = await ref.read(profileRepositoryProvider).exportData();
      await SharePlus.instance.share(ShareParams(
        files: [XFile(file.path, mimeType: 'application/json')],
        subject: 'VISAL verilerim',
      ));
    } catch (e) {
      if (mounted) context.showError(e);
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  Future<void> _delete() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => const _DeleteDialog(),
    );
    if (confirmed != true) return;
    setState(() => _deleting = true);
    try {
      await ref.read(profileRepositoryProvider).deleteAccount();
    } catch (e) {
      if (mounted) context.showError(e);
    } finally {
      if (mounted) setState(() => _deleting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final me = ref.watch(currentUserProvider).value;
    final isPasswordUser = ref.watch(supabaseProvider).auth.currentUser?.identities?.any((i) => i.provider == 'email') ?? false;
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context).accountLabel)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
        children: [
          VisalCard(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Column(
              children: [
                ListTile(
                  leading: const SoftIcon(Icons.alternate_email_rounded, size: 36),
                  title: Text(AppLocalizations.of(context).email),
                  subtitle: Text(me?.email ?? ''),
                ),
                if (isPasswordUser)
                  ListTile(
                    leading: const SoftIcon(Icons.key_rounded, size: 36),
                    title: Text(AppLocalizations.of(context).changePassword),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => showModalBottomSheet<void>(
                      context: context,
                      isScrollControlled: true,
                      builder: (_) => const _ChangePasswordSheet(),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          VisalCard(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Column(
              children: [
                ListTile(
                  leading: const SoftIcon(Icons.download_rounded, size: 36),
                  title: Text(AppLocalizations.of(context).downloadData),
                  subtitle: Text(AppLocalizations.of(context).downloadDataSub),
                  trailing: _exporting
                      ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                      : const Icon(Icons.chevron_right_rounded),
                  onTap: _exporting ? null : _export,
                ),
                ListTile(
                  leading: const SoftIcon(Icons.delete_forever_outlined, size: 36, color: AppColors.error),
                  title: Text(AppLocalizations.of(context).deleteAccount, style: const TextStyle(color: AppColors.error)),
                  subtitle: Text(AppLocalizations.of(context).deleteAccountSub),
                  trailing: _deleting
                      ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
                      : null,
                  onTap: _deleting ? null : _delete,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DeleteDialog extends StatefulWidget {
  const _DeleteDialog();

  @override
  State<_DeleteDialog> createState() => _DeleteDialogState();
}

class _DeleteDialogState extends State<_DeleteDialog> {
  final _c = TextEditingController();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ok = _c.text.trim().toUpperCase() == 'SİL' ||
        _c.text.trim().toUpperCase() == 'SIL' ||
        _c.text.trim().toUpperCase() == 'DELETE';
    return AlertDialog(
      title: Text(AppLocalizations.of(context).deleteConfirmTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppLocalizations.of(context).deleteConfirmBody,
            style: context.text.bodyMedium,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _c,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(hintText: AppLocalizations.of(context).deleteConfirmHint),
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context, false), child: Text(AppLocalizations.of(context).cancel)),
        TextButton(
          onPressed: ok ? () => Navigator.pop(context, true) : null,
          child: Text(AppLocalizations.of(context).deleteAccount, style: const TextStyle(color: AppColors.error)),
        ),
      ],
    );
  }
}

class _ChangePasswordSheet extends ConsumerStatefulWidget {
  const _ChangePasswordSheet();

  @override
  ConsumerState<_ChangePasswordSheet> createState() => _ChangePasswordSheetState();
}

class _ChangePasswordSheetState extends ConsumerState<_ChangePasswordSheet> {
  final _form = GlobalKey<FormState>();
  final _current = TextEditingController();
  final _next = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _current.dispose();
    _next.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      await ref.read(profileRepositoryProvider).changePassword(_current.text, _next.text);
      if (mounted) {
        Navigator.pop(context);
        context.showSnack(AppLocalizations.of(context).passwordUpdated);
      }
    } catch (e) {
      if (mounted) context.showError(e);
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => SheetScaffold(
        title: AppLocalizations.of(context).changePassword,
        child: Form(
          key: _form,
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            children: [
              PasswordField(controller: _current, label: AppLocalizations.of(context).currentPassword, textInputAction: TextInputAction.next),
              const SizedBox(height: 12),
              PasswordField(controller: _next, label: AppLocalizations.of(context).newPassword, validator: Validators.password),
              const SizedBox(height: 20),
              PrimaryButton(label: AppLocalizations.of(context).updateButton, onPressed: _save, loading: _saving),
            ],
          ),
        ),
      );
}
