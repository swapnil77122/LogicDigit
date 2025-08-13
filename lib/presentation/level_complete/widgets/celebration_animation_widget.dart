import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../../core/app_export.dart';

class CelebrationAnimationWidget extends StatefulWidget {
  final bool isVisible;
  final VoidCallback? onAnimationComplete;

  const CelebrationAnimationWidget({
    Key? key,
    required this.isVisible,
    this.onAnimationComplete,
  }) : super(key: key);

  @override
  State<CelebrationAnimationWidget> createState() =>
      _CelebrationAnimationWidgetState();
}

class _CelebrationAnimationWidgetState extends State<CelebrationAnimationWidget>
    with TickerProviderStateMixin {
  late AnimationController _confettiController;
  late AnimationController _scaleController;
  late Animation<double> _scaleAnimation;
  List<ConfettiParticle> _particles = [];

  @override
  void initState() {
    super.initState();

    _confettiController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );

    _scaleController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _scaleController,
      curve: Curves.elasticOut,
    ));

    _generateConfetti();

    if (widget.isVisible) {
      _startAnimation();
    }
  }

  void _generateConfetti() {
    final random = math.Random();
    _particles = List.generate(50, (index) {
      return ConfettiParticle(
        x: random.nextDouble() * 100.w,
        y: -10.h,
        color: [
          AppTheme.primaryBlue,
          AppTheme.accentOrange,
          AppTheme.successGreen,
          AppTheme.alertRed,
        ][random.nextInt(4)],
        size: random.nextDouble() * 3 + 2,
        velocity: random.nextDouble() * 2 + 1,
        rotation: random.nextDouble() * 2 * math.pi,
      );
    });
  }

  void _startAnimation() {
    _scaleController.forward();
    _confettiController.forward().then((_) {
      if (widget.onAnimationComplete != null) {
        widget.onAnimationComplete!();
      }
    });
  }

  @override
  void didUpdateWidget(CelebrationAnimationWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isVisible && !oldWidget.isVisible) {
      _startAnimation();
    }
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isVisible) return const SizedBox.shrink();

    return Positioned.fill(
      child: AnimatedBuilder(
        animation: _confettiController,
        builder: (context, child) {
          return CustomPaint(
            painter: ConfettiPainter(
              particles: _particles,
              progress: _confettiController.value,
            ),
            child: Center(
              child: ScaleTransition(
                scale: _scaleAnimation,
                child: Container(
                  width: 20.w,
                  height: 20.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        AppTheme.accentOrange,
                        AppTheme.accentOrange.withValues(alpha: 0.8),
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.accentOrange.withValues(alpha: 0.3),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: CustomIconWidget(
                    iconName: 'star',
                    color: AppTheme.warmWhite,
                    size: 8.w,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class ConfettiParticle {
  double x;
  double y;
  final Color color;
  final double size;
  final double velocity;
  final double rotation;

  ConfettiParticle({
    required this.x,
    required this.y,
    required this.color,
    required this.size,
    required this.velocity,
    required this.rotation,
  });
}

class ConfettiPainter extends CustomPainter {
  final List<ConfettiParticle> particles;
  final double progress;

  ConfettiPainter({
    required this.particles,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();

    for (final particle in particles) {
      final currentY =
          particle.y + (size.height * 1.2 * progress * particle.velocity);
      final currentX = particle.x + (math.sin(progress * 4 * math.pi) * 20);

      if (currentY > size.height + 50) continue;

      paint.color = particle.color;
      canvas.save();
      canvas.translate(currentX, currentY);
      canvas.rotate(particle.rotation + progress * 4 * math.pi);
      canvas.drawRect(
        Rect.fromCenter(
          center: Offset.zero,
          width: particle.size,
          height: particle.size * 2,
        ),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
