import 'package:flutter/material.dart';
import '../../core/constants/animation_constants.dart';

/// ScaleAnimation - 缩放动画
///
/// 演示如何使用 Transform.scale 和 ScaleTransition 创建缩放动画效果。
///
/// 核心概念：
/// - ScaleTransition: Flutter 提供的缩放动画组件
/// - Tween<double>: 定义缩放比例的变化范围
/// - Transform.scale: 直接使用 Transform 实现缩放
///
/// 性能优化：
/// - 使用 ScaleTransition 比手动 Transform 更高效
/// - 使用 AnimatedBuilder 的 child 参数避免重建
///
/// 使用示例：
/// ```dart
/// ScaleAnimation(
///   duration: Duration(milliseconds: 500),
///   child: FlutterLogo(size: 100),
/// )
/// ```
class ScaleAnimation extends StatefulWidget {
  /// 子组件
  final Widget child;

  /// 动画持续时间
  final Duration duration;

  /// 动画曲线
  final Curve curve;

  /// 起始缩放比例
  final double beginScale;

  /// 结束缩放比例
  final double endScale;

  /// 是否自动开始动画
  final bool autoPlay;

  /// 是否循环播放
  final bool repeat;

  /// 缩放中心点（默认为中心）
  final Alignment alignment;

  const ScaleAnimation({
    super.key,
    required this.child,
    this.duration = AnimationConstants.durationMedium,
    this.curve = AnimationConstants.curveStandard,
    this.beginScale = 0.0,
    this.endScale = 1.0,
    this.autoPlay = true,
    this.repeat = false,
    this.alignment = Alignment.center,
  });

  @override
  State<ScaleAnimation> createState() => _ScaleAnimationState();
}

class _ScaleAnimationState extends State<ScaleAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    // 创建缩放 Tween
    _scaleAnimation = Tween<double>(
      begin: widget.beginScale,
      end: widget.endScale,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: widget.curve,
      ),
    );

    // 处理循环播放
    if (widget.repeat) {
      _controller.addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _controller.reverse();
        } else if (status == AnimationStatus.dismissed) {
          _controller.forward();
        }
      });
    }

    if (widget.autoPlay) {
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
    // 使用 ScaleTransition 是最优化的方式
    return ScaleTransition(
      scale: _scaleAnimation,
      alignment: widget.alignment,
      child: widget.child,
    );
  }
}

/// ScaleInDemo - 缩放进入演示
///
/// 演示从小到大的缩放动画效果
class ScaleInDemo extends StatefulWidget {
  const ScaleInDemo({super.key});

  @override
  State<ScaleInDemo> createState() => _ScaleInDemoState();
}

class _ScaleInDemoState extends State<ScaleInDemo> {
  bool _visible = true;

  void _toggle() {
    setState(() {
      _visible = !_visible;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (_visible)
          ScaleAnimation(
            duration: const Duration(milliseconds: 3000),
            curve: Curves.elasticOut,
            beginScale: 0.0,
            endScale: 1.0,
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange.withOpacity(0.5),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: const Icon(
                Icons.emoji_emotions,
                size: 60,
                color: Colors.white,
              ),
            ),
          ),

        const SizedBox(height: 32),

        ElevatedButton.icon(
          onPressed: _toggle,
          icon: const Icon(Icons.replay),
          label: const Text('重新播放'),
        ),
      ],
    );
  }
}

/// PulseAnimation - 脉冲动画
///
/// 演示循环的缩放动画，创建脉冲效果
class PulseAnimation extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final double minScale;
  final double maxScale;

  const PulseAnimation({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 1200),
    this.minScale = 0.9,
    this.maxScale = 1.1,
  });

  @override
  State<PulseAnimation> createState() => _PulseAnimationState();
}

class _PulseAnimationState extends State<PulseAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _scaleAnimation = Tween<double>(
      begin: widget.minScale,
      end: widget.maxScale,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    // 无限循环
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: widget.child,
    );
  }
}

