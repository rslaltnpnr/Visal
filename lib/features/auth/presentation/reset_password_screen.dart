import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/routes.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/common.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../data/auth_repository.dart';
import 'widgets/auth_widgets.dart';

/// E-postadaki sıfırlama bağlantısıyla açılan oturumda yeni şifre belirleme.
class ResetPasswordScreen extends ConsumerStatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  ConsumerState<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  final _form = GlobalKey<FormState>();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      await ref.read(authRepositoryProvider).updatePassword(_password.text);
      if (!mounted) return;
      context.showSnack(AppLocalizations.of(context).passwordSaved);
      context.go(Routes.launch);
    } catch (e) {
      if (mounted) context.showError(e);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AuthScaffold(
      title: l.newPasswordTitle,
      subtitle: l.newPasswordSubtitle,
      children: [
        Form(
          key: _form,
          child: Column(
            children: [
              PasswordField(
                controller: _password,
                label: l.newPassword,
                validator: Validators.password,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.newPassword],
              ),
              const SizedBox(height: 14),
              PasswordField(
                controller: _confirm,
                label: l.newPasswordRepeat,
                autofillHints: const [AutofillHints.newPassword],
                validator: (v) => v != _password.text ? l.passwordsDontMatch : null,
                onSubmitted: (_) => _submit(),
              ),
              const SizedBox(height: 24),
              PrimaryButton(label: l.savePassword, onPressed: _submit, loading: _loading),
            ],
          ),
        ),
      ],
    );
  }
}
