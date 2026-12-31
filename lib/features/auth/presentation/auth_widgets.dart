import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_radii.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';

class AuthField extends StatelessWidget {
  const AuthField({
    super.key,
    required this.label,
    required this.controller,
    required this.icon,
    this.keyboardType,
    this.validator,
    this.helperText,
    this.obscureText = false,
    this.onToggleVisibility,
    this.textInputAction,
  });

  final String label;
  final TextEditingController controller;
  final IconData icon;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;
  final String? helperText;
  final bool obscureText;
  final VoidCallback? onToggleVisibility;
  final TextInputAction? textInputAction;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: AppTypography.textTheme.labelMedium),
      const SizedBox(height: AppSpacing.xs),
      TextFormField(
        controller: controller,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        keyboardType: keyboardType,
        obscureText: obscureText,
        validator: validator,
        textInputAction: textInputAction,
        autocorrect: false,
        enableSuggestions: !obscureText,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: _fieldIconColor(label)),
          helperText: helperText,
          helperMaxLines: 2,
          suffixIcon: onToggleVisibility == null
              ? null
              : IconButton(
                  tooltip: obscureText ? 'Show password' : 'Hide password',
                  onPressed: onToggleVisibility,
                  icon: Icon(
                    obscureText ? CupertinoIcons.eye_slash : CupertinoIcons.eye,
                    color: AppColors.textSecondary,
                  ),
                ),
        ),
      ),
    ],
  );

  Color _fieldIconColor(String label) {
    final normalized = label.toLowerCase();
    if (normalized.contains('password')) return AppColors.primary;
    if (normalized.contains('email')) return AppColors.information;
    if (normalized.contains('phone')) return AppColors.secondaryPressed;
    if (normalized.contains('address')) return AppColors.dangerText;
    if (normalized.contains('business')) return AppColors.primary;
    return AppColors.secondaryPressed;
  }
}

class AuthNotice extends StatelessWidget {
  const AuthNotice({super.key, required this.title, required this.message});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(AppSpacing.md),
    decoration: BoxDecoration(
      color: AppColors.informationSubtle,
      borderRadius: BorderRadius.circular(AppRadii.md),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(CupertinoIcons.info, color: AppColors.information),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: AppTypography.textTheme.labelLarge?.copyWith(
                  color: AppColors.informationText,
                ),
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                message,
                style: AppTypography.textTheme.bodySmall?.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class AuthPage extends StatelessWidget {
  const AuthPage({
    super.key,
    required this.title,
    required this.children,
    this.onBack,
    this.footer,
  });

  final String title;
  final List<Widget> children;
  final VoidCallback? onBack;
  final Widget? footer;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: onBack == null
        ? null
        : AppBar(
            leading: IconButton(
              tooltip: 'Back',
              onPressed: onBack,
              icon: const Icon(CupertinoIcons.back),
            ),
            title: Text(title),
          ),
    body: SafeArea(
      child: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.screenMargin),
              children: children,
            ),
          ),
          ?footer,
        ],
      ),
    ),
  );
}

class AuthBottomAction extends StatelessWidget {
  const AuthBottomAction({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: const EdgeInsets.fromLTRB(
      AppSpacing.screenMargin,
      AppSpacing.md,
      AppSpacing.screenMargin,
      AppSpacing.xl,
    ),
    decoration: const BoxDecoration(
      color: AppColors.surface,
      border: Border(top: BorderSide(color: AppColors.border)),
    ),
    child: child,
  );
}

String? validateRequired(String? value, String label) =>
    value == null || value.trim().isEmpty ? '$label is required' : null;

String? validateEmail(String? value) {
  final input = value?.trim() ?? '';
  if (input.isEmpty) return 'Email is required';
  if (input.length > 254 ||
      !RegExp(
        r"^[A-Za-z0-9.!#$%&'*+/=?^_`{|}~-]+@[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?(?:\.[A-Za-z0-9](?:[A-Za-z0-9-]{0,61}[A-Za-z0-9])?)+$",
      ).hasMatch(input)) {
    return 'Enter a valid email address';
  }
  return null;
}

String? validatePhone(String? value) {
  final input = value?.trim() ?? '';
  if (input.isEmpty) return 'Phone number is required';
  if (!RegExp(r'^[0-9+()\s-]+$').hasMatch(input)) {
    return 'Use digits and standard phone symbols only';
  }
  final digits = input.replaceAll(RegExp(r'\D'), '');
  final isPakistanLocal = RegExp(r'^03\d{9}$').hasMatch(digits);
  final isPakistanInternational = RegExp(r'^923\d{9}$').hasMatch(digits);
  final isInternational = RegExp(r'^[1-9]\d{7,14}$').hasMatch(digits);
  if (!isPakistanLocal && !isPakistanInternational && !isInternational) {
    return 'Enter a valid phone number';
  }
  return null;
}

String? validatePhoneOrEmail(String? value) {
  final input = value?.trim() ?? '';
  if (input.isEmpty) return 'Phone or email is required';
  return input.contains('@') ? validateEmail(input) : validatePhone(input);
}

String? validatePassword(String? value) {
  if (value == null || value.isEmpty) return 'Password is required';
  if (value.length < 8) return 'Use at least 8 characters';
  return null;
}
