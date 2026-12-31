import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Vector safety illustration depicting a protected home, gas cylinder,
/// sensor signal waves, and verified shield badge.
class SafetyIllustration extends StatelessWidget {
  const SafetyIllustration({
    super.key,
    this.size = 240,
  });

  final double size;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Semantics(
      label: 'Gas safety illustration',
      image: true,
      child: SizedBox.square(
        dimension: size,
        child: CustomPaint(
          painter: _SafetyIllustrationPainter(isDark: isDark),
        ),
      ),
    );
  }
}

class _SafetyIllustrationPainter extends CustomPainter {
  const _SafetyIllustrationPainter({required this.isDark});

  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final center = Offset(w * 0.5, h * 0.5);

    // Outer ambient halo
    canvas.drawCircle(
      center,
      w * 0.44,
      Paint()
        ..color = (isDark ? AppColors.teal : AppColors.tealSoft)
            .withValues(alpha: isDark ? 0.14 : 0.9),
    );
    canvas.drawCircle(
      center,
      w * 0.34,
      Paint()
        ..color = (isDark ? AppColors.navyLight : AppColors.white)
            .withValues(alpha: isDark ? 0.85 : 0.95),
    );

    // Subtle ground baseline
    final groundPaint = Paint()
      ..color = isDark ? AppColors.borderDark : AppColors.borderLight
      ..strokeWidth = w * 0.014
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(w * 0.18, h * 0.77),
      Offset(w * 0.82, h * 0.77),
      groundPaint,
    );

    // Stylized home outline behind cylinder
    final housePath = Path()
      ..moveTo(w * 0.24, h * 0.46)
      ..lineTo(w * 0.47, h * 0.27)
      ..lineTo(w * 0.70, h * 0.46)
      ..lineTo(w * 0.70, h * 0.77)
      ..lineTo(w * 0.24, h * 0.77)
      ..close();
    canvas.drawPath(
      housePath,
      Paint()
        ..color = (isDark ? AppColors.surfaceVariantDark : const Color(0xFFE7EFF7)),
    );

    final roofStroke = Paint()
      ..color = isDark ? AppColors.tealLight : AppColors.navy
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.022
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final roof = Path()
      ..moveTo(w * 0.21, h * 0.47)
      ..lineTo(w * 0.47, h * 0.25)
      ..lineTo(w * 0.73, h * 0.47);
    canvas.drawPath(roof, roofStroke);

    // Gas cylinder body
    final bodyColor = isDark ? AppColors.teal : AppColors.navy;
    final cylinderRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.36, h * 0.46, w * 0.22, h * 0.31),
      Radius.circular(w * 0.055),
    );
    canvas.drawRRect(cylinderRect, Paint()..color = bodyColor);

    // Cylinder top collar & valve
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.425, h * 0.40, w * 0.09, h * 0.075),
        Radius.circular(w * 0.02),
      ),
      Paint()..color = isDark ? AppColors.navyLight : AppColors.navyLight,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.40, h * 0.38, w * 0.14, h * 0.028),
        Radius.circular(w * 0.014),
      ),
      Paint()..color = AppColors.orange,
    );

    // Horizontal safety stripe & pressure level bar on cylinder
    canvas.drawRect(
      Rect.fromLTWH(w * 0.36, h * 0.56, w * 0.22, h * 0.032),
      Paint()..color = AppColors.white.withValues(alpha: 0.22),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.40, h * 0.635, w * 0.14, h * 0.065),
        Radius.circular(w * 0.018),
      ),
      Paint()..color = AppColors.white.withValues(alpha: 0.92),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.415, h * 0.652, w * 0.085, h * 0.031),
        Radius.circular(w * 0.012),
      ),
      Paint()..color = AppColors.teal,
    );

    // Protective teal signal arcs (right side)
    final wavePaint = Paint()
      ..color = AppColors.teal.withValues(alpha: 0.65)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.016
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: Offset(w * 0.62, h * 0.39), radius: w * 0.08),
      -0.8,
      1.3,
      false,
      wavePaint,
    );
    canvas.drawArc(
      Rect.fromCircle(center: Offset(w * 0.62, h * 0.39), radius: w * 0.13),
      -0.8,
      1.3,
      false,
      wavePaint..color = AppColors.teal.withValues(alpha: 0.35),
    );

    // Floating shield checkmark badge
    final shieldCenter = Offset(w * 0.69, h * 0.62);
    final sw = w * 0.21;
    final sh = h * 0.23;
    final shield = Path()
      ..moveTo(shieldCenter.dx, shieldCenter.dy - sh * 0.50)
      ..lineTo(shieldCenter.dx + sw * 0.46, shieldCenter.dy - sh * 0.30)
      ..lineTo(shieldCenter.dx + sw * 0.40, shieldCenter.dy + sh * 0.08)
      ..quadraticBezierTo(
        shieldCenter.dx + sw * 0.30,
        shieldCenter.dy + sh * 0.36,
        shieldCenter.dx,
        shieldCenter.dy + sh * 0.50,
      )
      ..quadraticBezierTo(
        shieldCenter.dx - sw * 0.30,
        shieldCenter.dy + sh * 0.36,
        shieldCenter.dx - sw * 0.40,
        shieldCenter.dy + sh * 0.08,
      )
      ..lineTo(shieldCenter.dx - sw * 0.46, shieldCenter.dy - sh * 0.30)
      ..close();
    canvas.drawPath(shield, Paint()..color = AppColors.teal);
    canvas.drawPath(
      shield,
      Paint()
        ..color = AppColors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.018
        ..strokeJoin = StrokeJoin.round,
    );

    // Checkmark inside badge
    final check = Path()
      ..moveTo(shieldCenter.dx - sw * 0.19, shieldCenter.dy + sh * 0.02)
      ..lineTo(shieldCenter.dx - sw * 0.04, shieldCenter.dy + sh * 0.17)
      ..lineTo(shieldCenter.dx + sw * 0.22, shieldCenter.dy - sh * 0.13);
    canvas.drawPath(
      check,
      Paint()
        ..color = AppColors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.022
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    // Small decorative orange & teal dots
    canvas.drawCircle(
      Offset(w * 0.25, h * 0.31),
      w * 0.022,
      Paint()..color = AppColors.orange,
    );
    canvas.drawCircle(
      Offset(w * 0.77, h * 0.29),
      w * 0.018,
      Paint()..color = AppColors.tealLight,
    );
  }

  @override
  bool shouldRepaint(covariant _SafetyIllustrationPainter oldDelegate) =>
      oldDelegate.isDark != isDark;
}
