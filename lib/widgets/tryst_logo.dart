import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../constants/app_colors.dart';

class TrystLogo extends StatelessWidget {
  final double size;

  const TrystLogo({super.key, this.size = 60});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size.w,
      height: size.w * 0.8,
      child: CustomPaint(
        painter: _TrystLogoPainter(),
      ),
    );
  }
}

class _TrystLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double w = size.width;
    final double h = size.height;

    final strokeWidth = w * 0.08;

    final leftPaint = Paint()
      ..color = AppColors.primaryDark
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final rightPaint = Paint()
      ..color = AppColors.primaryLight
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    // Left heart
    final leftHeart = Path();
    leftHeart.moveTo(w * 0.48, h * 0.85);
    leftHeart.cubicTo(
      w * 0.10, h * 0.55,
      w * 0.05, h * 0.15,
      w * 0.30, h * 0.10,
    );
    leftHeart.cubicTo(
      w * 0.42, h * 0.08,
      w * 0.48, h * 0.20,
      w * 0.48, h * 0.30,
    );

    // Right heart
    final rightHeart = Path();
    rightHeart.moveTo(w * 0.48, h * 0.85);
    rightHeart.cubicTo(
      w * 0.86, h * 0.55,
      w * 0.91, h * 0.15,
      w * 0.66, h * 0.10,
    );
    rightHeart.cubicTo(
      w * 0.54, h * 0.08,
      w * 0.48, h * 0.20,
      w * 0.48, h * 0.30,
    );

    canvas.drawPath(leftHeart, leftPaint);
    canvas.drawPath(rightHeart, rightPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}