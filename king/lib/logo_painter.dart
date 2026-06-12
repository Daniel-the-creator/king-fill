import 'dart:math';
import 'package:flutter/material.dart';

class KingFillLogo extends StatefulWidget {
  final double size;
  final bool animate;
  final bool showText;
  final double fontSize;

  const KingFillLogo({
    super.key,
    this.size = 80.0,
    this.animate = true,
    this.showText = true,
    this.fontSize = 24.0,
  });

  @override
  State<KingFillLogo> createState() => _KingFillLogoState();
}

class _KingFillLogoState extends State<KingFillLogo> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    );

    _animation = Tween<double>(begin: 0.0, end: 0.85).animate( // 0.85 represents about 85% full (matching the image needle angle)
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutBack,
      ),
    );

    if (widget.animate) {
      _controller.forward();
    } else {
      _controller.value = 1.0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget logoWidget = CustomPaint(
      size: Size(widget.size, widget.size),
      painter: _GaugePainter(
        animationValue: widget.animate ? _animation : const AlwaysStoppedAnimation(0.85),
      ),
    );

    if (!widget.showText) {
      return logoWidget;
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        logoWidget,
        const SizedBox(width: 12),
        Text(
          'King Fill',
          style: TextStyle(
            fontFamily: 'Outfit',
            fontWeight: FontWeight.w900,
            fontSize: widget.fontSize,
            color: const Color(0xFF0A1C2A), // Dark Navy
            letterSpacing: -0.5,
          ),
        ),
      ],
    );
  }
}

class _GaugePainter extends CustomPainter {
  final Listenable animationValue;

