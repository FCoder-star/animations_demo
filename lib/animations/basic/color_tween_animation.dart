import 'package:flutter/material.dart';
import '../../core/constants/animation_constants.dart';
import '../../core/constants/app_colors.dart';

/// ColorTweenAnimation - 颜色渐变动画
///
/// 演示如何使用 ColorTween 创建颜色过渡动画效果。
///
/// 核心概念：
/// - ColorTween: 专门用于颜色插值的 Tween
/// - AnimatedBuilder: 高效的动画构建方式
/// - Color.lerp(): 颜色线性插值方法
///
/// 性能优化：
/// - 使用 AnimatedBuilder 的 child 参数避免重建
/// - 颜色插值由 Flutter 优化处理
///
/// 使用示例：
/// ```dart
/// ColorTweenAnimation(
///   beginColor: Colors.red,
///   endColor: Colors.blue,
///   child: Container(),
/// )
/// ```
class ColorTweenAnimation extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Curve curve;
  final Color beginColor;
  final Color endColor;
  final bool autoPlay;
  final bool repeat;

  const ColorTweenAnimation({
    super.key,
    required this.child,
    this.duration = AnimationConstants.durationMedium,
    this.curve = AnimationConstants.curveStandard,
    this.beginColor = Colors.blue,
    this.endColor = Colors.red,
    this.autoPlay = true,
    this.repeat = false,
  });

  @override
  State<ColorTweenAnimation> createState() => _ColorTweenAnimationState();
}

class _ColorTweenAnimationState extends State<ColorTweenAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    // ColorTween 用于颜色插值
    _colorAnimation = ColorTween(
      begin: widget.beginColor,
      end: widget.endColor,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: widget.curve,
      ),
    );

    if (widget.repeat) {
      _controller.repeat(reverse: true);
    } else if (widget.autoPlay) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _colorAnimation,
      builder: (context, child) {
        return ColorFiltered(
          colorFilter: ColorFilter.mode(
            _colorAnimation.value ?? widget.beginColor,
            BlendMode.modulate,
          ),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

/// SimpleColorTransition - 简单颜色过渡
///
/// 演示背景颜色的渐变效果
class SimpleColorTransition extends StatefulWidget {
  const SimpleColorTransition({super.key});

  @override
  State<SimpleColorTransition> createState() => _SimpleColorTransitionState();
}

class _SimpleColorTransitionState extends State<SimpleColorTransition>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _colorAnimation = ColorTween(
      begin: Colors.blue,
      end: Colors.purple,
    ).animate(_controller);

    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _colorAnimation,
      builder: (context, child) {
        return Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            color: _colorAnimation.value,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: (_colorAnimation.value ?? Colors.blue).withOpacity(0.5),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: const Icon(
            Icons.palette,
            size: 60,
            color: Colors.white,
          ),
        );
      },
    );
  }
}

/// RainbowAnimation - 彩虹颜色动画
///
/// 演示多个颜色之间的循环渐变
class RainbowAnimation extends StatefulWidget {
  const RainbowAnimation({super.key});

  @override
  State<RainbowAnimation> createState() => _RainbowAnimationState();
}

class _RainbowAnimationState extends State<RainbowAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  final List<Color> _colors = AppColors.demoRainbow;
  int _currentColorIndex = 0;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          _currentColorIndex = (_currentColorIndex + 1) % _colors.length;
        });
        _controller.reset();
        _controller.forward();
      }
    });

    _controller.forward();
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
        final currentColor = _colors[_currentColorIndex];
        final nextColor = _colors[(_currentColorIndex + 1) % _colors.length];
        final color = Color.lerp(currentColor, nextColor, _controller.value);

        return Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: color?.withOpacity(0.6) ?? Colors.blue,
                blurRadius: 30,
                spreadRadius: 10,
              ),
            ],
          ),
          child: const Icon(
            Icons.wb_sunny,
            size: 60,
            color: Colors.white,
          ),
        );
      },
    );
  }
}

/// GradientAnimation - 渐变色动画
///
/// 演示渐变色的动画效果
class GradientAnimation extends StatefulWidget {
  const GradientAnimation({super.key});

  @override
  State<GradientAnimation> createState() => _GradientAnimationState();
}

class _GradientAnimationState extends State<GradientAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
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
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final gradientColors = [
          Color.lerp(Colors.purple, Colors.pink, _controller.value)!,
          Color.lerp(Colors.blue, Colors.cyan, _controller.value)!,
        ];

        return Container(
          width: 200,
          height: 150,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: gradientColors,
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Center(
            child: Text(
              '渐变动画',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        );
      },
    );
  }
}

/// InteractiveColorDemo - 可交互颜色演示
class InteractiveColorDemo extends StatefulWidget {
  const InteractiveColorDemo({super.key});

  @override
  State<InteractiveColorDemo> createState() => _InteractiveColorDemoState();
}

class _InteractiveColorDemoState extends State<InteractiveColorDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Color?> _colorAnimation;

  Color _startColor = Colors.red;
  Color _endColor = Colors.blue;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _updateColorAnimation();
  }

  void _updateColorAnimation() {
    _colorAnimation = ColorTween(
      begin: _startColor,
      end: _endColor,
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _changeColors() {
    setState(() {
      // 随机选择新颜色
      final colors = AppColors.demoRainbow;
      _startColor = _endColor;
      _endColor = colors[DateTime.now().millisecond % colors.length];
      _updateColorAnimation();
      _controller.forward(from: 0.0);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        AnimatedBuilder(
          animation: _colorAnimation,
          builder: (context, child) {
            return Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: _colorAnimation.value,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.color_lens,
                size: 60,
                color: Colors.white,
              ),
            );
          },
        ),

        const SizedBox(height: 32),

        ElevatedButton.icon(
          onPressed: _changeColors,
          icon: const Icon(Icons.shuffle),
          label: const Text('随机颜色'),
        ),
      ],
    );
  }
}
