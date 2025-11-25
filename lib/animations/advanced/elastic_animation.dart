import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// ElasticAnimation - 弹性动画
///
/// 演示如何使用弹性曲线创建富有弹性的动画效果。
///
/// 核心概念：
/// - Curves.elasticOut: 弹性退出（常用）
/// - Curves.elasticIn: 弹性进入
/// - Curves.elasticInOut: 弹性进出
///
/// 应用场景：
/// - 按钮点击反馈
/// - 菜单展开效果
/// - 提示框弹出
/// - 交互元素强调
///
class ElasticAnimation extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Curve curve;
  final bool autoPlay;

  const ElasticAnimation({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 1000),
    this.curve = Curves.elasticOut,
    this.autoPlay = true,
  });

  @override
  State<ElasticAnimation> createState() => _ElasticAnimationState();
}

class _ElasticAnimationState extends State<ElasticAnimation>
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

    if (widget.autoPlay) {
      _controller.forward();
    }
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
      scale: _animation,
      child: widget.child,
    );
  }
}

/// ElasticButtonDemo - 弹性按钮演示
class ElasticButtonDemo extends StatefulWidget {
  const ElasticButtonDemo({super.key});

  @override
  State<ElasticButtonDemo> createState() => _ElasticButtonDemoState();
}