  _GaugePainter({required this.animationValue}) : super(repaint: animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Define colors
    const navyColor = Color(0xFF0A1C2A);
    const goldColor = Color(0xFFE2B034);
    const whiteColor = Colors.white;

    // Angles in Radians
    // The gauge starts at 155 degrees and ends at 25 degrees (clockwise from positive x-axis)
    // In Flutter, 0 is right, pi/2 is down, pi is left, 3pi/2 is up.
    // Let's draw from bottom-left to top-right.
    const startAngle = 145 * pi / 180;
    const sweepAngle = 250 * pi / 180; // Sweeps clockwise

    // 1. Draw the outer thick Navy arc
    final outerPaint = Paint()
      ..color = navyColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.08
      ..strokeCap = StrokeCap.round;
    
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius - outerPaint.strokeWidth / 2),
      startAngle,
      sweepAngle,
      false,
      outerPaint,
    );

    // 2. Draw the inner Gold arc (slightly offset inside)
    final goldRadius = radius - size.width * 0.08 - 2;
    final goldPaint = Paint()
      ..color = goldColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.03
      ..strokeCap = StrokeCap.square;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: goldRadius),
      startAngle,
      sweepAngle,
      false,
      goldPaint,
    );

    // 3. Draw tick marks along the gold arc
    final tickPaint = Paint()
      ..color = navyColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.015;

    final int tickCount = 18;
    for (int i = 0; i <= tickCount; i++) {
      final double progress = i / tickCount;
      final double angle = startAngle + (sweepAngle * progress);

      final double startR = goldRadius - (size.width * 0.02);
      // Make every 3rd tick slightly longer
      final double endR = goldRadius - (i % 3 == 0 ? size.width * 0.08 : size.width * 0.05);

      final startOffset = Offset(
        center.dx + startR * cos(angle),
        center.dy + startR * sin(angle),
      );
      final endOffset = Offset(
        center.dx + endR * cos(angle),
        center.dy + endR * sin(angle),
      );

      canvas.drawLine(startOffset, endOffset, tickPaint);
    }

    // 4. Draw labels '0' and 'F'
    // Draw '0' on the left
    const textStyle0 = TextStyle(
      color: navyColor,
      fontWeight: FontWeight.w900,
      fontSize: 13,
      fontFamily: 'Outfit',
    );
    final textPainter0 = TextPainter(
      text: const TextSpan(text: '0', style: textStyle0),
      textDirection: TextDirection.ltr,
    )..layout();
    
    // Position 0 near the start of the dial
    final double label0Angle = startAngle + (10 * pi / 180);
    final double labelR0 = goldRadius - size.width * 0.16;
    textPainter0.paint(
      canvas,
      Offset(
        center.dx + labelR0 * cos(label0Angle) - textPainter0.width / 2,
        center.dy + labelR0 * sin(label0Angle) - textPainter0.height / 2,
      ),
    );

    // Draw 'F' near the middle top in gold
    const textStyleF = TextStyle(
      color: goldColor,
      fontWeight: FontWeight.w900,
      fontSize: 16,
      fontFamily: 'Outfit',
    );
    final textPainterF = TextPainter(
      text: const TextSpan(text: 'F', style: textStyleF),
      textDirection: TextDirection.ltr,
    )..layout();

    final double labelFAngle = 270 * pi / 180; // straight up
    final double labelRF = goldRadius - size.width * 0.18;
    textPainterF.paint(
      canvas,
      Offset(
        center.dx + labelRF * cos(labelFAngle) - textPainterF.width / 2,
        center.dy + labelRF * sin(labelFAngle) - textPainterF.height / 2,
      ),
    );

    // 5. Draw the gas pump silhouette icon at the bottom center
    // We can draw a simple vector path for a gas pump
    final pumpPaint = Paint()
      ..color = navyColor
      ..style = PaintingStyle.fill;
    
    final pumpPath = Path();
    final pumpW = size.width * 0.18;
    final pumpH = size.width * 0.22;
    final pumpX = center.dx - pumpW / 2;
    final pumpY = center.dy + size.width * 0.12;

    // Body
    pumpPath.addRRect(RRect.fromRectAndRadius(
      Rect.fromLTWH(pumpX, pumpY, pumpW, pumpH),
      Radius.circular(size.width * 0.02),
    ));
    
    canvas.drawPath(pumpPath, pumpPaint);

    // Pump screen (inner rectangle)
    final screenPaint = Paint()
      ..color = whiteColor
      ..style = PaintingStyle.fill;
    canvas.drawRect(
      Rect.fromLTWH(pumpX + pumpW * 0.15, pumpY + pumpH * 0.15, pumpW * 0.7, pumpH * 0.3),
      screenPaint,
    );

    // Pump nozzle/hose (simple line/curve on right side)
    final hosePaint = Paint()
      ..color = navyColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.02
      ..strokeCap = StrokeCap.round;
    
    final hosePath = Path()
      ..moveTo(pumpX + pumpW, pumpY + pumpH * 0.4)
      ..cubicTo(
        pumpX + pumpW + pumpW * 0.3, pumpY + pumpH * 0.4,
        pumpX + pumpW + pumpW * 0.3, pumpY + pumpH * 0.9,
        pumpX + pumpW * 0.8, pumpY + pumpH * 0.8,
      );
    canvas.drawPath(hosePath, hosePaint);

    // Nozzle handle
    final nozzlePaint = Paint()
      ..color = navyColor
      ..style = PaintingStyle.fill;
    canvas.drawRect(
      Rect.fromLTWH(pumpX + pumpW * 0.9, pumpY + pumpH * 0.2, pumpW * 0.15, pumpH * 0.2),
      nozzlePaint,
    );

    // 6. Draw the Center Needle Pin
    final pinPaint = Paint()
      ..color = navyColor
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, size.width * 0.08, pinPaint);

    // 7. Draw the Needle (animated pointer)
    // Animation value goes from 0.0 (empty) to 1.0 (full)
    final double animVal = (animationValue as Animation<double>).value;
    final double needleAngle = startAngle + (sweepAngle * animVal);

    final needleLength = goldRadius + size.width * 0.03;
    final needlePaint = Paint()
      ..style = PaintingStyle.fill;

    // Needle shape is a polygon tapering from base to tip
    final needlePath = Path();
    final double baseWidth = size.width * 0.04;
    
    // Perpendicular angle for base thickness
    final perpAngle1 = needleAngle - pi / 2;
    final perpAngle2 = needleAngle + pi / 2;

    final tipOffset = Offset(
      center.dx + needleLength * cos(needleAngle),
      center.dy + needleLength * sin(needleAngle),
    );
    final base1 = Offset(
      center.dx + baseWidth * cos(perpAngle1),
      center.dy + baseWidth * sin(perpAngle1),
    );
    final base2 = Offset(
      center.dx + baseWidth * cos(perpAngle2),
      center.dy + baseWidth * sin(perpAngle2),
    );

    needlePath.moveTo(base1.dx, base1.dy);
    needlePath.lineTo(tipOffset.dx, tipOffset.dy);
    needlePath.lineTo(base2.dx, base2.dy);
    needlePath.close();

    // Fill needle with golden gradient
    needlePaint.shader = LinearGradient(
      colors: [goldColor, const Color(0xFFFFF1A8), goldColor],
      stops: const [0.0, 0.5, 1.0],
      begin: Alignment(cos(perpAngle1), sin(perpAngle1)),
      end: Alignment(cos(perpAngle2), sin(perpAngle2)),
    ).createShader(Rect.fromCircle(center: center, radius: baseWidth));

    canvas.drawPath(needlePath, needlePaint);

    // Small inner cap on pin for 3D effect
    final pinCapPaint = Paint()
      ..color = const Color(0xFF16324A)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, size.width * 0.04, pinCapPaint);
  }

  @override
  bool shouldRepaint(covariant _GaugePainter oldDelegate) => true;
}
