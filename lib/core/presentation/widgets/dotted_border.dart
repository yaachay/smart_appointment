import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class DottedBorder extends StatelessWidget {
  const DottedBorder({
    required this.child,
    super.key,
    this.color = Colors.black,
    this.strokeWidth = 1.2,
    this.dashPattern = const [5, 5],
    this.borderRadius = BorderRadius.zero,
    this.padding = const EdgeInsets.all(8),
    this.strokeCap = StrokeCap.round,
  }) : assert(strokeWidth > 0),
       assert(dashPattern.length > 0);

  final Widget child;
  final Color color;
  final double strokeWidth;
  final List<double> dashPattern;
  final BorderRadius borderRadius;
  final EdgeInsetsGeometry padding;
  final StrokeCap strokeCap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: CustomPaint(
        painter: _DottedBorderPainter(
          color: color,
          strokeWidth: strokeWidth,
          dashPattern: dashPattern,
          borderRadius: borderRadius,
          strokeCap: strokeCap,
        ),
        child: child,
      ),
    );
  }
}

class _DottedBorderPainter extends CustomPainter {
  const _DottedBorderPainter({
    required this.color,
    required this.strokeWidth,
    required this.dashPattern,
    required this.borderRadius,
    required this.strokeCap,
  });

  final Color color;
  final double strokeWidth;
  final List<double> dashPattern;
  final BorderRadius borderRadius;
  final StrokeCap strokeCap;

  @override
  void paint(Canvas canvas, Size size) {
    if (!strokeWidth.isFinite || strokeWidth <= 0) {
      throw ArgumentError.value(strokeWidth, 'strokeWidth');
    }
    if (dashPattern.isEmpty ||
        dashPattern.any((length) => !length.isFinite || length <= 0)) {
      throw ArgumentError.value(dashPattern, 'dashPattern');
    }
    if (size.width <= strokeWidth || size.height <= strokeWidth) return;

    final rect = Rect.fromLTWH(
      strokeWidth / 2,
      strokeWidth / 2,
      size.width - strokeWidth,
      size.height - strokeWidth,
    );
    final path = Path()..addRRect(borderRadius.toRRect(rect));
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = strokeCap;
    final pattern = dashPattern.length.isEven
        ? dashPattern
        : [...dashPattern, ...dashPattern];
    final dashedPath = Path();

    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      var patternIndex = 0;
      while (distance < metric.length) {
        final segmentLength = pattern[patternIndex % pattern.length];
        final end = (distance + segmentLength)
            .clamp(0.0, metric.length)
            .toDouble();
        if (patternIndex.isEven) {
          dashedPath.addPath(metric.extractPath(distance, end), Offset.zero);
        }
        distance = end;
        patternIndex++;
      }
    }

    canvas.drawPath(dashedPath, paint);
  }

  @override
  bool shouldRepaint(covariant _DottedBorderPainter oldDelegate) {
    return color != oldDelegate.color ||
        strokeWidth != oldDelegate.strokeWidth ||
        !listEquals(dashPattern, oldDelegate.dashPattern) ||
        borderRadius != oldDelegate.borderRadius ||
        strokeCap != oldDelegate.strokeCap;
  }
}
