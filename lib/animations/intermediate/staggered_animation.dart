import 'package:flutter/material.dart';
import '../../core/constants/animation_constants.dart';
import '../../core/constants/app_colors.dart';

/// StaggeredAnimation - 交错动画
///
/// 演示如何使用一个 AnimationController 控制多个动画，
/// 通过 Interval 让它们在不同的时间区间内播放，创造出交错效果。
///
/// 🎵 执行模式：交错动画（Stagger）
/// - 使用单个 AnimationController
/// - 多个动画按时间间隔依次开始
/// - 所有动画并行执行，但开始时间不同
/// - 形成波浪式的视觉效果
///
/// 核心概念：
/// - 单个 AnimationController 控制多个动画
/// - Interval: 定义动画在时间轴上的区间
/// - 多个 Animation 对象使用不同的 Interval
///
/// 性能优化：
/// - 使用一个 Controller 而非多个，减少资源消耗
/// - 使用 AnimatedBuilder 优化重建
///
/// 使用示例：
/// ```dart
/// StaggeredAnimation(
///   itemCount: 5,
///   child: YourListWidget(),
/// )
/// ```
class StaggeredAnimation extends StatefulWidget {
  final int itemCount;
  final Duration duration;
  final Widget Function(BuildContext, int, Animation<double>) itemBuilder;
  final bool autoPlay;
  final double staggerInterval;

  const StaggeredAnimation({
    super.key,
    required this.itemCount,
    required this.itemBuilder,
    this.duration = const Duration(milliseconds: 1500),
    this.autoPlay = true,
    this.staggerInterval = 0.1, // 每个item占用总时间的10%
  });

  @override
  State<StaggeredAnimation> createState() => _StaggeredAnimationState();
}

class _StaggeredAnimationState extends State<StaggeredAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    // 为每个 item 创建动画
    _animations = List.generate(widget.itemCount, (index) {
      return _createAnimation(index);
    });

    if (widget.autoPlay) {
      _controller.forward();
    }
  }

  /// 为指定索引的 item 创建动画
  Animation<double> _createAnimation(int index) {
    // 计算每个item的开始和结束时间
    final itemDuration = widget.staggerInterval;
    final totalStaggerTime = itemDuration * widget.itemCount;
    final animationDuration = 1.0 - totalStaggerTime;

    final start = index * itemDuration;
    final end = start + animationDuration + itemDuration;

    return Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(
          start.clamp(0.0, 1.0),
          end.clamp(0.0, 1.0),
          curve: Curves.easeOut,
        ),
      ),
    );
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
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(
            widget.itemCount,
            (index) => widget.itemBuilder(context, index, _animations[index]),
          ),
        );
      },
    );
  }
}

/// StaggeredListDemo - 交错列表演示
///
/// 演示列表项依次出现的效果
class StaggeredListDemo extends StatefulWidget {
  const StaggeredListDemo({super.key});

  @override
  State<StaggeredListDemo> createState() => _StaggeredListDemoState();
}

class _StaggeredListDemoState extends State<StaggeredListDemo> {
  final GlobalKey<_StaggeredAnimationState> _animationKey = GlobalKey();

