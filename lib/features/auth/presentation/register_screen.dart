import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/routes.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/buttons.dart';
import '../../../core/widgets/common.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../data/auth_repository.dart';
import 'widgets/auth_widgets.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _beta = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _loading = false;

  @override
  void dispose() {
    for (final c in [_name, _email, _beta, _password, _confirm]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() => _loading = true);
    try {
      final result = await ref.read(authRepositoryProvider).register(
            name: _name.text,
            email: _email.text,
            password: _password.text,
            betaCode: _beta.text,
          );
      if (result == RegisterResult.confirmEmail && mounted) {
        await showDialog<void>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('E-postanı doğrula'),
            content: Text(
              '${_email.text.trim()} adresine bir doğrulama bağlantısı gönderdik. '
              'Bağlantıya dokunduktan sonra giriş yapabilirsin.',
            ),
            actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Tamam'))],
          ),
        );
        if (mounted) context.go(Routes.login);
      }
    } catch (e) {
      if (mounted) context.showError(e);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  /// Beta davet kodu hakkında kısa bilgi.
  void _betaBilgi(BuildContext context) {
    final l = AppLocalizations.of(context);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.betaCodeLabel, style: Theme.of(ctx).textTheme.titleLarge),
              const SizedBox(height: 12),
              Text(
                l.betaInfoBody,
                style: Theme.of(ctx).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return AuthScaffold(
      title: l.createAccount,
      subtitle: l.registerSubtitle,
      showBack: context.canPop(),
      children: [
        AutofillGroup(
          child: Form(
            key: _form,
            child: Column(
              children: [
                TextFormField(
                  controller: _name,
                  textCapitalization: TextCapitalization.words,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.givenName],
                  validator: Validators.name,
                  decoration: InputDecoration(labelText: l.nameLabel),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.email],
                  validator: Validators.email,
                  decoration: InputDecoration(labelText: l.email),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _beta,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.next,
                  validator: (v) => (v == null || v.trim().isEmpty) ? l.betaCodeHint : null,
                  decoration: InputDecoration(
                    labelText: l.betaCodeLabel,
                    hintText: 'BETA-XXXX-XXXX',
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.help_outline_rounded),
                      tooltip: l.betaInfoWhat,
                      onPressed: () => _betaBilgi(context),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                PasswordField(
                  controller: _password,
                  label: l.password,
                  validator: Validators.password,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.newPassword],
                ),
                const SizedBox(height: 14),
                PasswordField(
                  controller: _confirm,
                  label: l.passwordRepeat,
                  autofillHints: const [AutofillHints.newPassword],
                  validator: (v) => v != _password.text ? l.passwordsDontMatch : null,
                  onSubmitted: (_) => _submit(),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          l.registerTerms,
          style: context.text.bodySmall,
        ),
        const SizedBox(height: 24),
        PrimaryButton(label: l.createAccount, onPressed: _submit, loading: _loading),
        if (AuthRepository.anySocialSignIn) ...[
          const OrDivider(),
          const SocialAuthButtons(),
        ],
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(l.alreadyHaveAccount, style: context.text.bodyMedium),
            TextButton(
              onPressed: () => context.pushReplacement(Routes.login),
              child: Text(l.signIn),
            ),
          ],
        ),
      ],
    );
  }
}
