import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../auth/presentation/business_profile_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logoOpacity;
  late final Animation<double> _logoScale;
  late final Animation<double> _copyOpacity;
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
    _logoOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0, 0.7, curve: Curves.easeOut),
    );
    _logoScale = Tween<double>(begin: 0.82, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0, 0.8, curve: Curves.easeOutBack),
      ),
    );
    _copyOpacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.35, 1, curve: Curves.easeIn),
    );
    _controller.forward();
    _navigationTimer = Timer(const Duration(seconds: 3), _openFoundations);
  }

  void _openFoundations() {
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const BusinessProfileScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) =>
            FadeTransition(opacity: animation, child: child),
        transitionDuration: const Duration(milliseconds: 350),
      ),
    );
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  FadeTransition(
                    opacity: _logoOpacity,
                    child: ScaleTransition(
                      scale: _logoScale,
                      child: const _SunCableMark(size: 104),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.huge),
                  FadeTransition(
                    opacity: _copyOpacity,
                    child: Column(
                      children: [
                        Text(
                          'Sun Group',
                          style: AppTypography.figureTitle.copyWith(
                            color: AppColors.surface,
                            fontSize: 32,
                            height: 40 / 32,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          'Cable billing & collections',
                          style: AppTypography.textTheme.bodyLarge?.copyWith(
                            color: AppColors.primaryMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: AppSpacing.xxxl,
              child: FadeTransition(
                opacity: _copyOpacity,
                child: const Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          CupertinoIcons.lock,
                          size: 16,
                          color: AppColors.secondary,
                        ),
                        SizedBox(width: AppSpacing.xs),
                        Text(
                          'Stored securely on this device',
                          style: TextStyle(
                            fontFamily: AppTypography.fontFamily,
                            fontSize: 12,
                            height: 16 / 12,
                            color: AppColors.primaryMuted,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: AppSpacing.xs),
                    Text(
                      'Version 1.0',
                      style: TextStyle(
                        fontFamily: AppTypography.fontFamily,
                        fontSize: 12,
                        height: 16 / 12,
                        color: AppColors.textTertiary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SunCableMark extends StatelessWidget {
  const _SunCableMark({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: CustomPaint(painter: _SunCableMarkPainter()),
  );
}

class _SunCableMarkPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final teal = Paint()
      ..color = AppColors.secondary
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    final white = Paint()
      ..color = AppColors.surface
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    final center = Offset(size.width / 2, size.height * 0.57);
    final radius = size.width * 0.22;

    canvas.drawCircle(center, radius, teal);
    canvas.drawLine(
      Offset(center.dx, size.height * 0.04),
      Offset(center.dx, size.height * 0.15),
      teal,
    );
    canvas.drawLine(
      Offset(size.width * 0.16, size.height * 0.2),
      Offset(size.width * 0.25, size.height * 0.29),
      teal,
    );
    canvas.drawLine(
      Offset(size.width * 0.84, size.height * 0.2),
      Offset(size.width * 0.75, size.height * 0.29),
      teal,
    );
    canvas.drawLine(
      Offset(size.width * 0.05, center.dy),
      Offset(size.width * 0.16, center.dy),
      teal,
    );
    canvas.drawLine(
      Offset(size.width * 0.84, center.dy),
      Offset(size.width * 0.95, center.dy),
      teal,
    );
    canvas.drawLine(
      Offset(size.width * 0.12, size.height * 0.82),
      Offset(size.width * 0.88, size.height * 0.82),
      white,
    );
  }

  @override
  bool shouldRepaint(covariant _SunCableMarkPainter oldDelegate) => false;
}
