import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class BackgroundPatternWidget extends StatelessWidget {
  final Widget child;

  const BackgroundPatternWidget({
    Key? key,
    required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppTheme.lightTheme.scaffoldBackgroundColor,
            AppTheme.lightTheme.colorScheme.surface,
          ],
        ),
      ),
      child: Stack(
        children: [
          // Subtle traditional pattern overlay
          Positioned.fill(
            child: CustomPaint(
              painter: TraditionalPatternPainter(),
            ),
          ),

          // Main content
          child,
        ],
      ),
    );
  }
}

class TraditionalPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.03)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;

    // Draw subtle geometric pattern inspired by traditional Chinese designs
    final spacing = size.width * 0.15;

    for (double x = 0; x < size.width + spacing; x += spacing) {
      for (double y = 0; y < size.height + spacing; y += spacing) {
        // Draw small diamond shapes
        final path = Path();
        path.moveTo(x, y - 10);
        path.lineTo(x + 10, y);
        path.lineTo(x, y + 10);
        path.lineTo(x - 10, y);
        path.close();

        canvas.drawPath(path, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
