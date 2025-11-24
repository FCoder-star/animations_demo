import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import '../../core/constants/app_colors.dart';

/// PhysicsSpring - 弹簧物理动画
///
/// 演示如何使用 SpringSimulation 创建基于物理的弹簧动画效果。
///
/// 核心概念：
/// - SpringSimulation: 弹簧物理模拟
/// - SpringDescription: 弹簧参数（质量、刚度、阻尼）
/// - animateWith: 使用物理模拟驱动动画
///
/// 参数说明：
/// - mass: 质量，越大惯性越大
/// - stiffness: 刚度，越大弹跳越快
/// - damping: 阻尼，越大衰减越快
///
class PhysicsSpringAnimation extends StatefulWidget {
  final Widget child;
  final Duration? duration;
  final double mass;
  final double stiffness;
  final double damping;

  const PhysicsSpringAnimation({
    super.key,
    required this.child,
    this.duration,
    this.mass = 1.0,
    this.stiffness = 100.0,
    this.damping = 10.0,
  });

  @override
  State<PhysicsSpringAnimation> createState() => _PhysicsSpringAnimationState();
}

class _PhysicsSpringAnimationState extends State<PhysicsSpringAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      // 物理模拟不需要固定时长，但需要设置一个上限
      duration: widget.duration ?? const Duration(seconds: 2),
    );

    _animation = _controller;
    _startSpringAnimation();
  }

  void _startSpringAnimation() {
    // 创建弹簧描述
    final spring = SpringDescription(
      mass: widget.mass,
      stiffness: widget.stiffness,
      damping: widget.damping,
    );

    // 创建弹簧模拟：从0到1
    final simulation = SpringSimulation(
      spring,
      0.0,  // 起始位置
      1.0,  // 结束位置
      0.0,  // 初始速度
    );

    // 使用物理模拟驱动动画
    _controller.animateWith(simulation);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void replay() {
    _controller.reset();
    _startSpringAnimation();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.scale(
          scale: _animation.value,
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

/// SpringBounceDemo - 弹簧弹跳演示
class SpringBounceDemo extends StatefulWidget {
  const SpringBounceDemo({super.key});

  @override
  State<SpringBounceDemo> createState() => _SpringBounceDemoState();
}

class _SpringBounceDemoState extends State<SpringBounceDemo> {
  final GlobalKey<_PhysicsSpringAnimationState> _animationKey = GlobalKey();

  // 预设的弹簧参数
  final List<SpringPreset> _presets = [
    SpringPreset('轻微弹跳', 1.0, 100.0, 15.0),
    SpringPreset('明显弹跳', 1.0, 300.0, 10.0),
    SpringPreset('无弹跳', 1.0, 100.0, 20.0),
    SpringPreset('果冻效果', 1.0, 50.0, 5.0),
  ];

  int _selectedPreset = 0;

  @override
  Widget build(BuildContext context) {
    final preset = _presets[_selectedPreset];

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        PhysicsSpringAnimation(
          key: _animationKey,
          mass: preset.mass,
          stiffness: preset.stiffness,
          damping: preset.damping,
          child: Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              gradient: AppColors.gradientBlue,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.blue.withOpacity(0.5),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: const Icon(
              Icons.sports_basketball,
              size: 50,
              color: Colors.white,
            ),
          ),
        ),

        const SizedBox(height: 32),

        Text(
          preset.name,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          '质量: ${preset.mass} | 刚度: ${preset.stiffness} | 阻尼: ${preset.damping}',
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey.shade600,
          ),
        ),

        const SizedBox(height: 24),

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
                backgroundColor:
                    _selectedPreset == index ? Colors.blue : null,
              ),
              child: Text(_presets[index].name),
            );
          }),
        ),

        const SizedBox(height: 16),

        ElevatedButton.icon(
          onPressed: () => _animationKey.currentState?.replay(),
          icon: const Icon(Icons.replay),
          label: const Text('重新播放'),
        ),
      ],
    );
  }
}

/// DraggableSpringDemo - 可拖拽的弹簧动画
class DraggableSpringDemo extends StatefulWidget {
  const DraggableSpringDemo({super.key});

