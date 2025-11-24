import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../core/constants/app_colors.dart';

/// CustomPainterWave - 波浪动画
///
/// 演示如何使用 CustomPainter 和动画创建流动的波浪效果。
///
/// 核心概念：
/// - CustomPainter: 自定义绘制
/// - 正弦函数: 创建波浪形状
/// - 相位偏移: 实现波浪流动
///
/// 应用场景：
/// - 加载动画
/// - 水波效果
/// - 音乐可视化
/// - 背景装饰
///
class WaveAnimation extends StatefulWidget {
  final double height;
  final Color color;
  final double frequency;
  final double amplitude;

  const WaveAnimation({
    super.key,
    this.height = 200,
    this.color = Colors.blue,
    this.frequency = 1.0,
    this.amplitude = 20.0,
  });

  @override
  State<WaveAnimation> createState() => _WaveAnimationState();
}

class _WaveAnimationState extends State<WaveAnimation>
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
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return CustomPaint(
          size: Size(double.infinity, widget.height),
          painter: WavePainter(
            phase: _controller.value * 2 * math.pi,
            color: widget.color,
            frequency: widget.frequency,
            amplitude: widget.amplitude,
          ),
        );
      },
    );
  }
}

/// 波浪绘制器
class WavePainter extends CustomPainter {
  final double phase;
  final Color color;
  final double frequency;
  final double amplitude;

  WavePainter({
    required this.phase,
    required this.color,
    required this.frequency,
    required this.amplitude,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, size.height);

    // 绘制波浪曲线
    for (double x = 0; x <= size.width; x++) {
      final y = size.height / 2 +
          amplitude * math.sin((x / size.width) * 2 * math.pi * frequency + phase);
      path.lineTo(x, y);
    }

    path.lineTo(size.width, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(WavePainter oldDelegate) {
    return oldDelegate.phase != phase;
  }
}

/// SimpleWaveDemo - 简单波浪演示
class SimpleWaveDemo extends StatelessWidget {
  const SimpleWaveDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            const Positioned.fill(
              child: WaveAnimation(
                height: 200,
                color: Colors.blue,
                frequency: 2.0,
                amplitude: 15.0,
              ),
            ),
            Center(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  '简单波浪效果',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// MultiWaveDemo - 多层波浪演示
class MultiWaveDemo extends StatefulWidget {
  const MultiWaveDemo({super.key});

  @override
  State<MultiWaveDemo> createState() => _MultiWaveDemoState();
}

class _MultiWaveDemoState extends State<MultiWaveDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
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
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.blue.shade50,
            Colors.blue.shade100,
          ],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // 第三层波浪（最慢、最深）
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return CustomPaint(
                    painter: WavePainter(
                      phase: _controller.value * 2 * math.pi * 0.5,
                      color: Colors.blue.shade700.withOpacity(0.3),
                      frequency: 1.5,
                      amplitude: 25.0,
                    ),
                  );
                },
              ),
            ),
            // 第二层波浪（中速）
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return CustomPaint(
                    painter: WavePainter(
                      phase: _controller.value * 2 * math.pi * 0.8,
                      color: Colors.blue.shade500.withOpacity(0.4),
                      frequency: 2.0,
                      amplitude: 20.0,
                    ),
                  );
                },
              ),
            ),
            // 第一层波浪（最快、最浅）
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return CustomPaint(
                    painter: WavePainter(
                      phase: _controller.value * 2 * math.pi,
                      color: Colors.blue.shade300.withOpacity(0.5),
                      frequency: 2.5,
                      amplitude: 15.0,
                    ),
                  );
                },
              ),
            ),
            Center(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.water,
                      size: 40,
                      color: Colors.blue,
                    ),
                    SizedBox(height: 8),
                    Text(
                      '多层波浪叠加',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// InteractiveWaveDemo - 交互式波浪演示
class InteractiveWaveDemo extends StatefulWidget {
  const InteractiveWaveDemo({super.key});

  @override
  State<InteractiveWaveDemo> createState() => _InteractiveWaveDemoState();
}

class _InteractiveWaveDemoState extends State<InteractiveWaveDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  double _frequency = 2.0;
  double _amplitude = 20.0;
  double _speed = 1.0;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: (2000 / _speed).round()),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _updateSpeed() {
    _controller.duration = Duration(milliseconds: (2000 / _speed).round());
    _controller.repeat();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 200,
          margin: const EdgeInsets.symmetric(horizontal: 24),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(16),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return CustomPaint(
                  painter: WavePainter(
                    phase: _controller.value * 2 * math.pi,
                    color: Colors.purple,
                    frequency: _frequency,
                    amplitude: _amplitude,
                  ),
                );
              },
            ),
          ),
        ),

        const SizedBox(height: 24),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            children: [
              _buildSlider(
                '频率 (Frequency)',
                _frequency,
                0.5,
                5.0,
                (value) {
                  setState(() {
                    _frequency = value;
                  });
                },
              ),
              const SizedBox(height: 8),
              _buildSlider(
                '振幅 (Amplitude)',
                _amplitude,
                5.0,
                50.0,
                (value) {
                  setState(() {
                    _amplitude = value;
                  });
                },
              ),
              const SizedBox(height: 8),
              _buildSlider(
                '速度 (Speed)',
                _speed,
                0.1,
                3.0,
                (value) {
                  setState(() {
                    _speed = value;
                    _updateSpeed();
                  });
                },
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSlider(
    String label,
    double value,
    double min,
    double max,
    ValueChanged<double> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: const TextStyle(fontSize: 14)),
            Text(
              value.toStringAsFixed(1),
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        Slider(
          value: value,
          min: min,
          max: max,
          onChanged: onChanged,
        ),
      ],
    );
  }
}

