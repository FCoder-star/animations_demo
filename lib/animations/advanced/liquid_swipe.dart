import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../core/constants/app_colors.dart';

/// LiquidSwipe - 液态滑动动画
///
/// 演示如何使用 CustomClipper 和手势创建流动的页面切换效果。
///
/// 核心概念：
/// - CustomClipper: 自定义裁剪路径
/// - Path.quadraticBezierTo: 二次贝塞尔曲线
/// - GestureDetector: 手势检测
///
/// 应用场景：
/// - 引导页切换
/// - 特殊的页面过渡效果
/// - 产品展示页面
///
class LiquidSwipeDemo extends StatefulWidget {
  const LiquidSwipeDemo({super.key});

  @override
  State<LiquidSwipeDemo> createState() => _LiquidSwipeDemoState();
}

class _LiquidSwipeDemoState extends State<LiquidSwipeDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  int _currentPage = 0;
  double _dragProgress = 0.0;
  bool _isDragging = false;

  final List<PageData> _pages = [
    PageData(
      color: Colors.blue,
      gradient: AppColors.gradientBlue,
      icon: Icons.water_drop,
      title: '第一页',
      description: '向左滑动查看下一页',
    ),
    PageData(
      color: Colors.purple,
      gradient: AppColors.gradientPurple,
      icon: Icons.auto_awesome,
      title: '第二页',
      description: '流畅的液态效果',
    ),
    PageData(
      color: Colors.orange,
      gradient: AppColors.gradientOrange,
      icon: Icons.wb_sunny,
      title: '第三页',
      description: '继续向左滑动',
    ),
    PageData(
      color: Colors.green,
      gradient: AppColors.gradientGreen,
      icon: Icons.nature,
      title: '第四页',
      description: '最后一页',
    ),
  ];

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _controller.addListener(() {
      setState(() {
        _dragProgress = _controller.value;
      });
    });

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          _currentPage = (_currentPage + 1) % _pages.length;
          _dragProgress = 0.0;
          _isDragging = false;
        });
        _controller.reset();
      } else if (status == AnimationStatus.dismissed) {
        setState(() {
          _dragProgress = 0.0;
          _isDragging = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onHorizontalDragUpdate(DragUpdateDetails details, Size size) {
    if (!_isDragging) {
      _isDragging = true;
    }

    setState(() {
      _dragProgress = (_dragProgress - details.delta.dx / size.width)
          .clamp(0.0, 1.0);
    });
  }

  void _onHorizontalDragEnd(DragEndDetails details) {
    if (_dragProgress > 0.3) {
      _controller.value = _dragProgress;
      _controller.forward();
    } else {
      _controller.value = _dragProgress;
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = Size(constraints.maxWidth, 400);

        return GestureDetector(
          onHorizontalDragUpdate: (details) =>
              _onHorizontalDragUpdate(details, size),
          onHorizontalDragEnd: _onHorizontalDragEnd,
          child: Container(
            height: 400,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Stack(
                children: [
                  // 当前页
                  _buildPage(_pages[_currentPage]),

                  // 下一页（带液态裁剪）
                  if (_dragProgress > 0.0)
                    ClipPath(
                      clipper: LiquidClipper(
                        progress: _dragProgress,
                        waveIntensity: 0.3,
                      ),
                      child: _buildPage(
                        _pages[(_currentPage + 1) % _pages.length],
                      ),
                    ),

                  // 页面指示器
                  Positioned(
                    bottom: 20,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_pages.length, (index) {
                        return Container(
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: index == _currentPage ? 24 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(
                              index == _currentPage ? 1.0 : 0.5,
                            ),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        );
                      }),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPage(PageData page) {
    return Container(
      decoration: BoxDecoration(
        gradient: page.gradient,
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              page.icon,
              size: 80,
              color: Colors.white,
            ),
            const SizedBox(height: 24),
            Text(
              page.title,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              page.description,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// LiquidClipper - 液态裁剪器
class LiquidClipper extends CustomClipper<Path> {
  final double progress;
  final double waveIntensity;

  LiquidClipper({
    required this.progress,
    this.waveIntensity = 0.3,
  });

  @override
  Path getClip(Size size) {
    final path = Path();

    // 计算波浪的关键参数
    final waveStartX = size.width * (1 - progress);
    final waveWidth = size.width * waveIntensity;
    final controlPointOffset = waveWidth * math.sin(progress * math.pi);

    // 如果进度很小，不显示任何内容
    if (progress < 0.01) {
      return path;
    }

    // 从右上角开始
    path.moveTo(size.width, 0);

    // 绘制波浪曲线
    if (waveStartX < size.width) {
      // 上半部分波浪
      path.lineTo(waveStartX + waveWidth, 0);

      path.quadraticBezierTo(
        waveStartX + controlPointOffset,
        size.height * 0.25,
        waveStartX,
        size.height * 0.5,
      );

      // 下半部分波浪
      path.quadraticBezierTo(
        waveStartX - controlPointOffset,
        size.height * 0.75,
        waveStartX + waveWidth,
        size.height,
      );
    }

    // 完成路径
    path.lineTo(size.width, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(LiquidClipper oldClipper) {
    return oldClipper.progress != progress;
  }
}

/// SimpleLiquidDemo - 简单液态效果演示
class SimpleLiquidDemo extends StatefulWidget {
  const SimpleLiquidDemo({super.key});

  @override
  State<SimpleLiquidDemo> createState() => _SimpleLiquidDemoState();
}

class _SimpleLiquidDemoState extends State<SimpleLiquidDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // 背景层
            Container(
              color: Colors.blue,
              child: const Center(
                child: Text(
                  '背景页',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            // 前景层（带液态裁剪）
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return ClipPath(
                  clipper: LiquidClipper(
                    progress: _controller.value,
                    waveIntensity: 0.4,
                  ),
                  child: Container(
                    color: Colors.purple,
                    child: const Center(
                      child: Text(
                        '前景页',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// InteractiveLiquidDemo - 交互式液态演示
class InteractiveLiquidDemo extends StatefulWidget {
  const InteractiveLiquidDemo({super.key});

  @override
  State<InteractiveLiquidDemo> createState() => _InteractiveLiquidDemoState();
}

class _InteractiveLiquidDemoState extends State<InteractiveLiquidDemo> {
  double _progress = 0.5;
  double _waveIntensity = 0.3;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 250,
          margin: const EdgeInsets.symmetric(horizontal: 24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              children: [
                Container(
                  decoration: const BoxDecoration(
                    gradient: AppColors.gradientBlue,
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.light_mode,
                      size: 80,
                      color: Colors.white,
                    ),
                  ),
                ),
                ClipPath(
                  clipper: LiquidClipper(
                    progress: _progress,
                    waveIntensity: _waveIntensity,
                  ),
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: AppColors.gradientPurple,
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.dark_mode,
                        size: 80,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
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
                  const Text('进度', style: TextStyle(fontSize: 14)),
                  Text(
                    (_progress * 100).toInt().toString() + '%',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Slider(
                value: _progress,
                min: 0.0,
                max: 1.0,
                onChanged: (value) {
                  setState(() {
                    _progress = value;
                  });
                },
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('波浪强度', style: TextStyle(fontSize: 14)),
                  Text(
                    _waveIntensity.toStringAsFixed(2),
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Slider(
                value: _waveIntensity,
                min: 0.0,
                max: 0.8,
                onChanged: (value) {
                  setState(() {
                    _waveIntensity = value;
                  });
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// PageData - 页面数据模型
class PageData {
  final Color color;
  final LinearGradient gradient;
  final IconData icon;
  final String title;
  final String description;

  PageData({
    required this.color,
    required this.gradient,
    required this.icon,
    required this.title,
    required this.description,
  });
}

/// WaveRevealDemo - 波浪揭示效果
class WaveRevealDemo extends StatefulWidget {
  const WaveRevealDemo({super.key});

  @override
  State<WaveRevealDemo> createState() => _WaveRevealDemoState();
}

class _WaveRevealDemoState extends State<WaveRevealDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isRevealed = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleReveal() {
    if (_isRevealed) {
      _controller.reverse();
    } else {
      _controller.forward();
    }
    setState(() {
      _isRevealed = !_isRevealed;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: 200,
          margin: const EdgeInsets.symmetric(horizontal: 24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              children: [
                Container(
                  decoration: const BoxDecoration(
                    gradient: AppColors.gradientOrange,
                  ),
                  child: const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.lock,
                          size: 60,
                          color: Colors.white,
                        ),
                        SizedBox(height: 8),
                        Text(
                          '隐藏内容',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    return ClipPath(
                      clipper: LiquidClipper(
                        progress: _controller.value,
                        waveIntensity: 0.35,
                      ),
                      child: Container(
                        decoration: const BoxDecoration(
                          gradient: AppColors.gradientGreen,
                        ),
                        child: const Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.lock_open,
                                size: 60,
                                color: Colors.white,
                              ),
                              SizedBox(height: 8),
                              Text(
                                '揭示内容',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 24),

        ElevatedButton.icon(
          onPressed: _toggleReveal,
          icon: Icon(_isRevealed ? Icons.visibility_off : Icons.visibility),
          label: Text(_isRevealed ? '隐藏' : '揭示'),
        ),
      ],
    );
  }
}
