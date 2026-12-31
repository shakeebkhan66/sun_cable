import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radii.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/app_button.dart';
import 'auth_widgets.dart';
import 'business_profile_screen.dart';
import 'forgot_password_screen.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _identity = TextEditingController();
  final _password = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _identity.dispose();
    _password.dispose();
    super.dispose();
  }

  void _signIn() {
    if (!_formKey.currentState!.validate()) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Sign in will be connected to authentication next.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => AuthPage(
    title: 'Sign in to Sun Group',
    children: [
      const Align(
        alignment: Alignment.centerLeft,
        child: _SunCableSignInMark(),
      ),
      const SizedBox(height: AppSpacing.lg),
      Text(
        'Sign in to Sun Group',
        style: AppTypography.textTheme.headlineLarge,
      ),
      const SizedBox(height: AppSpacing.xs),
      Text(
        'Sync your ledger across devices and keep a cloud backup.',
        style: AppTypography.textTheme.bodyMedium?.copyWith(
          color: AppColors.textSecondary,
        ),
      ),
      const SizedBox(height: AppSpacing.lg),
      const AuthNotice(
        title: 'Coming in Phase 2',
        message:
            'Cloud accounts and sync are designed now so the app can grow without a redesign.',
      ),
      const SizedBox(height: AppSpacing.lg),
      Form(
        key: _formKey,
        child: Column(
          children: [
            AuthField(
              label: 'Phone or email',
              controller: _identity,
              icon: CupertinoIcons.phone,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              validator: validatePhoneOrEmail,
            ),
            const SizedBox(height: AppSpacing.lg),
            AuthField(
              label: 'Password',
              controller: _password,
              icon: CupertinoIcons.lock,
              obscureText: _obscurePassword,
              onToggleVisibility: () =>
                  setState(() => _obscurePassword = !_obscurePassword),
              textInputAction: TextInputAction.done,
              validator: validatePassword,
            ),
          ],
        ),
      ),
      Align(
        alignment: Alignment.centerRight,
        child: TextButton(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const ForgotPasswordScreen(),
            ),
          ),
          child: const Text('Forgot password?'),
        ),
      ),
      const SizedBox(height: AppSpacing.xs),
      AppButton(label: 'Sign in', onPressed: _signIn),
      const SizedBox(height: AppSpacing.md),
      Center(
        child: Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              'New to Sun Group? ',
              style: AppTypography.textTheme.bodySmall,
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pushReplacement(
                MaterialPageRoute<void>(
                  builder: (_) => const BusinessProfileScreen(),
                ),
              ),
              child: const Text('Create account'),
            ),
          ],
        ),
      ),
    ],
  );
}

class _SunCableSignInMark extends StatelessWidget {
  const _SunCableSignInMark();

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: 48,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(AppRadii.md),
      ),
      child: const Center(
        child: Icon(
          CupertinoIcons.sun_max_fill,
          size: 24,
          color: AppColors.secondary,
        ),
      ),
    ),
  );
}
