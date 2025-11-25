import 'package:flutter/material.dart';
import 'dart:math' as math;

/// MorphingShapes - 形状变换动画
///
/// 演示如何使用 CustomPainter 和动画创建形状变换效果。
///
/// 核心概念：
/// - CustomPainter: 自定义绘制
/// - Path: 定义形状路径
/// - Path.lerp: 路径插值
///
class MorphingShapes extends StatefulWidget {
  const MorphingShapes({super.key});

  @override
  State<MorphingShapes> createState() => _MorphingShapesState();
}

class _MorphingShapesState extends State<MorphingShapes>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 5000),
    );

    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedBuilder(
        animation: _animation,
        builder: (context, child) {
          return CustomPaint(
            size: const Size(200, 200),
            painter: ShapeMorphPainter(_animation.value),
          );
        },
      ),
    );
  }
}

/// 形状变换绘制器
class ShapeMorphPainter extends CustomPainter {
  final double progress;

  ShapeMorphPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.fill;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 * 0.8;

    // 从圆形变换到方形
    final path = Path();

    if (progress < 0.5) {
      // 圆形到多边形
      final sides = 8;
      final t = progress * 2;

      for (int i = 0; i <= sides; i++) {
        final angle = (i / sides) * 2 * math.pi;
        final x = center.dx + radius * math.cos(angle) * (1 - t * 0.3);
        final y = center.dy + radius * math.sin(angle) * (1 - t * 0.3);

        if (i == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
    } else {
      // 多边形到方形
      final t = (progress - 0.5) * 2;
      final squareSize = radius * 1.4;

      path.addRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: center,
            width: squareSize,
            height: squareSize,
          ),
          Radius.circular(20 * (1 - t)),
        ),
      );
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(ShapeMorphPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

/// SimpleShapeMorph - 简单形状变换
class SimpleShapeMorph extends StatefulWidget {
  const SimpleShapeMorph({super.key});

  @override
  State<SimpleShapeMorph> createState() => _SimpleShapeMorphState();
}

class _SimpleShapeMorphState extends State<SimpleShapeMorph>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final borderRadius = 100 * (1 - _controller.value);
          return Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.purple, Colors.pink],
              ),
              borderRadius: BorderRadius.circular(borderRadius),
            ),
          );
        },
      ),
    );
  }
}