  @override
  State<DraggableSpringDemo> createState() => _DraggableSpringDemoState();
}

class _DraggableSpringDemoState extends State<DraggableSpringDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  Offset _offset = Offset.zero;
  Offset _startOffset = Offset.zero;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    );

    _animation = Tween<Offset>(
      begin: Offset.zero,
      end: Offset.zero,
    ).animate(_controller);

    _animation.addListener(() {
      setState(() {
        _offset = _animation.value;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onPanStart(DragStartDetails details) {
    _controller.stop();
    _startOffset = _offset;
  }

  void _onPanUpdate(DragUpdateDetails details) {
    setState(() {
      _offset = _startOffset + details.localPosition - details.localPosition +
                Offset(details.localPosition.dx, details.localPosition.dy);
    });
  }

  void _onPanEnd(DragEndDetails details) {
    // 使用弹簧模拟回弹到中心
    final spring = SpringDescription(
      mass: 1.0,
      stiffness: 100.0,
      damping: 10.0,
    );

    final simulation = SpringSimulation(
      spring,
      0.0,  // 当前位置（归一化）
      0.0,  // 目标位置（中心）
      0.0,  // 初始速度
    );

    _animation = Tween<Offset>(
      begin: _offset,
      end: Offset.zero,
    ).animate(_controller);

    _controller.reset();
    _controller.animateWith(simulation);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            '拖动球体，松手后会弹回中心',
            style: TextStyle(fontSize: 14),
          ),
          const SizedBox(height: 24),

          SizedBox(
            width: 300,
            height: 300,
            child: Stack(
              children: [
                Center(
                  child: Container(
                    width: 10,
                    height: 10,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade400,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
                Positioned(
                  left: 150 + _offset.dx - 40,
                  top: 150 + _offset.dy - 40,
                  child: GestureDetector(
                    onPanStart: _onPanStart,
                    onPanUpdate: _onPanUpdate,
                    onPanEnd: _onPanEnd,
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        gradient: AppColors.gradientPurple,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.purple.withOpacity(0.5),
                            blurRadius: 15,
                            spreadRadius: 3,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.touch_app,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// CustomSpringDemo - 自定义弹簧参数演示
class CustomSpringDemo extends StatefulWidget {
  const CustomSpringDemo({super.key});

  @override
  State<CustomSpringDemo> createState() => _CustomSpringDemoState();
}

class _CustomSpringDemoState extends State<CustomSpringDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  double _mass = 1.0;
  double _stiffness = 100.0;
  double _damping = 10.0;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _animation = _controller;
    _startAnimation();
  }

  void _startAnimation() {
    final spring = SpringDescription(
      mass: _mass,
      stiffness: _stiffness,
      damping: _damping,
    );

    final simulation = SpringSimulation(spring, 0.0, 1.0, 0.0);
    _controller.reset();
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
        AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return Transform.translate(
              offset: Offset(0, -100 * _animation.value),
              child: child,
            );
          },
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              gradient: AppColors.gradientOrange,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.circle,
              color: Colors.white,
              size: 30,
            ),
          ),
        ),

        const SizedBox(height: 120),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              _buildSlider(
                '质量 (Mass)',
                _mass,
                0.1,
                5.0,
                (value) => setState(() {
                  _mass = value;
                  _startAnimation();
                }),
              ),
              _buildSlider(
                '刚度 (Stiffness)',
                _stiffness,
                10.0,
                500.0,
                (value) => setState(() {
                  _stiffness = value;
                  _startAnimation();
                }),
              ),
              _buildSlider(
                '阻尼 (Damping)',
                _damping,
                1.0,
                30.0,
                (value) => setState(() {
                  _damping = value;
                  _startAnimation();
                }),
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
        const SizedBox(height: 8),
      ],
    );
  }
}

/// 弹簧预设数据模型
class SpringPreset {
  final String name;
  final double mass;
  final double stiffness;
  final double damping;

  SpringPreset(this.name, this.mass, this.stiffness, this.damping);
}
