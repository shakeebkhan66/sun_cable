import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/app_button.dart';
import 'auth_widgets.dart';
import 'sign_in_screen.dart';

class AccountRegistrationScreen extends StatefulWidget {
  const AccountRegistrationScreen({
    super.key,
    required this.businessName,
    required this.phone,
    required this.address,
  });

  final String businessName;
  final String phone;
  final String address;

  @override
  State<AccountRegistrationScreen> createState() =>
      _AccountRegistrationScreenState();
}

class _AccountRegistrationScreenState extends State<AccountRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirmPassword = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmation = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _confirmPassword.dispose();
    super.dispose();
  }

  void _createAccount() {
    if (!_formKey.currentState!.validate()) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Account creation will be connected to secure storage next.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => AuthPage(
    title: 'Create account',
    onBack: () => Navigator.of(context).pop(),
    footer: AuthBottomAction(
      child: AppButton(label: 'Create account', onPressed: _createAccount),
    ),
    children: [
      Text(
        'Secure your business account',
        style: AppTypography.textTheme.headlineLarge,
      ),
      const SizedBox(height: AppSpacing.xs),
      Text(
        'Use an email and password to protect your local account.',
        style: AppTypography.textTheme.bodyMedium?.copyWith(
          color: AppColors.textSecondary,
        ),
      ),
      const SizedBox(height: AppSpacing.lg),
      AuthNotice(
        title: 'Business details saved for this setup',
        message: '${widget.businessName} · ${widget.phone}\n${widget.address}',
      ),
      const SizedBox(height: AppSpacing.xl),
      Form(
        key: _formKey,
        child: Column(
          children: [
            AuthField(
              label: 'Email',
              controller: _email,
              icon: CupertinoIcons.envelope,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              validator: validateEmail,
            ),
            const SizedBox(height: AppSpacing.lg),
            AuthField(
              label: 'Password',
              controller: _password,
              icon: CupertinoIcons.lock,
              obscureText: _obscurePassword,
              onToggleVisibility: () =>
                  setState(() => _obscurePassword = !_obscurePassword),
              textInputAction: TextInputAction.next,
              validator: validatePassword,
            ),
            const SizedBox(height: AppSpacing.lg),
            AuthField(
              label: 'Confirm password',
              controller: _confirmPassword,
              icon: CupertinoIcons.lock,
              obscureText: _obscureConfirmation,
              onToggleVisibility: () =>
                  setState(() => _obscureConfirmation = !_obscureConfirmation),
              textInputAction: TextInputAction.done,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Confirm your password';
                }
                if (value != _password.text) return 'Passwords do not match';
                return null;
              },
            ),
          ],
        ),
      ),
      const SizedBox(height: AppSpacing.md),
      Center(
        child: TextButton(
          onPressed: () => Navigator.of(context).pushReplacement(
            MaterialPageRoute<void>(builder: (_) => const SignInScreen()),
          ),
          child: const Text('Already have an account? Sign in'),
        ),
      ),
    ],
  );
}