  final List<ItemData> _items = [
    ItemData('项目 1', Icons.star, Colors.red),
    ItemData('项目 2', Icons.favorite, Colors.pink),
    ItemData('项目 3', Icons.thumb_up, Colors.orange),
    ItemData('项目 4', Icons.emoji_emotions, Colors.green),
    ItemData('项目 5', Icons.celebration, Colors.blue),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        StaggeredAnimation(
          key: _animationKey,
          itemCount: _items.length,
          duration: const Duration(milliseconds: 1500),
          staggerInterval: 0.15,
          itemBuilder: (context, index, animation) {
            final item = _items[index];
            return _buildAnimatedItem(item, animation);
          },
        ),

        const SizedBox(height: 24),

        ElevatedButton.icon(
          onPressed: () => _animationKey.currentState?.replay(),
          icon: const Icon(Icons.replay),
          label: const Text('重新播放'),
        ),
      ],
    );
  }

  Widget _buildAnimatedItem(ItemData item, Animation<double> animation) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return Opacity(
          opacity: animation.value,
          child: Transform.translate(
            offset: Offset(0, 50 * (1 - animation.value)),
            child: child,
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: item.color,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: item.color.withOpacity(0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(item.icon, color: Colors.white, size: 28),
            const SizedBox(width: 16),
            Text(
              item.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// StaggeredCardsDemo - 交错卡片演示
///
/// 演示卡片以波浪形式出现
class StaggeredCardsDemo extends StatefulWidget {
  const StaggeredCardsDemo({super.key});

  @override
  State<StaggeredCardsDemo> createState() => _StaggeredCardsDemoState();
}

class _StaggeredCardsDemoState extends State<StaggeredCardsDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<double>> _fadeAnimations;
  late List<Animation<double>> _scaleAnimations;
  late List<Animation<Offset>> _slideAnimations;

  final int _cardCount = 4;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    // 为每张卡片创建三种动画：淡入、缩放、滑动
    _fadeAnimations = [];
    _scaleAnimations = [];
    _slideAnimations = [];

    for (int i = 0; i < _cardCount; i++) {
      final start = i * 0.2;
      final end = start + 0.5;

      final interval = Interval(
        start.clamp(0.0, 1.0),
        end.clamp(0.0, 1.0),
        curve: Curves.easeOut,
      );

      _fadeAnimations.add(
        Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(parent: _controller, curve: interval),
        ),
      );

      _scaleAnimations.add(
        Tween<double>(begin: 0.8, end: 1.0).animate(
          CurvedAnimation(parent: _controller, curve: interval),
        ),
      );

      _slideAnimations.add(
        Tween<Offset>(
          begin: const Offset(0, 0.5),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(parent: _controller, curve: interval),
        ),
      );
    }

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
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: WrapAlignment.center,
          children: List.generate(_cardCount, (index) {
            return AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Opacity(
                  opacity: _fadeAnimations[index].value,
                  child: Transform.scale(
                    scale: _scaleAnimations[index].value,
                    child: Transform.translate(
                      offset: Offset(
                        0,
                        _slideAnimations[index].value.dy * 50,
                      ),
                      child: child,
                    ),
                  ),
                );
              },
              child: _buildCard(index),
            );
          }),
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

  Widget _buildCard(int index) {
    final colors = AppColors.demoRainbow;
    final color = colors[index % colors.length];

    return Container(
      width: 140,
      height: 100,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [color, color.withOpacity(0.7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Center(
        child: Text(
          '卡片 ${index + 1}',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

/// ComplexStaggeredDemo - 复杂交错动画演示
///
/// 演示多属性同时进行交错动画
class ComplexStaggeredDemo extends StatefulWidget {
  const ComplexStaggeredDemo({super.key});

  @override
  State<ComplexStaggeredDemo> createState() => _ComplexStaggeredDemoState();
}

class _ComplexStaggeredDemoState extends State<ComplexStaggeredDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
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
          height: 200,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: List.generate(6, (index) {
              return _buildBar(index);
            }),
          ),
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

  Widget _buildBar(int index) {
    final colors = AppColors.demoRainbow;
    final color = colors[index % colors.length];

    // 每个柱子的动画时间区间
    final start = index * 0.1;
    final end = start + 0.4;

    final heightAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(
          start.clamp(0.0, 1.0),
          end.clamp(0.0, 1.0),
          curve: Curves.elasticOut,
        ),
      ),
    );

    return AnimatedBuilder(
      animation: heightAnimation,
      builder: (context, child) {
        final height = 50 + (100 * heightAnimation.value);

        return Container(
          width: 40,
          height: height,
          margin: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [color, color.withOpacity(0.6)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
        );
      },
    );
  }
}

/// 数据模型
class ItemData {
  final String title;
  final IconData icon;
  final Color color;

  ItemData(this.title, this.icon, this.color);
}
