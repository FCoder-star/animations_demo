import 'package:flutter/material.dart';
import 'dart:math' as math;

/// RippleEffect - 涟漪效果
///
/// 演示如何创建点击涟漪扩散动画效果。
///
/// 核心概念：
/// - CustomPainter: 自定义绘制
/// - AnimationController: 动画控制
/// - 圆形扩散动画
///
/// 应用场景：
/// - 按钮点击反馈
/// - 交互提示
/// - 水波纹效果
/// - 雷达扫描
///

/// SimpleRipple - 简单涟漪效果
class SimpleRipple extends StatefulWidget {
  const SimpleRipple({super.key});

  @override
  State<SimpleRipple> createState() => _SimpleRippleState();
}

class _SimpleRippleState extends State<SimpleRipple>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  Offset? _tapPosition;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap(TapDownDetails details) {
    setState(() {
      _tapPosition = details.localPosition;
    });
    _controller.forward(from: 0.0);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          '点击任意位置产生涟漪',
          style: TextStyle(fontSize: 14, color: Colors.grey),
        ),
        const SizedBox(height: 16),
        GestureDetector(
          onTapDown: _handleTap,
          child: Container(
            height: 250,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.blue.shade100, Colors.blue.shade50],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return CustomPaint(
                  painter: RipplePainter(
                    progress: _controller.value,
                    center: _tapPosition,
                    color: Colors.blue,
                  ),
                  child: child,
                );
              },
              child: const Center(
                child: Text(
                  '点击这里',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.blue,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// RipplePainter - 涟漪绘制器
class RipplePainter extends CustomPainter {
  final double progress;
  final Offset? center;
  final Color color;

  RipplePainter({
    required this.progress,
    required this.center,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (center == null || progress == 0.0) return;

    final maxRadius = math.sqrt(size.width * size.width + size.height * size.height);
    final radius = maxRadius * progress;
    final opacity = (1.0 - progress) * 0.5;

    final paint = Paint()
      ..color = color.withOpacity(opacity)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center!, radius, paint);
  }

  @override
  bool shouldRepaint(RipplePainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.center != center;
  }
}

/// MultiRipple - 多重涟漪效果
class MultiRipple extends StatefulWidget {
  const MultiRipple({super.key});

  @override
  State<MultiRipple> createState() => _MultiRippleState();
}

class _MultiRippleState extends State<MultiRipple>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  Offset? _tapPosition;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap(TapDownDetails details) {
    setState(() {
      _tapPosition = details.localPosition;
    });
    _controller.forward(from: 0.0);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          '多重涟漪扩散',
          style: TextStyle(fontSize: 14, color: Colors.grey),
        ),
        const SizedBox(height: 16),
        GestureDetector(
          onTapDown: _handleTap,
          child: Container(
            height: 250,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.purple.shade100, Colors.purple.shade50],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return CustomPaint(
                  painter: MultiRipplePainter(
                    progress: _controller.value,
                    center: _tapPosition,
                    color: Colors.purple,
                    rippleCount: 3,
                  ),
                  child: child,
                );
              },
              child: const Center(
                child: Icon(
                  Icons.touch_app,
                  size: 48,
                  color: Colors.purple,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// MultiRipplePainter - 多重涟漪绘制器
class MultiRipplePainter extends CustomPainter {
  final double progress;
  final Offset? center;
  final Color color;
  final int rippleCount;

  MultiRipplePainter({
    required this.progress,
    required this.center,
    required this.color,
    this.rippleCount = 3,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (center == null || progress == 0.0) return;

    final maxRadius = math.sqrt(size.width * size.width + size.height * size.height);

    for (int i = 0; i < rippleCount; i++) {
      final delay = i / rippleCount;
      final rippleProgress = ((progress - delay) / (1.0 - delay)).clamp(0.0, 1.0);

      if (rippleProgress > 0.0) {
        final radius = maxRadius * rippleProgress;
        final opacity = (1.0 - rippleProgress) * 0.4;

        final paint = Paint()
          ..color = color.withOpacity(opacity)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3.0;

        canvas.drawCircle(center!, radius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(MultiRipplePainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.center != center;
  }
}

/// ContinuousRipple - 连续涟漪效果
class ContinuousRipple extends StatefulWidget {
  const ContinuousRipple({super.key});

  @override
  State<ContinuousRipple> createState() => _ContinuousRippleState();
}

class _ContinuousRippleState extends State<ContinuousRipple>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.teal.shade100, Colors.teal.shade50],
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return CustomPaint(
            painter: ContinuousRipplePainter(
              progress: _controller.value,
              color: Colors.teal,
            ),
            child: child,
          );
        },
        child: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.radar, size: 48, color: Colors.teal),
              SizedBox(height: 8),
              Text(
                '雷达扫描',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.teal,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ContinuousRipplePainter - 连续涟漪绘制器
class ContinuousRipplePainter extends CustomPainter {
  final double progress;
  final Color color;

  ContinuousRipplePainter({
    required this.progress,
    required this.color,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = math.min(size.width, size.height) / 2;

    for (int i = 0; i < 3; i++) {
      final delay = i * 0.33;
      final rippleProgress = ((progress - delay) % 1.0);
      final radius = maxRadius * rippleProgress;
      final opacity = (1.0 - rippleProgress) * 0.5;

      final paint = Paint()
        ..color = color.withOpacity(opacity)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0;

      canvas.drawCircle(center, radius, paint);
    }
  }

  @override
  bool shouldRepaint(ContinuousRipplePainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

/// InkRippleDemo - Ink涟漪效果演示
class InkRippleDemo extends StatelessWidget {
  const InkRippleDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'Material Design 涟漪效果',
          style: TextStyle(fontSize: 14, color: Colors.grey),
        ),
        const SizedBox(height: 16),
        Container(
          height: 360,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
          ),
          child: GridView.count(
            physics: NeverScrollableScrollPhysics(),
            crossAxisCount: 2,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            padding: const EdgeInsets.all(8),
            children: [
              _buildInkButton(
                'InkWell',
                Icons.touch_app,
                Colors.blue,
                () {},
              ),
              _buildInkButton(
                'Ink涟漪',
                Icons.water_drop,
                Colors.green,
                () {},
              ),
              _buildInkButton(
                '点击反馈',
                Icons.ads_click,
                Colors.orange,
                () {},
              ),
              _buildInkButton(
                '交互效果',
                Icons.gesture,
                Colors.purple,
                () {},
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInkButton(
    String label,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 32),
              const SizedBox(height: 8),
              Text(
                label,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