/// PulseDemo - 脉冲动画演示
class PulseDemo extends StatelessWidget {
  const PulseDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: PulseAnimation(
        duration: const Duration(milliseconds: 300),
        minScale: 0.95,
        maxScale: 1.05,
        child: Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [Colors.pink, Colors.purple],
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.purple.withOpacity(0.5),
                blurRadius: 30,
                spreadRadius: 10,
              ),
            ],
          ),
          child: const Icon(
            Icons.favorite,
            size: 50,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

/// BounceScaleAnimation - 弹跳缩放动画
///
/// 演示使用弹性曲线的缩放动画
class BounceScaleAnimation extends StatefulWidget {
  final Widget child;
  final Duration duration;

  const BounceScaleAnimation({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 800),
  });

  @override
  State<BounceScaleAnimation> createState() => _BounceScaleAnimationState();
}

class _BounceScaleAnimationState extends State<BounceScaleAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _scaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.elasticOut, // 使用弹性曲线
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void replay() {
    _controller.reset();
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: widget.child,
    );
  }
}

/// BounceScaleDemo - 弹跳缩放演示
class BounceScaleDemo extends StatefulWidget {
  const BounceScaleDemo({super.key});

  @override
  State<BounceScaleDemo> createState() => _BounceScaleDemoState();
}

class _BounceScaleDemoState extends State<BounceScaleDemo> {
  final GlobalKey<_BounceScaleAnimationState> _animationKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        BounceScaleAnimation(
          key: _animationKey,
          duration: const Duration(milliseconds: 1000),
          child: Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.cyan, Colors.blue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Icon(
              Icons.sports_basketball,
              size: 60,
              color: Colors.white,
            ),
          ),
        ),

        const SizedBox(height: 32),

        ElevatedButton.icon(
          onPressed: () => _animationKey.currentState?.replay(),
          icon: const Icon(Icons.replay),
          label: const Text('重新弹跳'),
        ),
      ],
    );
  }
}

/// CustomScaleAnimation - 自定义缩放动画
///
/// 提供更多控制选项的缩放动画
class CustomScaleAnimation extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Curve curve;

  const CustomScaleAnimation({
    super.key,
    required this.child,
    this.duration = AnimationConstants.durationMedium,
    this.curve = AnimationConstants.curveStandard,
  });

  @override
  State<CustomScaleAnimation> createState() => CustomScaleAnimationState();
}

class CustomScaleAnimationState extends State<CustomScaleAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _animation = CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // 公开方法
  void scaleIn() => _controller.forward();
  void scaleOut() => _controller.reverse();
  void reset() => _controller.reset();
  void toggle() {
    if (_controller.status == AnimationStatus.completed) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _animation,
      child: widget.child,
    );
  }
}

/// InteractiveScaleDemo - 可交互的缩放演示
class InteractiveScaleDemo extends StatefulWidget {
  const InteractiveScaleDemo({super.key});

  @override
  State<InteractiveScaleDemo> createState() => _InteractiveScaleDemoState();
}

class _InteractiveScaleDemoState extends State<InteractiveScaleDemo> {
  final GlobalKey<CustomScaleAnimationState> _animationKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomScaleAnimation(
          key: _animationKey,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.green, Colors.teal],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.zoom_in,
              size: 60,
              color: Colors.white,
            ),
          ),
        ),

        const SizedBox(height: 32),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => _animationKey.currentState?.scaleIn(),
              child: const Text('放大'),
            ),
            const SizedBox(width: 16),
            ElevatedButton(
              onPressed: () => _animationKey.currentState?.scaleOut(),
              child: const Text('缩小'),
            ),
            const SizedBox(width: 16),
            ElevatedButton(
              onPressed: () => _animationKey.currentState?.toggle(),
              child: const Text('切换'),
            ),
          ],
        ),
      ],
    );
  }
}
