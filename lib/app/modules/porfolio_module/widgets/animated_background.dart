import 'package:flutter/material.dart';
import 'dart:math' as math;

import '../../../utils/responsive.dart';

class AnimatedBackground extends StatefulWidget {
  const AnimatedBackground({super.key});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with TickerProviderStateMixin {
  late AnimationController _controller1;
  late AnimationController _controller2;
  late AnimationController _controller3;
  late AnimationController _gradientController;
  late AnimationController _particleController;
  late List<Particle> particles;

  @override
  void initState() {
    super.initState();
    _controller1 = AnimationController(
      duration: const Duration(seconds: 25),
      vsync: this,
    )..repeat();

    _controller2 = AnimationController(
      duration: const Duration(seconds: 18),
      vsync: this,
    )..repeat();

    _controller3 = AnimationController(
      duration: const Duration(seconds: 30),
      vsync: this,
    )..repeat();

    _gradientController = AnimationController(
      duration: const Duration(seconds: 40),
      vsync: this,
    )..repeat();

    _particleController = AnimationController(
      duration: const Duration(seconds: 20),
      vsync: this,
    )..repeat();

    particles = [];
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final count = Responsive.isMobile(context)
        ? 18
        : Responsive.isTabletOrSmaller(context)
            ? 28
            : 40;
    if (particles.length != count) {
      particles = List.generate(count, (_) => Particle());
    }
  }

  @override
  void dispose() {
    _controller1.dispose();
    _controller2.dispose();
    _controller3.dispose();
    _gradientController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: SizedBox(
      width: double.infinity,
      height: double.infinity,
      child: Stack(
        children: [
          // Dark gradient background
          AnimatedBuilder(
            animation: _gradientController,
            builder: (context, child) {
              return Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color.lerp(
                        const Color(0xFF0A0A0F),
                        const Color(0xFF0F0F1A),
                        (math.sin(_gradientController.value * 0.5 * math.pi) +
                                    1) /
                                4 +
                            0.5,
                      )!,
                      Color.lerp(
                        const Color(0xFF0F0F1A),
                        const Color(0xFF0A0F1C),
                        (math.cos(_gradientController.value * 0.3 * math.pi) +
                                    1) /
                                6 +
                            0.5,
                      )!,
                      Color.lerp(
                        const Color(0xFF0A0F1C),
                        const Color(0xFF0F0F1A),
                        (math.sin(_gradientController.value * 0.4 * math.pi) +
                                    1) /
                                5 +
                            0.5,
                      )!,
                    ],
                    stops: const [0.0, 0.5, 1.0],
                  ),
                ),
              );
            },
          ),

          // Gentle floating particles
          AnimatedBuilder(
            animation: _particleController,
            builder: (context, child) {
              return CustomPaint(
                size: Size.infinite,
                painter: ParticlePainter(particles, _particleController.value),
              );
            },
          ),

          // Large glowing orbs
          AnimatedBuilder(
            animation: _controller1,
            builder: (context, child) {
              return Positioned(
                left:
                    MediaQuery.of(context).size.width * 0.1 +
                    100 * math.sin(_controller1.value * 2 * math.pi),
                top:
                    MediaQuery.of(context).size.height * 0.2 +
                    80 * math.cos(_controller1.value * 2 * math.pi),
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF6366F1).withOpacity(0.12),
                        blurRadius: 40,
                        spreadRadius: 8,
                      ),
                    ],
                    gradient: RadialGradient(
                      colors: [
                        const Color(0xFF6366F1).withOpacity(0.25),
                        const Color(0xFF8B5CF6).withOpacity(0.15),
                        const Color(0xFF06B6D4).withOpacity(0.08),
                        Colors.transparent,
                      ],
                      stops: const [0.0, 0.4, 0.7, 1.0],
                    ),
                  ),
                ),
              );
            },
          ),

          AnimatedBuilder(
            animation: _controller2,
            builder: (context, child) {
              return Positioned(
                right:
                    MediaQuery.of(context).size.width * 0.1 +
                    80 * math.cos(_controller2.value * 2 * math.pi),
                top:
                    MediaQuery.of(context).size.height * 0.4 +
                    120 * math.sin(_controller2.value * 1.5 * math.pi),
                child: Container(
                  width: 90,
                  height: 90,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFEC4899).withOpacity(0.1),
                        blurRadius: 35,
                        spreadRadius: 6,
                      ),
                    ],
                    gradient: RadialGradient(
                      colors: [
                        const Color(0xFFEC4899).withOpacity(0.2),
                        const Color(0xFF8B5CF6).withOpacity(0.12),
                        const Color(0xFF06B6D4).withOpacity(0.06),
                        Colors.transparent,
                      ],
                      stops: const [0.0, 0.3, 0.6, 1.0],
                    ),
                  ),
                ),
              );
            },
          ),

          AnimatedBuilder(
            animation: _controller3,
            builder: (context, child) {
              return Positioned(
                left:
                    MediaQuery.of(context).size.width * 0.3 +
                    150 * math.cos(_controller3.value * 1.2 * math.pi),
                bottom:
                    MediaQuery.of(context).size.height * 0.15 +
                    100 * math.sin(_controller3.value * 1.8 * math.pi),
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF06B6D4).withOpacity(0.1),
                        blurRadius: 38,
                        spreadRadius: 7,
                      ),
                    ],
                    gradient: RadialGradient(
                      colors: [
                        const Color(0xFF06B6D4).withOpacity(0.2),
                        const Color(0xFF3B82F6).withOpacity(0.12),
                        const Color(0xFF8B5CF6).withOpacity(0.06),
                        Colors.transparent,
                      ],
                      stops: const [0.0, 0.3, 0.7, 1.0],
                    ),
                  ),
                ),
              );
            },
          ),

          // Subtle animated grid
          AnimatedBuilder(
            animation: _controller1,
            builder: (context, child) {
              return CustomPaint(
                size: Size.infinite,
                painter: AnimatedGridPainter(_controller1.value),
              );
            },
          ),

          // Soft overlay for depth
          Container(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: Alignment.center,
                radius: 2.0,
                colors: [
                  Colors.transparent,
                  const Color(0xFF0F0F23).withOpacity(0.1),
                ],
                stops: const [0.0, 1.0],
              ),
            ),
          ),
        ],
      ),
    ),
    );
  }
}

