import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theme/app_theme.dart';

class SilkBackground extends StatelessWidget {
  const SilkBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(
          child: CustomPaint(painter: _SilkWavePainter()),
        ),
        Positioned.fill(child: child),
      ],
    );
  }
}

class _SilkWavePainter extends CustomPainter {
  const _SilkWavePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    final basePaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF0E2552),
          Color(0xFF081630),
          Color(0xFF061024),
          Color(0xFF0C2046),
        ],
        stops: [0.0, 0.35, 0.72, 1.0],
      ).createShader(rect);
    canvas.drawRect(rect, basePaint);

    _drawWave(
      canvas,
      size,
      startY: size.height * 0.28,
      cp1: Offset(size.width * 0.30, size.height * 0.14),
      cp2: Offset(size.width * 0.72, size.height * 0.44),
      endY: size.height * 0.24,
      thickness: size.height * 0.24,
      colors: const [
        Color(0x001E3A6E),
        Color(0x557592B8),
        Color(0x220E2144),
        Color(0x00081630),
      ],
    );

    _drawWave(
      canvas,
      size,
      startY: size.height * 0.54,
      cp1: Offset(size.width * 0.22, size.height * 0.68),
      cp2: Offset(size.width * 0.65, size.height * 0.36),
      endY: size.height * 0.62,
      thickness: size.height * 0.26,
      colors: const [
        Color(0x0016305E),
        Color(0x668EA8C9),
        Color(0x3316305E),
        Color(0x00071226),
      ],
    );

    _drawWave(
      canvas,
      size,
      startY: size.height * 0.78,
      cp1: Offset(size.width * 0.35, size.height * 0.65),
      cp2: Offset(size.width * 0.78, size.height * 0.90),
      endY: size.height * 0.74,
      thickness: size.height * 0.25,
      colors: const [
        Color(0x00122850),
        Color(0x557B96BA),
        Color(0x260F244B),
        Color(0x00071226),
      ],
    );

    final glowTop = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.75, -0.85),
        radius: 0.9,
        colors: const [
          Color(0x442563EB),
          Color(0x00081630),
        ],
      ).createShader(rect);
    canvas.drawRect(rect, glowTop);
  }

  void _drawWave(
    Canvas canvas,
    Size size, {
    required double startY,
    required Offset cp1,
    required Offset cp2,
    required double endY,
    required double thickness,
    required List<Color> colors,
  }) {
    final path = Path()
      ..moveTo(-20, startY)
      ..cubicTo(cp1.dx, cp1.dy, cp2.dx, cp2.dy, size.width + 20, endY)
      ..lineTo(size.width + 20, endY + thickness)
      ..cubicTo(
        cp2.dx,
        cp2.dy + thickness,
        cp1.dx,
        cp1.dy + thickness,
        -20,
        startY + thickness,
      )
      ..close();

    final bounds = Rect.fromLTWH(0, startY - 80, size.width, thickness + 160);
    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: colors,
      ).createShader(bounds);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class InteractiveScale extends StatefulWidget {
  const InteractiveScale({
    required this.child,
    this.onTap,
    super.key,
  });

  final Widget child;
  final VoidCallback? onTap;

  @override
  State<InteractiveScale> createState() => _InteractiveScaleState();
}

class _InteractiveScaleState extends State<InteractiveScale> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: () {
        HapticFeedback.selectionClick();
        widget.onTap?.call();
      },
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 110),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}

class CircleBackButton extends StatelessWidget {
  const CircleBackButton({required this.onTap, super.key});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InteractiveScale(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: const Color(0x881B325E),
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0x448BB4F5)),
        ),
        child: const Icon(
          Icons.chevron_left_rounded,
          color: Colors.white,
          size: 26,
        ),
      ),
    );
  }
}