class _ElasticButtonDemoState extends State<ElasticButtonDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.elasticOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onPressed() {
    _controller.reset();
    setState(() {
      _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Curves.elasticOut,
        ),
      );
    });
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          '点击按钮查看弹性效果',
          style: TextStyle(fontSize: 16),
        ),
        const SizedBox(height: 24),
        ScaleTransition(
          scale: _scaleAnimation,
          child: ElevatedButton(
            onPressed: _onPressed,
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(
                horizontal: 48,
                vertical: 20,
              ),
              backgroundColor: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: const Text(
              '弹性按钮',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// ElasticMenuDemo - 弹性菜单演示
class ElasticMenuDemo extends StatefulWidget {
  const ElasticMenuDemo({super.key});

  @override
  State<ElasticMenuDemo> createState() => _ElasticMenuDemoState();
}

class _ElasticMenuDemoState extends State<ElasticMenuDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isExpanded = false;

  final List<MenuItem> _menuItems = [
    MenuItem(Icons.home, '首页', Colors.blue),
    MenuItem(Icons.search, '搜索', Colors.green),
    MenuItem(Icons.favorite, '收藏', Colors.red),
    MenuItem(Icons.person, '我的', Colors.orange),
  ];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleMenu() {
    setState(() {
      _isExpanded = !_isExpanded;
    });

    if (_isExpanded) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // 菜单按钮
        FloatingActionButton(
          onPressed: _toggleMenu,
          backgroundColor: Colors.purple,
          child: AnimatedRotation(
            turns: _isExpanded ? 0.125 : 0.0,
            duration: const Duration(milliseconds: 300),
            child: const Icon(Icons.add),
          ),
        ),

        const SizedBox(height: 24),

        // 菜单项
        ...List.generate(_menuItems.length, (index) {
          final item = _menuItems[index];
          final animation = CurvedAnimation(
            parent: _controller,
            curve: Interval(
              index * 0.1,
              0.4 + index * 0.1,
              curve: Curves.elasticOut,
            ),
          );

          return ScaleTransition(
            scale: animation,
            child: Opacity(
              opacity: _isExpanded ? 1.0 : 0.0,
              child: Container(
                margin: const EdgeInsets.only(bottom: 12),
                child: Material(
                  color: item.color,
                  borderRadius: BorderRadius.circular(30),
                  child: InkWell(
                    onTap: () {},
                    borderRadius: BorderRadius.circular(30),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(item.icon, color: Colors.white),
                          const SizedBox(width: 12),
                          Text(
                            item.label,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}

/// ElasticIconDemo - 弹性图标演示
class ElasticIconDemo extends StatefulWidget {
  const ElasticIconDemo({super.key});

  @override
  State<ElasticIconDemo> createState() => _ElasticIconDemoState();
}

class _ElasticIconDemoState extends State<ElasticIconDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  final List<IconData> _icons = [
    Icons.star,
    Icons.favorite,
    Icons.thumb_up,
    Icons.celebration,
  ];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _playAnimation() {
    _controller.reset();
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(_icons.length, (index) {
            final animation = CurvedAnimation(
              parent: _controller,
              curve: Interval(
                index * 0.12,
                0.5 + index * 0.12,
                curve: Curves.elasticOut,
              ),
            );

            return ScaleTransition(
              scale: animation,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 8),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: AppColors.gradientBlue,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withOpacity(0.3),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Icon(
                  _icons[index],
                  color: Colors.white,
                  size: 32,
                ),
              ),
            );
          }),
        ),

        const SizedBox(height: 32),

        ElevatedButton(
          onPressed: _playAnimation,
          child: const Text('播放动画'),
        ),
      ],
    );
  }
}

/// CustomElasticDemo - 自定义弹性参数演示
class CustomElasticDemo extends StatefulWidget {
  const CustomElasticDemo({super.key});

  @override
  State<CustomElasticDemo> createState() => _CustomElasticDemoState();
}

class _CustomElasticDemoState extends State<CustomElasticDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  final List<CurveOption> _curves = [
    CurveOption('elasticOut', Curves.elasticOut),
    CurveOption('elasticIn', Curves.elasticIn),
    CurveOption('elasticInOut', Curves.elasticInOut),
  ];

  int _selectedCurve = 0;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _updateAnimation();
  }

  void _updateAnimation() {
    _animation = CurvedAnimation(
      parent: _controller,
      curve: _curves[_selectedCurve].curve,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _playAnimation() {
    _controller.reset();
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ScaleTransition(
          scale: _animation,
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              gradient: AppColors.gradientPurple,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.purple.withOpacity(0.5),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: const Icon(
              Icons.auto_awesome,
              color: Colors.white,
              size: 50,
            ),
          ),
        ),

        const SizedBox(height: 32),

        Text(
          _curves[_selectedCurve].name,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 16),

        Wrap(
          spacing: 8,
          alignment: WrapAlignment.center,
          children: List.generate(_curves.length, (index) {
            return ElevatedButton(
              onPressed: () {
                setState(() {
                  _selectedCurve = index;
                  _updateAnimation();
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    _selectedCurve == index ? Colors.purple : null,
              ),
              child: Text(_curves[index].name),
            );
          }),
        ),

        const SizedBox(height: 24),

        ElevatedButton.icon(
          onPressed: _playAnimation,
          icon: const Icon(Icons.play_arrow),
          label: const Text('播放'),
        ),
      ],
    );
  }
}

/// ElasticDragDemo - 弹性拖拽演示
class ElasticDragDemo extends StatefulWidget {
  const ElasticDragDemo({super.key});

  @override
  State<ElasticDragDemo> createState() => _ElasticDragDemoState();
}

class _ElasticDragDemoState extends State<ElasticDragDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animation;

  Offset _offset = Offset.zero;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _animation = Tween<Offset>(
      begin: Offset.zero,
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.elasticOut,
      ),
    );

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

  void _onPanEnd(DragEndDetails details) {
    _animation = Tween<Offset>(
      begin: _offset,
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.elasticOut,
      ),
    );

    _controller.reset();
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          '拖动卡片，松手后会弹性回弹',
          style: TextStyle(fontSize: 14),
        ),
        const SizedBox(height: 24),
        GestureDetector(
          onPanUpdate: (details) {
            setState(() {
              _offset += details.delta;
            });
          },
          onPanEnd: _onPanEnd,
          child: Transform.translate(
            offset: _offset,
            child: Container(
              width: 200,
              height: 120,
              decoration: BoxDecoration(
                gradient: AppColors.gradientOrange,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange.withOpacity(0.5),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.touch_app,
                      color: Colors.white,
                      size: 40,
                    ),
                    SizedBox(height: 8),
                    Text(
                      '拖动我',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// MenuItem - 菜单项数据模型
class MenuItem {
  final IconData icon;
  final String label;
  final Color color;

  MenuItem(this.icon, this.label, this.color);
}

/// CurveOption - 曲线选项数据模型
class CurveOption {
  final String name;
  final Curve curve;

  CurveOption(this.name, this.curve);
}