class Particle {
  double x;
  double y;
  double size;
  double speed;
  double opacity;
  Color color;
  double angle;

  Particle()
    : x = math.Random().nextDouble(),
      y = math.Random().nextDouble(),
      size = math.Random().nextDouble() * 2.5 + 1.0, // bigger particles
      speed = math.Random().nextDouble() * 0.008 + 0.002,
      opacity = math.Random().nextDouble() * 0.25 + 0.08, // more visible
      angle = math.Random().nextDouble() * 2 * math.pi,
      color = [
        const Color(0xFF6366F1),
        const Color(0xFF8B5CF6),
        const Color(0xFF06B6D4),
        const Color(0xFF10B981),
      ][math.Random().nextInt(4)];

  void update() {
    x += math.cos(angle) * speed;
    y += math.sin(angle) * speed;

    // Wrap around edges
    if (x > 1.1) x = -0.1;
    if (x < -0.1) x = 1.1;
    if (y > 1.1) y = -0.1;
    if (y < -0.1) y = 1.1;

    // Slight random movement
    angle += (math.Random().nextDouble() - 0.5) * 0.02;
  }
}

class ParticlePainter extends CustomPainter {
  final List<Particle> particles;
  final double animationValue;

  ParticlePainter(this.particles, this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    for (var particle in particles) {
      particle.update();

      final paint = Paint()
        ..color = particle.color.withOpacity(particle.opacity)
        ..maskFilter = MaskFilter.blur(
          BlurStyle.normal,
          particle.size * 2,
        ); // stronger glow

      final center = Offset(particle.x * size.width, particle.y * size.height);

      canvas.drawCircle(center, particle.size, paint);

      // Draw subtle connecting lines between nearby particles
      for (var other in particles) {
        final distance = math.sqrt(
          math.pow((particle.x - other.x) * size.width, 2) +
              math.pow((particle.y - other.y) * size.height, 2),
        );

        if (distance < 80 && distance > 0) {
          final linePaint = Paint()
            ..color = particle.color.withOpacity(0.03 * (1 - distance / 80))
            ..strokeWidth = 0.3;

          canvas.drawLine(
            center,
            Offset(other.x * size.width, other.y * size.height),
            linePaint,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class AnimatedGridPainter extends CustomPainter {
  final double animationValue;

  AnimatedGridPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..strokeWidth = 0.7; // thicker grid lines

    const spacing = 100.0; // denser grid
    final opacity = 0.04 + 0.02 * math.sin(animationValue * 0.5 * math.pi);

    paint.color = const Color(0xFFB5B5F8).withOpacity(opacity);

    // Draw gentle animated vertical lines
    for (double x = 0; x < size.width; x += spacing) {
      final offset = 8 * math.sin(animationValue * 0.5 * math.pi + x * 0.005);
      canvas.drawLine(
        Offset(x + offset, 0),
        Offset(x + offset, size.height),
        paint,
      );
    }

    // Draw gentle animated horizontal lines
    for (double y = 0; y < size.height; y += spacing) {
      final offset = 8 * math.cos(animationValue * 0.5 * math.pi + y * 0.005);
      canvas.drawLine(
        Offset(0, y + offset),
        Offset(size.width, y + offset),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
