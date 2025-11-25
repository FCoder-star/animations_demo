import 'package:flutter/material.dart';
import '../../core/constants/animation_constants.dart';
import '../../core/constants/app_colors.dart';

/// SequenceAnimation - 序列动画
///
/// 演示如何让多个动画按顺序依次播放，一个动画完成后再开始下一个。
///
/// ⛓️ 执行模式：串行动画（Sequence）
/// - 使用多个 AnimationController
/// - 动画依次执行，不重叠
/// - 通过 addStatusListener 监听完成状态
/// - 一个完成后触发下一个
///
/// 核心概念：
/// - addStatusListener: 监听动画状态变化
/// - AnimationStatus.completed: 动画完成状态
/// - 链式调用：一个动画完成后启动下一个
///
/// 使用场景：
/// - 多步骤引导动画
/// - 复杂的过渡效果
/// - 有明确顺序的动画序列
///
class SequenceAnimation extends StatefulWidget {
  final Widget child;
  final List<AnimationStep> steps;
  final bool autoPlay;
  final VoidCallback? onComplete;

  const SequenceAnimation({
    super.key,
    required this.child,
    required this.steps,
    this.autoPlay = true,
    this.onComplete,
  });

  @override
  State<SequenceAnimation> createState() => _SequenceAnimationState();
}

class _SequenceAnimationState extends State<SequenceAnimation>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  int _currentStep = 0;

  @override
  void initState() {
    super.initState();

    // 为每个步骤创建 AnimationController
    _controllers = widget.steps.map((step) {
      return AnimationController(
        vsync: this,
        duration: step.duration,
      );
    }).toList();

    // 设置监听器，实现顺序播放
    for (int i = 0; i < _controllers.length; i++) {
      _controllers[i].addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          if (i < _controllers.length - 1) {
            // 启动下一个动画
            setState(() {
              _currentStep = i + 1;
            });
            _controllers[i + 1].forward();
          } else {
            // 所有动画完成
            widget.onComplete?.call();
          }
        }
      });
    }

    if (widget.autoPlay) {
      _controllers[0].forward();
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void replay() {
    for (var controller in _controllers) {
      controller.reset();
    }
    setState(() {
      _currentStep = 0;
    });
    _controllers[0].forward();
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}

/// 动画步骤数据模型
class AnimationStep {
  final Duration duration;
  final Curve curve;
  final String name;

  const AnimationStep({
    required this.duration,
    this.curve = Curves.easeInOut,
    this.name = '',
  });
}

/// SimpleSequenceDemo - 简单序列动画演示
///
/// 演示一个元素经历多个动画步骤
class SimpleSequenceDemo extends StatefulWidget {
  const SimpleSequenceDemo({super.key});

  @override
  State<SimpleSequenceDemo> createState() => _SimpleSequenceDemoState();
}

class _SimpleSequenceDemoState extends State<SimpleSequenceDemo>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late AnimationController _scaleController;
  late AnimationController _rotateController;

  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotateAnimation;

  int _currentStep = 0;

  @override
  void initState() {
    super.initState();

    // 步骤1: 淡入
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeIn),
    );

    // 步骤2: 缩放
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut),
    );

    // 步骤3: 旋转
    _rotateController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _rotateAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _rotateController, curve: Curves.easeInOut),
    );

    // 设置序列
    _fadeController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() => _currentStep = 1);
        _scaleController.forward();
      }
    });

    _scaleController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() => _currentStep = 2);
        _rotateController.forward();
      }
    });

    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _scaleController.dispose();
    _rotateController.dispose();
    super.dispose();
  }

  void _replay() {
    _fadeController.reset();
    _scaleController.reset();
    _rotateController.reset();
    setState(() => _currentStep = 0);
    _fadeController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AnimatedBuilder(
          animation: Listenable.merge([
            _fadeAnimation,
            _scaleAnimation,
            _rotateAnimation,
          ]),
          builder: (context, child) {
            return Opacity(
              opacity: _fadeAnimation.value,
              child: Transform.scale(
                scale: _scaleAnimation.value,
                child: Transform.rotate(
                  angle: _rotateAnimation.value * 6.28, // 2π
                  child: child,
                ),
              ),
            );
          },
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
              Icons.play_circle_filled,
              size: 50,
              color: Colors.white,
            ),
          ),
        ),

        const SizedBox(height: 32),

        // 步骤指示器
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildStepIndicator(0, '淡入', Icons.visibility),
            const Icon(Icons.arrow_forward, size: 16),
            _buildStepIndicator(1, '缩放', Icons.zoom_in),
            const Icon(Icons.arrow_forward, size: 16),
            _buildStepIndicator(2, '旋转', Icons.rotate_right),
          ],
        ),

        const SizedBox(height: 24),

        ElevatedButton.icon(
          onPressed: _replay,
          icon: const Icon(Icons.replay),
          label: const Text('重新播放'),
        ),
      ],
    );
  }

  Widget _buildStepIndicator(int step, String label, IconData icon) {
    final isActive = _currentStep >= step;
    final isCurrent = _currentStep == step;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: isActive
            ? (isCurrent ? Colors.blue : Colors.green)
            : Colors.grey.shade300,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isActive ? Colors.white : Colors.grey,
            size: 20,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: isActive ? Colors.white : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}