/// CircularWaveDemo - 圆形扩散波浪
class CircularWaveDemo extends StatefulWidget {
  const CircularWaveDemo({super.key});

  @override
  State<CircularWaveDemo> createState() => _CircularWaveDemoState();
}

class _CircularWaveDemoState extends State<CircularWaveDemo>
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
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return CustomPaint(
              size: const Size(200, 200),
              painter: CircularWavePainter(_controller.value),
            );
          },
        ),
      ),
    );
  }
}

/// 圆形波浪绘制器
class CircularWavePainter extends CustomPainter {
  final double progress;

  CircularWavePainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = size.width / 2;

    // 绘制3个扩散的圆形波浪
    for (int i = 0; i < 3; i++) {
      final offset = i * 0.33;
      final waveProgress = (progress + offset) % 1.0;
      final radius = maxRadius * waveProgress;
      final opacity = (1.0 - waveProgress) * 0.6;

      final paint = Paint()
        ..color = AppColors.primary.withOpacity(opacity)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.0;

      canvas.drawCircle(center, radius, paint);
    }

    // 绘制中心圆
    final centerPaint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, 20, centerPaint);

    // 绘制中心图标
    const icon = Icons.circle;
    final textPainter = TextPainter(
      text: TextSpan(
        text: String.fromCharCode(icon.codePoint),
        style: TextStyle(
          fontSize: 24,
          fontFamily: icon.fontFamily,
          color: Colors.white,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        center.dx - textPainter.width / 2,
        center.dy - textPainter.height / 2,
      ),
    );
  }

  @override
  bool shouldRepaint(CircularWavePainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}

/// LoadingWaveDemo - 加载波浪效果
class LoadingWaveDemo extends StatefulWidget {
  const LoadingWaveDemo({super.key});

  @override
  State<LoadingWaveDemo> createState() => _LoadingWaveDemoState();
}

class _LoadingWaveDemoState extends State<LoadingWaveDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  double _loadingProgress = 0.5;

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
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.grey.shade200,
          ),
          child: ClipOval(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return CustomPaint(
                  painter: LoadingWavePainter(
                    phase: _controller.value * 2 * math.pi,
                    progress: _loadingProgress,
                  ),
                );
              },
            ),
          ),
        ),

        const SizedBox(height: 24),

        Text(
          '${(_loadingProgress * 100).toInt()}%',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),

        const SizedBox(height: 16),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Slider(
            value: _loadingProgress,
            min: 0.0,
            max: 1.0,
            onChanged: (value) {
              setState(() {
                _loadingProgress = value;
              });
            },
          ),
        ),
      ],
    );
  }
}

/// 加载波浪绘制器
class LoadingWavePainter extends CustomPainter {
  final double phase;
  final double progress;

  LoadingWavePainter({
    required this.phase,
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.fill;

    final waveHeight = size.height * (1 - progress);
    final path = Path();
    path.moveTo(0, size.height);

    // 绘制波浪
    for (double x = 0; x <= size.width; x++) {
      final y = waveHeight +
          15 * math.sin((x / size.width) * 4 * math.pi + phase);
      path.lineTo(x, y);
    }

    path.lineTo(size.width, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(LoadingWavePainter oldDelegate) {
    return oldDelegate.phase != phase || oldDelegate.progress != progress;
  }
}
