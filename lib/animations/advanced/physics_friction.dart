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
  late Animation<double> _animation;

  // 预设的摩擦系数
  final List<FrictionPreset> _presets = [
    FrictionPreset('低摩擦 (冰面)', 0.015, 800.0),
    FrictionPreset('正常摩擦 (默认)', 0.05, 600.0),
    FrictionPreset('高摩擦 (粗糙)', 0.15, 400.0),
    FrictionPreset('极高摩擦 (泥地)', 0.3, 300.0),
  ];

  int _selectedPreset = 1;
  double _scrollPosition = 0.0;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    _animation = _controller;

    _animation.addListener(() {
      setState(() {
        _scrollPosition = _animation.value;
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
      0.0,
      preset.velocity,
    );

    _controller.reset();
    _controller.animateWith(simulation);
  }

  @override
  Widget build(BuildContext context) {
    final preset = _presets[_selectedPreset];

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // 滚动区域可视化
        Container(
          height: 150,
          margin: const EdgeInsets.symmetric(horizontal: 24),
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Stack(
            children: [
              // 背景刻度线
              ...List.generate(20, (index) {
                return Positioned(
                  left: index * 50.0 - (_scrollPosition % 50),
                  top: 0,
                  bottom: 0,
                  child: Container(
                    width: 2,
                    color: Colors.grey.shade300,
                  ),
                );
              }),
              // 指示器
              Center(
                child: Container(
                  width: 4,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        Text(
          '滚动距离: ${_scrollPosition.toStringAsFixed(1)}px',
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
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
              ),
              child: Text(
                _presets[index].name,
                style: const TextStyle(fontSize: 12),
              ),
            );
          }),
        ),

        const SizedBox(height: 16),

        ElevatedButton.icon(
          onPressed: _startScroll,
          icon: const Icon(Icons.play_arrow),
          label: const Text('开始滚动'),
        ),
      ],
    );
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
  late Animation<double> _animation;

  double _ballPosition = 0.0;
  double _drag = 0.1;
  double _velocity = 500.0;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _animation = _controller;

    _animation.addListener(() {
      setState(() {
        _ballPosition = _animation.value;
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
        const SizedBox(height: 24),

        // 投掷轨迹区域
        Container(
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
            border: Border.all(color: Colors.blue.shade200, width: 2),
          ),
          child: Stack(
            children: [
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
              // 球
              Positioned(
                left: 20 + _ballPosition.clamp(0.0, 280.0),
                top: 0,
                bottom: 0,
                child: Center(
                  child: Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      gradient: AppColors.gradientOrange,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.orange.withOpacity(0.5),
                          blurRadius: 12,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.sports_basketball,
                      color: Colors.white,
                      size: 24,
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

        ElevatedButton.icon(
          onPressed: _throwBall,
          icon: const Icon(Icons.sports_basketball),
          label: const Text('投掷'),
        ),
      ],
    );
  }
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
  late Animation<double> _animation;

  double _drag = 0.05;
  double _velocity = 500.0;
  double _rotation = 0.0;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _animation = _controller;

    _animation.addListener(() {
      setState(() {
        _rotation = _animation.value * 0.5; // 旋转效果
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
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // 动画展示区域
        AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(0, -_animation.value.clamp(0.0, 100.0)),
              child: Transform.rotate(
                angle: _rotation,
                child: child,
              ),
            );
          },
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              gradient: AppColors.gradientPurple,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.purple.withOpacity(0.5),
                  blurRadius: 20,
                  spreadRadius: 5,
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

        const SizedBox(height: 120),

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
                800.0,
                (value) => setState(() {
                  _velocity = value;
                  _startAnimation();
                }),
              ),
            ],
          ),
        ),

        const SizedBox(height: 16),

        Text(
          '位置: ${_animation.value.toStringAsFixed(1)}',
          style: const TextStyle(
            fontSize: 14,
            color: Colors.grey,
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