/// MultiElementSequenceDemo - 多元素序列动画
///
/// 演示多个元素依次出现的序列动画
class MultiElementSequenceDemo extends StatefulWidget {
  const MultiElementSequenceDemo({super.key});

  @override
  State<MultiElementSequenceDemo> createState() =>
      _MultiElementSequenceDemoState();
}

class _MultiElementSequenceDemoState extends State<MultiElementSequenceDemo>
    with TickerProviderStateMixin {
  late List<AnimationController> _controllers;
  late List<Animation<double>> _animations;

  final int _elementCount = 3;
  int _visibleCount = 0;

  @override
  void initState() {
    super.initState();

    _controllers = List.generate(
      _elementCount,
      (index) => AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 500),
      ),
    );

    _animations = _controllers.map((controller) {
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(parent: controller, curve: Curves.easeOut),
      );
    }).toList();

    // 设置序列
    for (int i = 0; i < _controllers.length; i++) {
      _controllers[i].addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          if (i < _controllers.length - 1) {
            setState(() => _visibleCount = i + 2);
            _controllers[i + 1].forward();
          }
        }
      });
    }

    setState(() => _visibleCount = 1);
    _controllers[0].forward();
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _replay() {
    for (var controller in _controllers) {
      controller.reset();
    }
    setState(() => _visibleCount = 1);
    _controllers[0].forward();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Column(
          children: List.generate(_elementCount, (index) {
            return AnimatedBuilder(
              animation: _animations[index],
              builder: (context, child) {
                return Opacity(
                  opacity: _animations[index].value,
                  child: Transform.translate(
                    offset: Offset(
                      100 * (1 - _animations[index].value),
                      0,
                    ),
                    child: child,
                  ),
                );
              },
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                width: 200,
                height: 60,
                decoration: BoxDecoration(
                  color: AppColors.demoRainbow[index % AppColors.demoRainbow.length],
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    '元素 ${index + 1}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            );
          }),
        ),

        const SizedBox(height: 32),

        ElevatedButton.icon(
          onPressed: _replay,
          icon: const Icon(Icons.replay),
          label: const Text('重新播放'),
        ),
      ],
    );
  }
}

/// ChainedTransformDemo - 链式变换演示
///
/// 演示复杂的链式变换序列
class ChainedTransformDemo extends StatefulWidget {
  const ChainedTransformDemo({super.key});

  @override
  State<ChainedTransformDemo> createState() => _ChainedTransformDemoState();
}

class _ChainedTransformDemoState extends State<ChainedTransformDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _moveAnimation;
  late Animation<double> _bounceAnimation;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    // 第一阶段：移动 (0.0 - 0.4)
    _moveAnimation = Tween<double>(begin: -1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.4, curve: Curves.easeOut),
      ),
    );

    // 第二阶段：弹跳 (0.4 - 0.7)
    _bounceAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 0.7, curve: Curves.elasticOut),
      ),
    );

    // 第三阶段：颜色变化 (0.7 - 1.0)
    _colorAnimation = ColorTween(
      begin: Colors.blue,
      end: Colors.purple,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.7, 1.0, curve: Curves.easeInOut),
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _replay() {
    _controller.reset();
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: 150,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Align(
                alignment: Alignment(_moveAnimation.value, 0),
                child: Transform.scale(
                  scale: _bounceAnimation.value,
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: _colorAnimation.value,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: (_colorAnimation.value ?? Colors.blue)
                              .withOpacity(0.5),
                          blurRadius: 20,
                          spreadRadius: 5,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.animation,
                      size: 50,
                      color: Colors.white,
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        const SizedBox(height: 32),

        ElevatedButton.icon(
          onPressed: _replay,
          icon: const Icon(Icons.replay),
          label: const Text('重新播放'),
        ),
      ],
    );
  }
}
