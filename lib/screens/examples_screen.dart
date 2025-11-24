import 'package:flutter/material.dart';
import '../core/widgets/demo_card.dart';
import '../animations/examples/animated_menu.dart';
import '../animations/examples/onboarding_page.dart';

/// 综合示例展示页面
///
/// 展示实战应用场景的综合示例
class ExamplesScreen extends StatelessWidget {
  const ExamplesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('综合示例'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 页面说明
          _buildIntroCard(),
          const SizedBox(height: 24),

          // 1. 动画菜单
          DemoCard(
            title: '浮动菜单',
            description: '圆形排列的展开式菜单',
            difficulty: 4,
            tags: const ['Staggered', 'Elastic', '圆形布局'],
            height: 450,
            child: const FloatingMenu(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '底部导航',
            description: '带动画效果的底部导航栏',
            difficulty: 3,
            tags: const ['Scale', 'TextStyle', '状态切换'],
            height: 400,
            child: const BottomNavMenu(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '侧边抽屉',
            description: '交错出现的侧边菜单',
            difficulty: 4,
            tags: const ['Slide', 'Staggered', 'Transform'],
            height: 450,
            child: const SideDrawerMenu(),
          ),
          const SizedBox(height: 16),

          // 2. 引导页
          DemoCard(
            title: '应用引导页',
            description: 'PageView滑动引导',
            difficulty: 4,
            tags: const ['PageView', 'Scale', 'Indicator'],
            height: 550,
            child: const OnboardingScreen(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '步骤引导',
            description: '线性步骤指示器',
            difficulty: 3,
            tags: const ['Stepper', 'AnimatedContainer'],
            height: 450,
            child: const SimpleOnboarding(),
          ),
          const SizedBox(height: 24),

          // 学习总结
          _buildSummaryCard(),
        ],
      ),
    );
  }

  /// 构建介绍卡片
  Widget _buildIntroCard() {
    return Card(
      color: Colors.amber.shade50,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.apps,
                  color: Colors.amber.shade700,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Text(
                  '综合示例',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.amber.shade900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              '综合示例展示如何将多个动画组合使用，创建完整的应用功能。'
              '这些示例来自真实的应用场景，可以直接用于实际项目。',
              style: TextStyle(
                fontSize: 14,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildKeyPoint('实战场景'),
                _buildKeyPoint('组合使用'),
                _buildKeyPoint('可复用'),
                _buildKeyPoint('最佳实践'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKeyPoint(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.amber.shade100,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.amber.shade300),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: Colors.amber.shade900,
        ),
      ),
    );
  }

  /// 构建学习总结卡片
  Widget _buildSummaryCard() {
    return Card(
      color: Colors.teal.shade50,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.workspace_premium,
                  color: Colors.teal.shade700,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Text(
                  '实战要点',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal.shade900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildSummaryPoint(
              '1. 动画组合',
              '多个基础动画组合可以创建复杂效果，如浮动菜单结合了缩放、旋转和交错动画',
            ),
            _buildSummaryPoint(
              '2. 用户体验',
              '动画要服务于交互逻辑，不能影响性能，注意动画时长和曲线选择',
            ),
            _buildSummaryPoint(
              '3. 状态管理',
              '复杂交互需要合理管理状态，如引导页的页面索引和步骤状态',
            ),
            _buildSummaryPoint(
              '4. 性能优化',
              '使用const、RepaintBoundary，避免不必要的rebuild',
            ),
            _buildSummaryPoint(
              '5. 代码复用',
              '将动画组件封装成可复用的Widget，便于维护和扩展',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryPoint(String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.check_circle,
            color: Colors.teal.shade700,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade700,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