class SpeakUpBadge extends StatelessWidget {
  const SpeakUpBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          center: Alignment(-0.2, -0.3),
          colors: [
            Color(0xFF4BA3FF),
            Color(0xFF1A4B9C),
            Color(0xFF0A1D42),
          ],
        ),
        border: Border.all(color: const Color(0xCC93C5FD), width: 1.5),
        boxShadow: const [
          BoxShadow(
            color: Color(0x662589FF),
            blurRadius: 10,
            spreadRadius: 1,
          ),
        ],
      ),
      child: const Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.campaign_rounded, color: Colors.white, size: 22),
          Text(
            'Speak Up!',
            style: TextStyle(
              fontSize: 6.5,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              height: 1.0,
            ),
          ),
        ],
      ),
    );
  }
}

class SirenIcon extends StatelessWidget {
  const SirenIcon({this.size = 46, this.showRays = false, super.key});

  final double size;
  final bool showRays;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _SirenPainter(showRays: showRays)),
    );
  }
}

class _SirenPainter extends CustomPainter {
  const _SirenPainter({required this.showRays});

  final bool showRays;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height * 0.52;
    final domeW = size.width * 0.46;
    final domeH = size.height * 0.44;

    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: const [
          Color(0xAAFF2E2E),
          Color(0x44FF1E1E),
          Color(0x00FF0000),
        ],
      ).createShader(Rect.fromCircle(center: Offset(cx, cy), radius: size.width * 0.5));
    canvas.drawCircle(Offset(cx, cy), size.width * 0.5, glowPaint);

    if (showRays) {
      final rayPaint = Paint()
        ..color = const Color(0xFFE11D48)
        ..strokeWidth = 2.0
        ..strokeCap = StrokeCap.round;
      for (int i = 0; i < 9; i++) {
        final angle = math.pi + (math.pi * i / 8);
        final r1 = size.width * 0.34;
        final r2 = size.width * 0.46;
        canvas.drawLine(
          Offset(cx + math.cos(angle) * r1, cy + math.sin(angle) * r1),
          Offset(cx + math.cos(angle) * r2, cy + math.sin(angle) * r2),
          rayPaint,
        );
      }
    }

    final domeRect = Rect.fromCenter(
      center: Offset(cx, cy + 2),
      width: domeW,
      height: domeH,
    );
    final domePath = Path()
      ..moveTo(domeRect.left, domeRect.bottom)
      ..lineTo(domeRect.left + 2, domeRect.top + domeH * 0.35)
      ..quadraticBezierTo(cx, domeRect.top - domeH * 0.25, domeRect.right - 2, domeRect.top + domeH * 0.35)
      ..lineTo(domeRect.right, domeRect.bottom)
      ..close();

    final domePaint = Paint()
      ..shader = const RadialGradient(
        center: Alignment(-0.2, -0.3),
        colors: [
          Color(0xFFFFB4B4),
          Color(0xFFFF2424),
          Color(0xFF990A0A),
        ],
      ).createShader(domeRect);
    canvas.drawPath(domePath, domePaint);

    final shinePaint = Paint()
      ..color = const Color(0xBBFFFFFF)
      ..style = PaintingStyle.fill;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx - domeW * 0.14, cy - domeH * 0.14),
        width: domeW * 0.22,
        height: domeH * 0.28,
      ),
      shinePaint,
    );

    final baseRect = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(cx, domeRect.bottom + size.height * 0.07),
        width: size.width * 0.62,
        height: size.height * 0.16,
      ),
      const Radius.circular(6),
    );
    final basePaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF1F2937), Color(0xFF4B5563), Color(0xFF111827)],
      ).createShader(baseRect.outerRect);
    canvas.drawRRect(baseRect, basePaint);
  }

  @override
  bool shouldRepaint(covariant _SirenPainter oldDelegate) =>
      oldDelegate.showRays != showRays;
}

class GlossyRedDot extends StatelessWidget {
  const GlossyRedDot({this.size = 24, this.active = false, super.key});

