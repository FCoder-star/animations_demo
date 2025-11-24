import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// OnboardingPage - 引导页
///
/// 综合示例：展示应用引导页的动画效果
///
/// 使用的动画技术：
/// - PageView - 页面滑动
/// - Fade + Slide - 淡入和滑动组合
/// - Indicator Animation - 指示器动画
/// - Scale Animation - 缩放动画
///

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingData> _pages = [
    OnboardingData(
      icon: Icons.rocket_launch,
      title: '欢迎使用',
      description: '探索精彩的Flutter动画世界，从基础到高级，循序渐进学习',
      gradient: AppColors.gradientBlue,
    ),
    OnboardingData(
      icon: Icons.auto_awesome,
      title: '丰富组件',
      description: '20+个精心设计的动画组件，涵盖所有常用场景和效果',
      gradient: AppColors.gradientPurple,
    ),
    OnboardingData(
      icon: Icons.code,
      title: '实战代码',
      description: '每个组件都配有详细注释和最佳实践，开箱即用',
      gradient: AppColors.gradientOrange,
    ),
    OnboardingData(
      icon: Icons.celebration,
      title: '开始体验',
      description: '立即开始探索，创造属于你的精彩动画效果！',
      gradient: AppColors.gradientGreen,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
  }

  void _nextPage() {
    if (_currentPage < _pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 500,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          // 页面内容
          Expanded(
            child: PageView.builder(
              controller: _pageController,
              onPageChanged: _onPageChanged,
              itemCount: _pages.length,
              itemBuilder: (context, index) {
                return _buildPage(_pages[index], index);
              },
            ),
          ),
          // 指示器和按钮
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                _buildIndicators(),
                const SizedBox(height: 24),
                _buildButtons(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage(OnboardingData data, int index) {
    return AnimatedBuilder(
      animation: _pageController,
      builder: (context, child) {
        double value = 1.0;
        if (_pageController.position.haveDimensions) {
          value = _pageController.page! - index;
          value = (1 - (value.abs() * 0.3)).clamp(0.0, 1.0);
        }

        return Transform.scale(
          scale: value,
          child: Opacity(
            opacity: value,
            child: child,
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: data.gradient,
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(40),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    data.icon,
                    size: 64,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 32),
                Text(
                  data.title,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Text(
                  data.description,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    height: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIndicators() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_pages.length, (index) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: _currentPage == index ? 32 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: _currentPage == index
                ? Colors.indigo
                : Colors.grey.shade300,
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }

  Widget _buildButtons() {
    final isLastPage = _currentPage == _pages.length - 1;
    final isFirstPage = _currentPage == 0;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // 上一步按钮
        if (!isFirstPage)
          TextButton.icon(
            onPressed: _previousPage,
            icon: const Icon(Icons.arrow_back),
            label: const Text('上一步'),
          )
        else
          const SizedBox(width: 100),
        // 下一步/完成按钮
        ElevatedButton(
          onPressed: isLastPage ? () {} : _nextPage,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.indigo,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                isLastPage ? '开始使用' : '下一步',
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 8),
              Icon(
                isLastPage ? Icons.check : Icons.arrow_forward,
                color: Colors.white,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// SimpleOnboarding - 简化版引导页
class SimpleOnboarding extends StatefulWidget {
  const SimpleOnboarding({super.key});

  @override
  State<SimpleOnboarding> createState() => _SimpleOnboardingState();
}

class _SimpleOnboardingState extends State<SimpleOnboarding> {
  int _currentStep = 0;

  final List<StepData> _steps = [
    StepData(Icons.phone_android, '下载应用', Colors.blue),
    StepData(Icons.person_add, '创建账号', Colors.green),
    StepData(Icons.explore, '探索功能', Colors.orange),
    StepData(Icons.thumb_up, '开始使用', Colors.purple),
  ];

  void _nextStep() {
    if (_currentStep < _steps.length - 1) {
      setState(() {
        _currentStep++;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          const Text(
            '快速开始',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 32),
          Expanded(
            child: Row(
              children: List.generate(_steps.length, (index) {
                final step = _steps[index];
                final isCompleted = index < _currentStep;
                final isCurrent = index == _currentStep;

                return Expanded(
                  child: Column(
                    children: [
                      // 步骤圆圈
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: isCurrent ? 70 : 60,
                        height: isCurrent ? 70 : 60,
                        decoration: BoxDecoration(
                          color: isCompleted || isCurrent
                              ? step.color
                              : Colors.grey.shade300,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isCompleted ? Icons.check : step.icon,
                          color: Colors.white,
                          size: isCurrent ? 36 : 30,
                        ),
                      ),
                      const SizedBox(height: 12),
                      // 步骤标题
                      Text(
                        step.label,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight:
                              isCurrent ? FontWeight.bold : FontWeight.normal,
                          color: isCurrent ? step.color : Colors.grey,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      // 连接线
                      if (index < _steps.length - 1)
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.only(top: 8),
                            height: 2,
                            color: isCompleted
                                ? step.color
                                : Colors.grey.shade300,
                          ),
                        ),
                    ],
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 24),
          if (_currentStep < _steps.length - 1)
            ElevatedButton(
              onPressed: _nextStep,
              style: ElevatedButton.styleFrom(
                backgroundColor: _steps[_currentStep].color,
                padding:
                    const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
              ),
              child: const Text(
                '下一步',
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
            )
          else
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.check, color: Colors.white),
              label: const Text(
                '完成',
                style: TextStyle(fontSize: 16, color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                padding:
                    const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
              ),
            ),
        ],
      ),
    );
  }
}

/// 数据模型
class OnboardingData {
  final IconData icon;
  final String title;
  final String description;
  final LinearGradient gradient;

  OnboardingData({
    required this.icon,
    required this.title,
    required this.description,
    required this.gradient,
  });
}

class StepData {
  final IconData icon;
  final String label;
  final Color color;

  StepData(this.icon, this.label, this.color);
}
