import 'package:flutter/material.dart';
import '../../core/constants/animation_constants.dart';

/// FadeAnimation - 淡入淡出动画
///
/// 这是最基础的 Flutter 动画示例，演示如何使用 AnimationController 和 Tween
/// 创建透明度渐变动画。
///
/// 核心概念：
/// - AnimationController: 控制动画的播放、暂停、反向等
/// - Tween<double>: 定义动画的起始值（0.0）和结束值（1.0）
/// - SingleTickerProviderStateMixin: 提供 vsync 参数，优化动画性能
///
/// 性能优化：
/// - 使用 AnimatedBuilder 减少不必要的重建
/// - 在 dispose 中释放 AnimationController
/// - 使用 const 构造函数
///
/// 使用示例：
/// ```dart
/// FadeAnimation(
///   duration: Duration(seconds: 1),
///   child: Text('Hello'),
/// )
/// ```
class FadeAnimation extends StatefulWidget {
  /// 子组件
  final Widget child;

  /// 动画持续时间
  final Duration duration;

  /// 动画曲线
  final Curve curve;

  /// 是否自动开始动画
  final bool autoPlay;

  /// 是否循环播放
  final bool repeat;

  /// 动画完成回调
  final VoidCallback? onComplete;

  const FadeAnimation({
    super.key,
    required this.child,
    this.duration = AnimationConstants.durationMedium,
    this.curve = AnimationConstants.curveStandard,
    this.autoPlay = true,
    this.repeat = false,
    this.onComplete,
  });

  @override
  State<FadeAnimation> createState() => _FadeAnimationState();
}

class _FadeAnimationState extends State<FadeAnimation>
    with SingleTickerProviderStateMixin {
  // AnimationController 是动画的核心控制器
  late AnimationController _controller;

  // Animation<double> 存储动画的当前值
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // 1. 创建 AnimationController
    // vsync: this 需要 SingleTickerProviderStateMixin
    // duration: 动画持续时间
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    // 2. 创建 Tween 并绑定到 Controller
    // Tween 定义动画的起始值和结束值
    // animate() 方法将 Tween 绑定到 Controller
    _animation = Tween<double>(
      begin: 0.0, // 完全透明
      end: 1.0,   // 完全不透明
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: widget.curve, // 应用缓动曲线
      ),
    );

    // 3. 监听动画状态
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        // 动画完成
        widget.onComplete?.call();

        // 如果需要循环，反向播放
        if (widget.repeat) {
          _controller.reverse();
        }
      } else if (status == AnimationStatus.dismissed && widget.repeat) {
        // 反向动画完成，重新正向播放
        _controller.forward();
      }
    });

    // 4. 如果自动播放，启动动画
    if (widget.autoPlay) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    // ⚠️ 重要：必须释放 AnimationController，防止内存泄漏
    _controller.dispose();
    super.dispose();
  }

  /// 手动控制动画播放
  void play() {
    _controller.forward();
  }

  /// 手动控制动画反向播放
  void reverse() {
    _controller.reverse();
  }

  /// 手动控制动画重置
  void reset() {
    _controller.reset();
  }

  @override
  Widget build(BuildContext context) {
    // 使用 FadeTransition 是最优化的方式
    // 它内部使用了 AnimatedBuilder，只重建必要的部分
    return FadeTransition(
      opacity: _animation,
      child: widget.child,
    );
  }
}

/// FadeInDemo - 淡入动画演示
///
/// 演示如何使用 FadeAnimation 创建淡入效果
class FadeInDemo extends StatefulWidget {
  const FadeInDemo({super.key});

  @override
  State<FadeInDemo> createState() => _FadeInDemoState();
}

class _FadeInDemoState extends State<FadeInDemo> {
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
        // 使用 FadeAnimation
        if (_visible)
          FadeAnimation(
            duration: const Duration(milliseconds: 3000),
            child: Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.favorite,
                size: 60,
                color: Colors.white,
              ),
            ),
          ),

        const SizedBox(height: 32),

        // 控制按钮
        ElevatedButton.icon(
          onPressed: _toggle,
          icon: Icon(_visible ? Icons.visibility_off : Icons.visibility),
          label: Text(_visible ? '隐藏' : '显示'),
        ),
      ],
    );
  }
}

/// CustomFadeAnimation - 自定义淡入淡出动画
///
/// 更灵活的淡入淡出动画，支持手动控制
class CustomFadeAnimation extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Curve curve;

  const CustomFadeAnimation({
    super.key,
    required this.child,
    this.duration = AnimationConstants.durationMedium,
    this.curve = AnimationConstants.curveStandard,
  });

  @override
  State<CustomFadeAnimation> createState() => CustomFadeAnimationState();
}

class CustomFadeAnimationState extends State<CustomFadeAnimation>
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

  // 公开方法，允许父组件控制动画
  void fadeIn() => _controller.forward();
  void fadeOut() => _controller.reverse();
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
    return FadeTransition(
      opacity: _animation,
      child: widget.child,
    );
  }
}

/// InteractiveFadeDemo - 可交互的淡入淡出演示
///
/// 演示如何通过 GlobalKey 控制动画
class InteractiveFadeDemo extends StatefulWidget {
  const InteractiveFadeDemo({super.key});

  @override
  State<InteractiveFadeDemo> createState() => _InteractiveFadeDemoState();
}

class _InteractiveFadeDemoState extends State<InteractiveFadeDemo> {
  final GlobalKey<CustomFadeAnimationState> _animationKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomFadeAnimation(
          key: _animationKey,
          duration: const Duration(milliseconds: 600),
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.purple, Colors.pink],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.star,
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
              onPressed: () => _animationKey.currentState?.fadeIn(),
              child: const Text('淡入'),
            ),
            const SizedBox(width: 16),
            ElevatedButton(
              onPressed: () => _animationKey.currentState?.fadeOut(),
              child: const Text('淡出'),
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
