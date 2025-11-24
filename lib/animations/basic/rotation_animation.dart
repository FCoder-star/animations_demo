import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../core/constants/animation_constants.dart';

/// RotationAnimation - 旋转动画
///
/// 演示如何使用 RotationTransition 创建旋转动画效果。
///
/// 核心概念：
/// - RotationTransition: Flutter 提供的旋转动画组件
/// - Tween<double>: 定义旋转角度（使用弧度，2π = 360度）
/// - Transform.rotate: 也可以使用 Transform 实现旋转
///
/// 角度和弧度转换：
/// - 360度 = 2π 弧度 ≈ 6.28
/// - 180度 = π 弧度 ≈ 3.14
/// - 90度 = π/2 弧度 ≈ 1.57
///
/// 使用示例：
/// ```dart
/// RotationAnimation(
///   turns: 1.0, // 旋转1圈
///   child: FlutterLogo(),
/// )
/// ```
class RotationAnimation extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Curve curve;
  final double turns; // 旋转圈数
  final bool autoPlay;
  final bool repeat;
  final Alignment alignment;

  const RotationAnimation({
    super.key,
    required this.child,
    this.duration = AnimationConstants.durationMedium,
    this.curve = AnimationConstants.curveStandard,
    this.turns = 1.0,
    this.autoPlay = true,
    this.repeat = false,
    this.alignment = Alignment.center,
  });

  @override
  State<RotationAnimation> createState() => _RotationAnimationState();
}

class _RotationAnimationState extends State<RotationAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    // RotationTransition 使用的是"圈数"（turns）
    // 1.0 = 360度 = 2π弧度
    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: widget.turns,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: widget.curve,
      ),
    );

    if (widget.repeat) {
      _controller.repeat();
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
    return RotationTransition(
      turns: _rotationAnimation,
      alignment: widget.alignment,
      child: widget.child,
    );
  }
}

/// SpinnerDemo - 旋转加载器演示
class SpinnerDemo extends StatelessWidget {
  const SpinnerDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: RotationAnimation(
        duration: AnimationConstants.loadingRotationDuration,
        turns: 1.0,
        repeat: true,
        curve: Curves.linear, // 匀速旋转
        child: Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [Colors.blue, Colors.purple, Colors.pink],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.blue.withOpacity(0.5),
                blurRadius: 20,
                spreadRadius: 5,
              ),
            ],
          ),
          child: const Icon(
            Icons.sync,
            size: 50,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

/// FlipAnimation - 翻转动画
///
/// 演示 180度翻转效果
class FlipAnimation extends StatefulWidget {
  final Widget front;
  final Widget back;
  final Duration duration;

  const FlipAnimation({
    super.key,
    required this.front,
    required this.back,
    this.duration = const Duration(milliseconds: 600),
  });

  @override
  State<FlipAnimation> createState() => _FlipAnimationState();
}

class _FlipAnimationState extends State<FlipAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;
  bool _showFront = true;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    // 翻转 180度 = 0.5 turns
    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 0.5,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() => _showFront = !_showFront);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void flip() {
    if (_controller.status == AnimationStatus.dismissed) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _rotationAnimation,
      builder: (context, child) {
        final angle = _rotationAnimation.value * math.pi;
        final transform = Matrix4.identity()
          ..setEntry(3, 2, 0.001) // 透视效果
          ..rotateY(angle);

        return Transform(
          transform: transform,
          alignment: Alignment.center,
          child: _shouldShowFront(angle) ? widget.front : widget.back,
        );
      },
    );
  }

  bool _shouldShowFront(double angle) {
    return angle < math.pi / 2;
  }
}

/// FlipDemo - 翻转演示
class FlipDemo extends StatefulWidget {
  const FlipDemo({super.key});

  @override
  State<FlipDemo> createState() => _FlipDemoState();
}

class _FlipDemoState extends State<FlipDemo> {
  final GlobalKey<_FlipAnimationState> _flipKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        FlipAnimation(
          key: _flipKey,
          front: _buildCard(
            color: Colors.blue,
            icon: Icons.credit_card,
            text: '正面',
          ),
          back: _buildCard(
            color: Colors.green,
            icon: Icons.account_balance,
            text: '背面',
          ),
        ),

        const SizedBox(height: 32),

        ElevatedButton.icon(
          onPressed: () => _flipKey.currentState?.flip(),
          icon: const Icon(Icons.flip),
          label: const Text('翻转'),
        ),
      ],
    );
  }

  Widget _buildCard({
    required Color color,
    required IconData icon,
    required String text,
  }) {
    return Container(
      width: 200,
      height: 120,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.5),
            blurRadius: 15,
            spreadRadius: 3,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: Colors.white),
          const SizedBox(height: 8),
          Text(
            text,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

/// ContinuousRotationDemo - 持续旋转演示
class ContinuousRotationDemo extends StatefulWidget {
  const ContinuousRotationDemo({super.key});

  @override
  State<ContinuousRotationDemo> createState() => _ContinuousRotationDemoState();
}

class _ContinuousRotationDemoState extends State<ContinuousRotationDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isRotating = true;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleRotation() {
    setState(() {
      _isRotating = !_isRotating;
      if (_isRotating) {
        _controller.repeat();
      } else {
        _controller.stop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        RotationTransition(
          turns: _controller,
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.orange, Colors.red],
              ),
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Icon(
              Icons.settings,
              size: 60,
              color: Colors.white,
            ),
          ),
        ),

        const SizedBox(height: 32),

        ElevatedButton.icon(
          onPressed: _toggleRotation,
          icon: Icon(_isRotating ? Icons.pause : Icons.play_arrow),
          label: Text(_isRotating ? '暂停' : '播放'),
        ),
      ],
    );
  }
}
