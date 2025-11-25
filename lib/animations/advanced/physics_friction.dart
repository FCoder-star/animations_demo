import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import '../../core/constants/app_colors.dart';

/// PhysicsFriction - 摩擦物理动画
///
/// 演示如何使用 FrictionSimulation 创建基于摩擦的减速动画效果。
///
/// 核心概念：
/// - FrictionSimulation: 摩擦力模拟
/// - drag: 阻力系数（越大减速越快）
/// - velocity: 初始速度
///
/// 应用场景：
/// - 滚动视图的惯性滚动
/// - 投掷物体的减速效果
/// - 手势滑动后的自然停止
///
class PhysicsFrictionAnimation extends StatefulWidget {
  final Widget child;
  final double drag;
  final double initialVelocity;
  final VoidCallback? onComplete;

  const PhysicsFrictionAnimation({
    super.key,
    required this.child,
    this.drag = 0.05,
    this.initialVelocity = 1.0,
    this.onComplete,
  });

  @override
  State<PhysicsFrictionAnimation> createState() => _PhysicsFrictionAnimationState();
}

class _PhysicsFrictionAnimationState extends State<PhysicsFrictionAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _animation = _controller;
    _startFrictionAnimation();
  }

  void _startFrictionAnimation() {
    // 创建摩擦模拟：从0位置开始，带有初始速度
    final simulation = FrictionSimulation(
      widget.drag,              // 阻力系数
      0.0,                      // 起始位置
      widget.initialVelocity,   // 初始速度
    );

    // 使用物理模拟驱动动画
    _controller.animateWith(simulation).then((_) {
      widget.onComplete?.call();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void replay() {
    _controller.reset();
    _startFrictionAnimation();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(_animation.value, 0),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

/// FrictionScrollDemo - 摩擦滚动演示
class FrictionScrollDemo extends StatefulWidget {
  const FrictionScrollDemo({super.key});

  @override
  State<FrictionScrollDemo> createState() => _FrictionScrollDemoState();
}

class _FrictionScrollDemoState extends State<FrictionScrollDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  // 预设的摩擦系数
  final List<FrictionPreset> _presets = [
    FrictionPreset('低摩擦 (冰面)', 0.015, 2000.0),
    FrictionPreset('正常摩擦 (默认)', 0.05, 1500.0),
    FrictionPreset('高摩擦 (粗糙)', 0.15, 1000.0),
    FrictionPreset('极高摩擦 (泥地)', 0.3, 800.0),
  ];

  int _selectedPreset = 1;
  double _scrollPosition = 0.0;
  double _previousPosition = 0.0;
  double _currentVelocity = 0.0;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController.unbounded(
      vsync: this,
    );

    _controller.addListener(() {
      setState(() {
        _previousPosition = _scrollPosition;
        _scrollPosition = _controller.value;
        // 计算当前速度（像素/秒）
        _currentVelocity = (_scrollPosition - _previousPosition).abs() * 60;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _startScroll() {
    final preset = _presets[_selectedPreset];

    final simulation = FrictionSimulation(
      preset.drag,
      _scrollPosition, // 从当前位置开始
      preset.velocity, // 初始速度（像素/秒）
    );

    _controller.animateWith(simulation);
  }

  @override
  Widget build(BuildContext context) {
    final preset = _presets[_selectedPreset];
    final isAnimating = _controller.isAnimating;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // 滚动区域可视化
        Container(
          height: 180,
          margin: const EdgeInsets.symmetric(horizontal: 24),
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
            border: Border.all(color: Colors.blue.shade300, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.blue.withOpacity(0.2),
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ],
          ),
          clipBehavior: Clip.hardEdge,
          child: Stack(
            children: [
              // 移动的背景条纹
              Positioned.fill(
                child: CustomPaint(
                  painter: _ScrollPatternPainter(_scrollPosition),
                ),
              ),
              // 中心指示器
              Center(
                child: Container(
                  width: 6,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.red,
                    borderRadius: BorderRadius.circular(3),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.red.withOpacity(0.5),
                        blurRadius: 8,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                ),
              ),
              // 动画状态指示器
              if (isAnimating)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.play_arrow, color: Colors.white, size: 16),
                        SizedBox(width: 4),
                        Text(
                          '滚动中...',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        // 数据显示
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildDataCard(
              '滚动距离',
              '${_scrollPosition.toStringAsFixed(0)} px',
              Icons.straighten,
              Colors.blue,
            ),
            const SizedBox(width: 12),
            _buildDataCard(
              '当前速度',
              '${_currentVelocity.toStringAsFixed(0)}',
              Icons.speed,
              Colors.orange,
            ),
          ],
        ),

        const SizedBox(height: 24),

        Text(
          preset.name,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '阻力: ${preset.drag} | 初速度: ${preset.velocity}',
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),

        const SizedBox(height: 16),

        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: List.generate(_presets.length, (index) {
            return ElevatedButton(
              onPressed: () {
                setState(() {
                  _selectedPreset = index;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _selectedPreset == index ? Colors.blue : null,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              ),
              child: Text(
                _presets[index].name,
                style: const TextStyle(fontSize: 11),
              ),
            );
          }),
        ),

        const SizedBox(height: 16),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              onPressed: _startScroll,
              icon: const Icon(Icons.play_arrow),
              label: const Text('开始滚动'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton.icon(
              onPressed: () {
                _controller.stop();
                setState(() {
                  _scrollPosition = 0.0;
                });
              },
              icon: const Icon(Icons.refresh),
              label: const Text('重置'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildDataCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3), width: 2),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey.shade700,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

// 自定义绘制滚动条纹
class _ScrollPatternPainter extends CustomPainter {
  final double offset;

  _ScrollPatternPainter(this.offset);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill;

    const itemWidth = 80.0;

    // 计算可见范围内的条纹索引
    final visibleStart = offset - itemWidth;
    final visibleEnd = offset + size.width + itemWidth;
    final startIndex = (visibleStart / itemWidth).floor();
    final endIndex = (visibleEnd / itemWidth).ceil();

    for (int i = startIndex; i <= endIndex; i++) {
      // 计算条纹在 canvas 上的位置（相对于容器左边缘）
      final x = i * itemWidth - offset;

      // 交替颜色
      paint.color = i.isEven
          ? Colors.white.withOpacity(0.3)
          : Colors.blue.withOpacity(0.1);

      canvas.drawRect(
        Rect.fromLTWH(x, 0, itemWidth, size.height),
        paint,
      );

      // 绘制分隔线
      paint.color = Colors.blue.withOpacity(0.3);
      paint.strokeWidth = 2;
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        paint,
      );

      // 绘制数字标记
      final textSpan = TextSpan(
        text: '${(i * itemWidth).toInt()}',
        style: TextStyle(
          color: Colors.blue.shade700,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      );

      final textPainter = TextPainter(
        text: textSpan,
        textDirection: TextDirection.ltr,
      );

      textPainter.layout();

      // 只在可见区域内绘制文字
      if (x >= -itemWidth && x <= size.width) {
        textPainter.paint(
          canvas,
          Offset(x + 10, size.height / 2 - textPainter.height / 2),
        );
      }
    }
  }

  @override
  bool shouldRepaint(_ScrollPatternPainter oldDelegate) {
    return oldDelegate.offset != offset;
  }
}

/// ThrowingBallDemo - 投掷球演示
class ThrowingBallDemo extends StatefulWidget {
  const ThrowingBallDemo({super.key});

  @override
  State<ThrowingBallDemo> createState() => _ThrowingBallDemoState();
}

class _ThrowingBallDemoState extends State<ThrowingBallDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  double _ballPosition = 0.0;
  double _drag = 0.1;
  double _velocity = 500.0;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController.unbounded(
      vsync: this,
    );

    _controller.addListener(() {
      setState(() {
        _ballPosition = _controller.value;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _throwBall() {
    final simulation = FrictionSimulation(
      _drag,
      0.0,
      _velocity,
    );

    _controller.reset();
    setState(() {
      _ballPosition = 0.0;
    });
    _controller.animateWith(simulation);
  }

  @override
  Widget build(BuildContext context) {
    final isAnimating = _controller.isAnimating;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          '水平投掷球',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),

        // 距离显示
        LayoutBuilder(
          builder: (context, constraints) {
            final containerWidth = constraints.maxWidth > 0
                ? constraints.maxWidth
                : MediaQuery.of(context).size.width - 48;
            final maxVisibleDistance = containerWidth - 90.0;
            final isBeyondEdge = _ballPosition > maxVisibleDistance;

            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.orange.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange.withOpacity(0.3), width: 2),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.straighten, color: Colors.orange, size: 20),
                  const SizedBox(width: 8),
                  Text(
                    '投掷距离: ${_ballPosition.toStringAsFixed(0)} px',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),
                  if (isBeyondEdge) ...[
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        '超出显示',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        ),

        const SizedBox(height: 16),

        // 投掷轨迹区域
        LayoutBuilder(
          builder: (context, constraints) {
            // 动态计算容器宽度
            final containerWidth = constraints.maxWidth > 0
                ? constraints.maxWidth
                : MediaQuery.of(context).size.width - 48;
            final maxVisibleDistance = containerWidth - 90.0; // 减去起点和球的宽度
            final displayPosition = _ballPosition.clamp(0.0, maxVisibleDistance);
            final isBeyondEdge = _ballPosition > maxVisibleDistance;

            return Container(
              height: 120,
              margin: const EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.blue.shade50,
                    Colors.blue.shade100,
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isBeyondEdge ? Colors.red.shade300 : Colors.blue.shade200,
                  width: isBeyondEdge ? 3 : 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: (isBeyondEdge ? Colors.red : Colors.blue).withOpacity(0.2),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: Stack(
                clipBehavior: Clip.none, // 允许溢出，但我们会控制位置
                children: [
                  // 背景网格
                  CustomPaint(
                    size: Size.infinite,
                    painter: _GridPainter(),
                  ),
                  // 起点标记
                  const Positioned(
                    left: 20,
                    top: 0,
                    bottom: 0,
                    child: Center(
                      child: Icon(
                        Icons.flag,
                        color: Colors.green,
                        size: 32,
                      ),
                    ),
                  ),
                  // 边界警告线（当球超出时显示）
                  if (isBeyondEdge)
                    Positioned(
                      right: 0,
                      top: 0,
                      bottom: 0,
                      child: Container(
                        width: 4,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.red.withOpacity(0.3),
                              Colors.red,
                              Colors.red.withOpacity(0.3),
                            ],
                          ),
                        ),
                      ),
                    ),
                  // 球
                  Positioned(
                    left: 20 + displayPosition,
                    top: 0,
                    bottom: 0,
                    child: Center(
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          // 外圈脉冲效果（当超出时）
                          if (isBeyondEdge && isAnimating)
                            Container(
                              width: 70,
                              height: 70,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.red.withOpacity(0.5),
                                  width: 3,
                                ),
                              ),
                            ),
                          // 球本体
                          Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              gradient: isBeyondEdge
                                  ? LinearGradient(
                                      colors: [Colors.red.shade400, Colors.red.shade700],
                                    )
                                  : AppColors.gradientOrange,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: (isBeyondEdge ? Colors.red : Colors.orange)
                                      .withOpacity(isAnimating ? 0.8 : 0.5),
                                  blurRadius: isAnimating ? 20 : 12,
                                  spreadRadius: isAnimating ? 5 : 2,
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.sports_basketball,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                          // 箭头指示（当超出右边界时）
                          if (isBeyondEdge)
                            Positioned(
                              right: -15,
                              child: Icon(
                                Icons.arrow_forward,
                                color: Colors.red,
                                size: 20,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  // 动画状态指示器
                  if (isAnimating)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.green.withOpacity(0.9),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.play_arrow, color: Colors.white, size: 16),
                            SizedBox(width: 4),
                            Text(
                              '投掷中...',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        ),

        const SizedBox(height: 24),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('阻力系数', style: TextStyle(fontSize: 14)),
                  Text(
                    _drag.toStringAsFixed(2),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Slider(
                value: _drag,
                min: 0.01,
                max: 0.5,
                onChanged: (value) {
                  setState(() {
                    _drag = value;
                  });
                },
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('初始速度', style: TextStyle(fontSize: 14)),
                  Text(
                    _velocity.toStringAsFixed(0),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Slider(
                value: _velocity,
                min: 100.0,
                max: 1000.0,
                onChanged: (value) {
                  setState(() {
                    _velocity = value;
                  });
                },
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              onPressed: _throwBall,
              icon: const Icon(Icons.sports_basketball),
              label: const Text('投掷'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
              ),
            ),
            const SizedBox(width: 12),
            ElevatedButton.icon(
              onPressed: () {
                _controller.stop();
                setState(() {
                  _ballPosition = 0.0;
                });
              },
              icon: const Icon(Icons.refresh),
              label: const Text('重置'),
            ),
          ],
        ),
      ],
    );
  }
}

// 背景网格绘制
class _GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blue.withOpacity(0.1)
      ..strokeWidth = 1;

    // 绘制垂直线
    for (double x = 0; x < size.width; x += 50) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        paint,
      );
    }

    // 绘制水平线
    for (double y = 0; y < size.height; y += 30) {
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

/// CustomFrictionDemo - 自定义摩擦参数演示
class CustomFrictionDemo extends StatefulWidget {
  const CustomFrictionDemo({super.key});

  @override
  State<CustomFrictionDemo> createState() => _CustomFrictionDemoState();
}

class _CustomFrictionDemoState extends State<CustomFrictionDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  double _drag = 0.05;
  double _velocity = 500.0;
  double _position = 0.0;
  double _rotation = 0.0;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController.unbounded(
      vsync: this,
    );

    _controller.addListener(() {
      setState(() {
        _position = _controller.value;
        _rotation = _controller.value * 0.01; // 旋转效果
      });
    });

    _startAnimation();
  }

  void _startAnimation() {
    final simulation = FrictionSimulation(
      _drag,
      0.0,
      _velocity,
    );

    _controller.reset();
    setState(() {
      _position = 0.0;
      _rotation = 0.0;
    });
    _controller.animateWith(simulation);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isAnimating = _controller.isAnimating;
    final clampedPosition = _position.clamp(0.0, 150.0);

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          '火箭上升并减速',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 16),

        // 距离显示
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.purple.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.purple.withOpacity(0.3), width: 2),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.height, color: Colors.purple, size: 20),
              const SizedBox(width: 8),
              Text(
                '上升高度: ${_position.toStringAsFixed(0)} px',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.purple,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // 动画展示区域
        SizedBox(
          height: 200,
          child: Stack(
            alignment: Alignment.bottomCenter,
            children: [
              // 背景轨迹线
              Positioned(
                bottom: 0,
                child: Container(
                  width: 2,
                  height: 180,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.purple.withOpacity(0.3),
                        Colors.purple.withOpacity(0.1),
                      ],
                    ),
                  ),
                ),
              ),
              // 地面标记
              Positioned(
                bottom: 0,
                child: Container(
                  width: 100,
                  height: 8,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade400,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              // 火箭
              Positioned(
                bottom: clampedPosition,
                child: Transform.rotate(
                  angle: _rotation,
                  child: Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      gradient: AppColors.gradientPurple,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.purple.withOpacity(isAnimating ? 0.8 : 0.5),
                          blurRadius: isAnimating ? 25 : 20,
                          spreadRadius: isAnimating ? 8 : 5,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.rocket_launch,
                      color: Colors.white,
                      size: 40,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            children: [
              _buildSlider(
                '阻力系数 (Drag)',
                _drag,
                0.01,
                0.3,
                (value) => setState(() {
                  _drag = value;
                  _startAnimation();
                }),
              ),
              const SizedBox(height: 8),
              _buildSlider(
                '初始速度 (Velocity)',
                _velocity,
                100.0,
                1000.0,
                (value) => setState(() {
                  _velocity = value;
                  _startAnimation();
                }),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        ElevatedButton.icon(
          onPressed: _startAnimation,
          icon: const Icon(Icons.play_arrow),
          label: const Text('重新发射'),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.purple,
            foregroundColor: Colors.white,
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
              value.toStringAsFixed(2),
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

/// 摩擦预设数据模型
class FrictionPreset {
  final String name;
  final double drag;
  final double velocity;

  FrictionPreset(this.name, this.drag, this.velocity);
}
