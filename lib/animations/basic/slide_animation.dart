import 'package:flutter/material.dart';
import '../../core/constants/animation_constants.dart';

/// SlideAnimation - 滑动动画
///
/// 演示如何使用 SlideTransition 创建滑动动画效果。
///
/// 核心概念：
/// - SlideTransition: Flutter 提供的滑动动画组件
/// - Tween<Offset>: 定义位移的起始和结束位置
/// - Offset: 使用相对坐标（1.0 = 100%组件宽度/高度）
///
/// Offset 坐标说明：
/// - Offset(0.0, 0.0): 中心位置
/// - Offset(1.0, 0.0): 右侧屏幕外
/// - Offset(-1.0, 0.0): 左侧屏幕外
/// - Offset(0.0, 1.0): 下方屏幕外
/// - Offset(0.0, -1.0): 上方屏幕外
///
/// 使用示例：
/// ```dart
/// SlideAnimation(
///   direction: SlideDirection.left,
///   child: YourWidget(),
/// )
/// ```
class SlideAnimation extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Curve curve;
  final SlideDirection direction;
  final bool autoPlay;
  final Offset? customBeginOffset;
  final Offset? customEndOffset;

  const SlideAnimation({
    super.key,
    required this.child,
    this.duration = AnimationConstants.durationMedium,
    this.curve = AnimationConstants.curveStandard,
    this.direction = SlideDirection.left,
    this.autoPlay = true,
    this.customBeginOffset,
    this.customEndOffset,
  });

  @override
  State<SlideAnimation> createState() => _SlideAnimationState();
}

class _SlideAnimationState extends State<SlideAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    // 根据方向确定起始和结束位置
    final beginOffset = widget.customBeginOffset ?? _getBeginOffset();
    final endOffset = widget.customEndOffset ?? Offset.zero;

    _slideAnimation = Tween<Offset>(
      begin: beginOffset,
      end: endOffset,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: widget.curve,
      ),
    );

    if (widget.autoPlay) {
      _controller.forward();
    }
  }

  Offset _getBeginOffset() {
    switch (widget.direction) {
      case SlideDirection.left:
        return const Offset(1.0, 0.0); // 从右侧进入
      case SlideDirection.right:
        return const Offset(-1.0, 0.0); // 从左侧进入
      case SlideDirection.up:
        return const Offset(0.0, 1.0); // 从下方进入
      case SlideDirection.down:
        return const Offset(0.0, -1.0); // 从上方进入
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slideAnimation,
      child: widget.child,
    );
  }
}

/// 滑动方向枚举
enum SlideDirection {
  left,   // 从右向左
  right,  // 从左向右
  up,     // 从下向上
  down,   // 从上向下
}

/// SlideInDemo - 滑动进入演示
class SlideInDemo extends StatefulWidget {
  const SlideInDemo({super.key});

  @override
  State<SlideInDemo> createState() => _SlideInDemoState();
}

class _SlideInDemoState extends State<SlideInDemo> {
  SlideDirection _direction = SlideDirection.left;
  int _key = 0;

  void _changeDirection(SlideDirection direction) {
    setState(() {
      _direction = direction;
      _key++; // 改变 key 强制重建组件
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: 200,
          child: Center(
            child: SlideAnimation(
              key: ValueKey(_key),
              direction: _direction,
              duration: const Duration(milliseconds: 600),
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.teal, Colors.green],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.airplanemode_active,
                  size: 60,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 32),

        const Text('选择滑入方向:', style: TextStyle(fontSize: 16)),
        const SizedBox(height: 16),

        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: WrapAlignment.center,
          children: [
            _buildDirectionButton('从左', Icons.arrow_forward, SlideDirection.left),
            _buildDirectionButton('从右', Icons.arrow_back, SlideDirection.right),
            _buildDirectionButton('从上', Icons.arrow_downward, SlideDirection.down),
            _buildDirectionButton('从下', Icons.arrow_upward, SlideDirection.up),
          ],
        ),
      ],
    );
  }

  Widget _buildDirectionButton(
    String label,
    IconData icon,
    SlideDirection direction,
  ) {
    final isSelected = _direction == direction;
    return ElevatedButton.icon(
      onPressed: () => _changeDirection(direction),
      icon: Icon(icon),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? Colors.teal : null,
        foregroundColor: isSelected ? Colors.white : null,
      ),
    );
  }
}

/// StaggeredSlideDemo - 交错滑动演示
class StaggeredSlideDemo extends StatefulWidget {
  const StaggeredSlideDemo({super.key});

  @override
  State<StaggeredSlideDemo> createState() => _StaggeredSlideDemoState();
}

class _StaggeredSlideDemoState extends State<StaggeredSlideDemo> {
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
        if (_visible) ...[
          _buildStaggeredItem(
            delay: 0,
            color: Colors.red,
            icon: Icons.favorite,
          ),
          const SizedBox(height: 16),
          _buildStaggeredItem(
            delay: 100,
            color: Colors.orange,
            icon: Icons.star,
          ),
          const SizedBox(height: 16),
          _buildStaggeredItem(
            delay: 200,
            color: Colors.blue,
            icon: Icons.thumb_up,
          ),
        ],

        const SizedBox(height: 32),

        ElevatedButton.icon(
          onPressed: _toggle,
          icon: const Icon(Icons.replay),
          label: const Text('重新播放'),
        ),
      ],
    );
  }

  Widget _buildStaggeredItem({
    required int delay,
    required Color color,
    required IconData icon,
  }) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 600),
      tween: Tween(begin: 1.0, end: 0.0),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(value * 300, 0),
          child: Opacity(
            opacity: 1.0 - value,
            child: child,
          ),
        );
      },
      child: Container(
        width: 250,
        height: 60,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: Colors.white, size: 30),
            const SizedBox(width: 12),
            Text(
              '项目 ${delay ~/ 100 + 1}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// CustomSlideAnimation - 自定义滑动动画
class CustomSlideAnimation extends StatefulWidget {
  final Widget child;
  final Duration duration;

  const CustomSlideAnimation({
    super.key,
    required this.child,
    this.duration = AnimationConstants.durationMedium,
  });

  @override
  State<CustomSlideAnimation> createState() => CustomSlideAnimationState();
}

class CustomSlideAnimationState extends State<CustomSlideAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _animation = Tween<Offset>(
      begin: const Offset(1.0, 0.0),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void slideIn() => _controller.forward();
  void slideOut() => _controller.reverse();
  void reset() => _controller.reset();

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _animation,
      child: widget.child,
    );
  }
}
