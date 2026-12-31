import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/app_button.dart';
import 'auth_widgets.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  void _sendReset() {
    if (!_formKey.currentState!.validate()) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Password recovery will be enabled with authentication.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => AuthPage(
    title: 'Reset password',
    onBack: () => Navigator.of(context).pop(),
    footer: AuthBottomAction(
      child: AppButton(label: 'Send reset instructions', onPressed: _sendReset),
    ),
    children: [
      Text('Reset your password', style: AppTypography.textTheme.headlineLarge),
      const SizedBox(height: AppSpacing.xs),
      Text(
        'Enter the email address for your account. We’ll send recovery instructions when cloud sign-in is available.',
        style: AppTypography.textTheme.bodyMedium?.copyWith(
          color: AppColors.textSecondary,
        ),
      ),
      const SizedBox(height: AppSpacing.xl),
      Form(
        key: _formKey,
        child: AuthField(
          label: 'Email',
          controller: _email,
          icon: CupertinoIcons.envelope,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.done,
          validator: validateEmail,
        ),
      ),
      const SizedBox(height: AppSpacing.lg),
      const AuthNotice(
        title: 'Recovery is not connected yet',
        message:
            'Your email is only held in this screen’s memory and is cleared when you leave.',
      ),
    ],
  );
}
