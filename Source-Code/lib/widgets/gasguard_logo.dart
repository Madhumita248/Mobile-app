import 'package:material_ui/material_ui.dart';

import '../core/constants/app_constants.dart';
import '../theme/app_colors.dart';

/// Unique vector-rendered GasGuard emblem (protective shield + dual-tone flame).
///
/// Built with [CustomPainter] so it stays razor-sharp at any display density
/// across light and dark surfaces.
class GasGuardLogo extends StatelessWidget {
  const GasGuardLogo({
    super.key,
    this.size = 40,
    this.onDark = false,
  });

  /// Square width and height of the emblem in logical pixels.
  final double size;

  /// Set true when placed directly on a dark or navy surface (such as an AppBar).
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: '${AppConstants.appName} logo',
      image: true,
      child: SizedBox.square(
        dimension: size,
        child: CustomPaint(
          painter: _GasGuardLogoPainter(onDark: onDark),
        ),
      ),
    );
  }
}

/// Horizontal lockup pairing [GasGuardLogo] with the "GasGuard" wordmark.
class GasGuardLogoWordmark extends StatelessWidget {
  const GasGuardLogoWordmark({
    super.key,
    this.logoSize = 30,
    this.fontSize = 20,
    this.onDark = false,
  });

  final double logoSize;
  final double fontSize;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final textColor = onDark ? AppColors.white : AppColors.navy;
    final accentColor = onDark ? AppColors.tealLight : AppColors.teal;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        GasGuardLogo(size: logoSize, onDark: onDark),
        const SizedBox(width: AppConstants.spacingSm),
        RichText(
          text: TextSpan(
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
              color: textColor,
            ),
            children: [
              const TextSpan(text: 'Gas'),
              TextSpan(
                text: 'Guard',
                style: TextStyle(color: accentColor),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _GasGuardLogoPainter extends CustomPainter {
  const _GasGuardLogoPainter({required this.onDark});

  final bool onDark;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Rounded square backing badge
    final bgRect = RRect.fromRectAndRadius(
      Offset.zero & size,
      Radius.circular(w * 0.24),
    );
    final bgPaint = Paint()
      ..color = onDark ? AppColors.navyLight : AppColors.navy;
    canvas.drawRRect(bgRect, bgPaint);

    // Subtle crisp border ring when placed on navy/dark surfaces
    if (onDark) {
      final borderPaint = Paint()
        ..color = AppColors.tealLight.withValues(alpha: 0.45)
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.035;
      canvas.drawRRect(bgRect.deflate(w * 0.018), borderPaint);
    }

    // Protective outer shield path
    final shield = Path()
      ..moveTo(w * 0.50, h * 0.14)
      ..lineTo(w * 0.80, h * 0.25)
      ..lineTo(w * 0.77, h * 0.56)
      ..quadraticBezierTo(w * 0.73, h * 0.76, w * 0.50, h * 0.88)
      ..quadraticBezierTo(w * 0.27, h * 0.76, w * 0.23, h * 0.56)
      ..lineTo(w * 0.20, h * 0.25)
      ..close();

    final shieldFill = Paint()
      ..color = AppColors.white.withValues(alpha: 0.08);
    canvas.drawPath(shield, shieldFill);

    final shieldStroke = Paint()
      ..color = AppColors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.055
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(shield, shieldStroke);

    // Outer teal flame silhouette
    final outerFlame = Path()
      ..moveTo(w * 0.50, h * 0.28)
      ..cubicTo(w * 0.65, h * 0.42, w * 0.67, h * 0.57, w * 0.59, h * 0.67)
      ..quadraticBezierTo(w * 0.50, h * 0.76, w * 0.41, h * 0.67)
      ..cubicTo(w * 0.33, h * 0.57, w * 0.35, h * 0.42, w * 0.50, h * 0.28)
      ..close();
    canvas.drawPath(outerFlame, Paint()..color = AppColors.teal);

    // Inner safety-orange flame core
    final innerFlame = Path()
      ..moveTo(w * 0.50, h * 0.44)
      ..cubicTo(w * 0.58, h * 0.52, w * 0.59, h * 0.61, w * 0.545, h * 0.665)
      ..quadraticBezierTo(w * 0.50, h * 0.71, w * 0.455, h * 0.665)
      ..cubicTo(w * 0.41, h * 0.61, w * 0.42, h * 0.52, w * 0.50, h * 0.44)
      ..close();
    canvas.drawPath(innerFlame, Paint()..color = AppColors.orange);

    // White spark dot at core center
    canvas.drawCircle(
      Offset(w * 0.50, h * 0.605),
      w * 0.042,
      Paint()..color = AppColors.white,
    );
  }

  @override
  bool shouldRepaint(covariant _GasGuardLogoPainter oldDelegate) =>
      oldDelegate.onDark != onDark;
}
