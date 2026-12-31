import 'dart:typed_data';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/app_button.dart';
import 'account_registration_screen.dart';
import 'auth_widgets.dart';
import 'sign_in_screen.dart';

class BusinessProfileScreen extends StatefulWidget {
  const BusinessProfileScreen({super.key});

  @override
  State<BusinessProfileScreen> createState() => _BusinessProfileScreenState();
}

class _BusinessProfileScreenState extends State<BusinessProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _businessName = TextEditingController();
  final _phone = TextEditingController();
  final _address = TextEditingController();
  final _imagePicker = ImagePicker();
  XFile? _businessLogo;

  Future<void> _chooseLogo() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => SafeArea(
        top: false,
        child: Container(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.sm,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          decoration: const BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            border: Border(top: BorderSide(color: AppColors.border)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppColors.borderStrong,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                'Add business logo',
                style: AppTypography.textTheme.headlineSmall,
              ),
              const SizedBox(height: AppSpacing.xxs),
              Text(
                'Choose a photo from your device or take a new one.',
                style: AppTypography.textTheme.bodySmall,
              ),
              const SizedBox(height: AppSpacing.lg),
              Row(
                children: [
                  Expanded(
                    child: _ImageSourceTile(
                      icon: CupertinoIcons.photo_on_rectangle,
                      iconColor: AppColors.secondaryPressed,
                      label: 'Photo library',
                      onTap: () => Navigator.pop(context, ImageSource.gallery),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: _ImageSourceTile(
                      icon: CupertinoIcons.camera,
                      iconColor: AppColors.primary,
                      label: 'Take photo',
                      onTap: () => Navigator.pop(context, ImageSource.camera),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
    if (source == null || !mounted) return;

    try {
      final image = await _imagePicker.pickImage(
        source: source,
        maxWidth: 1200,
        maxHeight: 1200,
        imageQuality: 85,
      );
      if (!mounted || image == null) return;
      setState(() => _businessLogo = image);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not open the selected image source.'),
        ),
      );
    }
  }

  @override
  void dispose() {
    _businessName.dispose();
    _phone.dispose();
    _address.dispose();
    super.dispose();
  }

  void _continue() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => AccountRegistrationScreen(
          businessName: _businessName.text.trim(),
          phone: _phone.text.trim(),
          address: _address.text.trim(),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => AuthPage(
    title: 'Set up your business',
    footer: AuthBottomAction(
      child: AppButton(label: 'Continue', onPressed: _continue),
    ),
    children: [
      const _BusinessSetupMark(),
      const SizedBox(height: AppSpacing.lg),
      Text(
        'These details appear on every receipt you share with customers.',
        style: AppTypography.textTheme.bodyMedium?.copyWith(
          color: AppColors.textSecondary,
        ),
      ),
      const SizedBox(height: AppSpacing.lg),
      _LogoPlaceholder(image: _businessLogo, onUpload: _chooseLogo),
      const SizedBox(height: AppSpacing.lg),
      Form(
        key: _formKey,
        child: Column(
          children: [
            AuthField(
              label: 'Business name',
              controller: _businessName,
              icon: CupertinoIcons.building_2_fill,
              textInputAction: TextInputAction.next,
              validator: (value) => validateRequired(value, 'Business name'),
            ),
            const SizedBox(height: AppSpacing.lg),
            AuthField(
              label: 'Phone number',
              controller: _phone,
              icon: CupertinoIcons.phone,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              helperText: 'Printed on receipts for customer queries',
              validator: validatePhone,
            ),
            const SizedBox(height: AppSpacing.lg),
            AuthField(
              label: 'Address',
              controller: _address,
              icon: CupertinoIcons.location,
              textInputAction: TextInputAction.done,
              validator: (value) => validateRequired(value, 'Address'),
            ),
          ],
        ),
      ),
      const SizedBox(height: AppSpacing.lg),
      Center(
        child: TextButton(
          onPressed: () => Navigator.of(
            context,
          ).push(MaterialPageRoute<void>(builder: (_) => const SignInScreen())),
          child: const Text('Already have an account? Sign in'),
        ),
      ),
    ],
  );
}

class _BusinessSetupMark extends StatelessWidget {
  const _BusinessSetupMark();

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.centerLeft,
    child: Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(12),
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

class _LogoPlaceholder extends StatelessWidget {
  const _LogoPlaceholder({required this.image, required this.onUpload});

  final XFile? image;
  final VoidCallback onUpload;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Container(
        width: 72,
        height: 72,
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(color: AppColors.borderStrong),
          borderRadius: BorderRadius.circular(16),
        ),
        clipBehavior: Clip.antiAlias,
        child: image == null
            ? const Icon(CupertinoIcons.photo, color: AppColors.textSecondary)
            : FutureBuilder<Uint8List>(
                future: image!.readAsBytes(),
                builder: (context, snapshot) => snapshot.hasData
                    ? Image.memory(snapshot.data!, fit: BoxFit.cover)
                    : const Center(child: CircularProgressIndicator()),
              ),
      ),
      const SizedBox(width: AppSpacing.md),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Business logo', style: AppTypography.textTheme.labelMedium),
          const SizedBox(height: AppSpacing.xxs),
          Text(
            'Optional · PNG or JPG',
            style: AppTypography.textTheme.bodySmall,
          ),
          TextButton(
            onPressed: onUpload,
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: const Size(0, 24),
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: const Text('Upload logo'),
          ),
        ],
      ),
    ],
  );
}

class _ImageSourceTile extends StatelessWidget {
  const _ImageSourceTile({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.background,
    borderRadius: BorderRadius.circular(16),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Column(
          children: [
            Icon(icon, size: 28, color: iconColor),
            const SizedBox(height: AppSpacing.xs),
            Text(label, style: AppTypography.textTheme.labelMedium),
          ],
        ),
      ),
    ),
  );
}
