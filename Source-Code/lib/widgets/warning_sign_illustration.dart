import 'package:material_ui/material_ui.dart';

import '../models/warning_sign.dart';
import '../theme/app_colors.dart';

/// Compact vector illustration depicting a specific gas leak warning sign.
class WarningSignIllustration extends StatelessWidget {
  const WarningSignIllustration({
    super.key,
    required this.visual,
    this.size = 86,
  });

  final WarningSignVisual visual;
  final double size;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Semantics(
      label: 'Warning sign illustration: ${visual.name}',
      image: true,
      child: SizedBox.square(
        dimension: size,
        child: CustomPaint(
          painter: _WarningSignPainter(visual: visual, isDark: isDark),
        ),
      ),
    );
  }
}

class _WarningSignPainter extends CustomPainter {
  const _WarningSignPainter({
    required this.visual,
    required this.isDark,
  });

  final WarningSignVisual visual;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final bgColor = switch (visual) {
      WarningSignVisual.odor ||
      WarningSignVisual.sound ||
      WarningSignVisual.symptoms =>
        isDark ? AppColors.danger.withValues(alpha: 0.18) : const Color(0xFFFEECEC),
      WarningSignVisual.bubbles =>
        isDark ? AppColors.teal.withValues(alpha: 0.18) : AppColors.tealSoft,
      WarningSignVisual.flame || WarningSignVisual.soot =>
        isDark ? AppColors.orange.withValues(alpha: 0.18) : AppColors.orangeSoft,
    };

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Offset.zero & size,
        Radius.circular(w * 0.22),
      ),
      Paint()..color = bgColor,
    );

    switch (visual) {
      case WarningSignVisual.odor:
        _drawOdor(canvas, w, h);
      case WarningSignVisual.sound:
        _drawSound(canvas, w, h);
      case WarningSignVisual.flame:
        _drawFlame(canvas, w, h);
      case WarningSignVisual.bubbles:
        _drawBubbles(canvas, w, h);
      case WarningSignVisual.soot:
        _drawSoot(canvas, w, h);
      case WarningSignVisual.symptoms:
        _drawSymptoms(canvas, w, h);
    }
  }

  void _drawOdor(Canvas canvas, double w, double h) {
    final bodyPaint = Paint()..color = isDark ? AppColors.tealLight : AppColors.navy;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.28, h * 0.56, w * 0.44, h * 0.30),
        Radius.circular(w * 0.08),
      ),
      bodyPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.39, h * 0.48, w * 0.22, h * 0.10),
        Radius.circular(w * 0.03),
      ),
      Paint()..color = AppColors.orange,
    );

    final wavePaint = Paint()
      ..color = AppColors.danger
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.055
      ..strokeCap = StrokeCap.round;

    for (final xFactor in [0.34, 0.50, 0.66]) {
      final x = w * xFactor;
      final path = Path()
        ..moveTo(x, h * 0.42)
        ..quadraticBezierTo(x - w * 0.06, h * 0.32, x, h * 0.25)
        ..quadraticBezierTo(x + w * 0.06, h * 0.18, x, h * 0.12);
      canvas.drawPath(path, wavePaint);
    }
  }

  void _drawSound(Canvas canvas, double w, double h) {
    // Pipe & valve nozzle
    final pipeColor = isDark ? AppColors.white : AppColors.navy;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.14, h * 0.48, w * 0.30, h * 0.18),
        Radius.circular(w * 0.04),
      ),
      Paint()..color = pipeColor,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.24, h * 0.36, w * 0.12, h * 0.12),
        Radius.circular(w * 0.02),
      ),
      Paint()..color = AppColors.orange,
    );

    // Radiating sound arcs
    final origin = Offset(w * 0.46, h * 0.57);
    final arcPaint = Paint()
      ..color = AppColors.danger
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.055
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: origin, radius: w * 0.12),
      -0.9,
      1.8,
      false,
      arcPaint,
    );
    canvas.drawArc(
      Rect.fromCircle(center: origin, radius: w * 0.24),
      -0.85,
      1.7,
      false,
      arcPaint..color = AppColors.danger.withValues(alpha: 0.65),
    );
    canvas.drawArc(
      Rect.fromCircle(center: origin, radius: w * 0.36),
      -0.8,
      1.6,
      false,
      arcPaint..color = AppColors.danger.withValues(alpha: 0.35),
    );
  }

  void _drawFlame(Canvas canvas, double w, double h) {
    // Burner base
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.20, h * 0.72, w * 0.60, h * 0.12),
        Radius.circular(w * 0.04),
      ),
      Paint()..color = isDark ? AppColors.tealLight : AppColors.navy,
    );

    // Outer unstable orange flame
    final outer = Path()
      ..moveTo(w * 0.50, h * 0.14)
      ..cubicTo(w * 0.72, h * 0.34, w * 0.74, h * 0.56, w * 0.61, h * 0.70)
      ..lineTo(w * 0.39, h * 0.70)
      ..cubicTo(w * 0.26, h * 0.56, w * 0.28, h * 0.34, w * 0.50, h * 0.14)
      ..close();
    canvas.drawPath(outer, Paint()..color = AppColors.orange);

    // Inner bright yellow core
    final inner = Path()
      ..moveTo(w * 0.50, h * 0.34)
      ..cubicTo(w * 0.61, h * 0.46, w * 0.62, h * 0.60, w * 0.55, h * 0.69)
      ..lineTo(w * 0.45, h * 0.69)
      ..cubicTo(w * 0.38, h * 0.60, w * 0.39, h * 0.46, w * 0.50, h * 0.34)
      ..close();
    canvas.drawPath(inner, Paint()..color = const Color(0xFFFDE047));
  }

  void _drawBubbles(Canvas canvas, double w, double h) {
    // Horizontal pipe joint
    final pipePaint = Paint()..color = isDark ? AppColors.white : AppColors.navy;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.14, h * 0.62, w * 0.72, h * 0.16),
        Radius.circular(w * 0.04),
      ),
      pipePaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.42, h * 0.57, w * 0.16, h * 0.26),
        Radius.circular(w * 0.03),
      ),
      Paint()..color = AppColors.teal,
    );

    // Soap bubbles rising from joint
    final bubbleFill = Paint()..color = AppColors.white;
    final bubbleStroke = Paint()
      ..color = AppColors.teal
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.04;

    final bubbles = [
      (Offset(w * 0.50, h * 0.44), w * 0.11),
      (Offset(w * 0.35, h * 0.31), w * 0.08),
      (Offset(w * 0.63, h * 0.26), w * 0.095),
      (Offset(w * 0.49, h * 0.19), w * 0.055),
    ];

    for (final (center, radius) in bubbles) {
      canvas.drawCircle(center, radius, bubbleFill);
      canvas.drawCircle(center, radius, bubbleStroke);
    }
  }

  void _drawSoot(Canvas canvas, double w, double h) {
    // Pot silhouette
    final potPaint = Paint()..color = isDark ? AppColors.white : AppColors.navy;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.22, h * 0.38, w * 0.56, h * 0.28),
        Radius.circular(w * 0.06),
      ),
      potPaint,
    );
    // Handles
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.13, h * 0.45, w * 0.10, h * 0.06),
        Radius.circular(w * 0.02),
      ),
      potPaint,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.77, h * 0.45, w * 0.10, h * 0.06),
        Radius.circular(w * 0.02),
      ),
      potPaint,
    );

    // Dark soot smudges on bottom of pot & flickering orange glow
    final sootPaint = Paint()
      ..color = isDark ? const Color(0xFF475569) : const Color(0xFF1F2937);
    canvas.drawCircle(Offset(w * 0.38, h * 0.67), w * 0.085, sootPaint);
    canvas.drawCircle(Offset(w * 0.52, h * 0.69), w * 0.095, sootPaint);
    canvas.drawCircle(Offset(w * 0.64, h * 0.66), w * 0.075, sootPaint);

    // Smoke puffs rising above pot
    final puffPaint = Paint()..color = const Color(0xFF64748B).withValues(alpha: 0.6);
    canvas.drawCircle(Offset(w * 0.40, h * 0.24), w * 0.075, puffPaint);
    canvas.drawCircle(Offset(w * 0.54, h * 0.19), w * 0.085, puffPaint);
    canvas.drawCircle(Offset(w * 0.64, h * 0.27), w * 0.06, puffPaint);

    // Small orange warning ember
    canvas.drawCircle(
      Offset(w * 0.50, h * 0.80),
      w * 0.06,
      Paint()..color = AppColors.orange,
    );
  }

  void _drawSymptoms(Canvas canvas, double w, double h) {
    final personColor = isDark ? AppColors.white : AppColors.navy;
    // Head
    canvas.drawCircle(
      Offset(w * 0.50, h * 0.40),
      w * 0.15,
      Paint()..color = personColor,
    );
    // Shoulders
    final body = Path()
      ..moveTo(w * 0.24, h * 0.82)
      ..quadraticBezierTo(w * 0.24, h * 0.60, w * 0.50, h * 0.60)
      ..quadraticBezierTo(w * 0.76, h * 0.60, w * 0.76, h * 0.82)
      ..close();
    canvas.drawPath(body, Paint()..color = personColor);

    // Dizzy alert rings around head
    final swirlPaint = Paint()
      ..color = AppColors.danger
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.05
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCenter(
        center: Offset(w * 0.50, h * 0.22),
        width: w * 0.46,
        height: w * 0.14,
      ),
      0.2,
      2.7,
      false,
      swirlPaint,
    );
    canvas.drawCircle(
      Offset(w * 0.76, h * 0.24),
      w * 0.07,
      Paint()..color = AppColors.orange,
    );
    canvas.drawCircle(
      Offset(w * 0.76, h * 0.24),
      w * 0.028,
      Paint()..color = AppColors.white,
    );
  }

  @override
  bool shouldRepaint(covariant _WarningSignPainter oldDelegate) =>
      oldDelegate.visual != visual || oldDelegate.isDark != isDark;
}