  final double size;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          center: Alignment(-0.3, -0.35),
          colors: [
            Color(0xFFFF9B9B),
            Color(0xFFEF2323),
            Color(0xFF990F0F),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: active ? const Color(0xBBFF1E1E) : const Color(0x66EF2323),
            blurRadius: active ? 10 : 5,
            spreadRadius: active ? 1.5 : 0,
          ),
        ],
      ),
    );
  }
}

class MegaphoneIllustration extends StatelessWidget {
  const MegaphoneIllustration({this.size = 86, super.key});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: const CustomPaint(painter: _MegaphonePainter()),
    );
  }
}

class _MegaphonePainter extends CustomPainter {
  const _MegaphonePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final wavePaint = Paint()
      ..color = const Color(0xCCDBEAFE)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;

    final wave1 = Path()
      ..moveTo(w * 0.24, h * 0.16)
      ..quadraticBezierTo(w * 0.08, h * 0.34, w * 0.14, h * 0.56);
    canvas.drawPath(wave1, wavePaint);

    final wave2 = Path()
      ..moveTo(w * 0.14, h * 0.64)
      ..quadraticBezierTo(w * 0.24, h * 0.62, w * 0.30, h * 0.58);
    canvas.drawPath(wave2, wavePaint);

    final handlePath = Path()
      ..moveTo(w * 0.68, h * 0.56)
      ..lineTo(w * 0.78, h * 0.84)
      ..lineTo(w * 0.65, h * 0.88)
      ..lineTo(w * 0.56, h * 0.62)
      ..close();
    canvas.drawPath(
      handlePath,
      Paint()..color = const Color(0xFFCBD5E1),
    );

    final bodyPath = Path()
      ..moveTo(w * 0.28, h * 0.44)
      ..lineTo(w * 0.72, h * 0.12)
      ..quadraticBezierTo(w * 0.90, h * 0.36, w * 0.86, h * 0.64)
      ..lineTo(w * 0.34, h * 0.60)
      ..close();
    final bodyPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFF8FAFC), Color(0xFFCBD5E1), Color(0xFF94A3B8)],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawPath(bodyPath, bodyPaint);

    canvas.save();
    canvas.translate(w * 0.44, h * 0.41);
    canvas.rotate(-0.48);
    final rimPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFF64748B), Color(0xFF334155)],
      ).createShader(Rect.fromCenter(center: Offset.zero, width: 22, height: 50));
    canvas.drawOval(
      Rect.fromCenter(center: Offset.zero, width: w * 0.24, height: h * 0.54),
      rimPaint,
    );
    canvas.drawOval(
      Rect.fromCenter(center: Offset.zero, width: w * 0.24, height: h * 0.54),
      Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.4,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class BookStackIllustration extends StatelessWidget {
  const BookStackIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 68,
      height: 52,
      child: CustomPaint(painter: _BookStackPainter()),
    );
  }
}

class _BookStackPainter extends CustomPainter {
  const _BookStackPainter();

  @override
  void paint(Canvas canvas, Size size) {
    _drawBook(canvas, const Offset(4, 28), 58, 16, const Color(0xFF1E3A8A));
    _drawBook(canvas, const Offset(8, 16), 56, 15, const Color(0xFF2563EB));
    _drawBook(canvas, const Offset(2, 4), 56, 15, const Color(0xFF60A5FA));
  }

  void _drawBook(
    Canvas canvas,
    Offset offset,
    double width,
    double height,
    Color coverColor,
  ) {
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(offset.dx, offset.dy, width, height),
      const Radius.circular(4),
    );
    canvas.drawRRect(rect, Paint()..color = coverColor);
    final pages = RRect.fromRectAndRadius(
      Rect.fromLTWH(offset.dx + 4, offset.dy + 4, width - 8, height - 7),
      const Radius.circular(2),
    );
    canvas.drawRRect(pages, Paint()..color = const Color(0xFFF1F5F9));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
