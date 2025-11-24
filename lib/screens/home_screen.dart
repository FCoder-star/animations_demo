import 'package:flutter/material.dart';
import '../core/constants/app_colors.dart';
import 'basic_animations_screen.dart';
import 'intermediate_screen.dart';
import 'advanced_screen.dart';
import 'gestures_effects_screen.dart';
import 'examples_screen.dart';

/// 主页面 - 动画分类导航
///
/// 展示所有动画分类的入口，包括：
/// - 基础动画（5个组件）
/// - 中级动画（5个组件）
/// - 高级动画（6个组件）
/// - 手势交互动画（5个组件）
/// - UI 特效动画（9个组件）
/// - 综合示例（4个场景）
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter 自定义动画演示'),
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 项目介绍
          _buildIntroCard(),
          const SizedBox(height: 24),

          // 动画分类导航
          _buildCategoryTitle('动画组件库'),
          const SizedBox(height: 16),
          _buildCategoryGrid(context),

          const SizedBox(height: 24),
          _buildCategoryTitle('综合示例'),
          const SizedBox(height: 16),
          _buildExamplesGrid(context),

          const SizedBox(height: 24),
          _buildStatisticsCard(),
        ],
      ),
    );
  }

  /// 构建项目介绍卡片
  Widget _buildIntroCard() {
    return Card(
      elevation: 4,
      child: Container(
        decoration: const BoxDecoration(
          gradient: AppColors.gradientBlue,
          borderRadius: BorderRadius.all(Radius.circular(16)),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.animation,
                    color: AppColors.white,
                    size: 32,
                  ),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Flutter 动画大全',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: AppColors.white,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        '从基础到高级的完整学习路径',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              '一个全面的 Flutter 自定义动画演示项目，包含 34 个精心设计的动画组件，'
              '涵盖所有核心动画概念和实战场景。每个组件都配有详细注释和性能优化技巧。',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.white,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 构建分类标题
  Widget _buildCategoryTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimaryLight,
      ),
    );
  }

  /// 构建动画分类网格
  Widget _buildCategoryGrid(BuildContext context) {
    final categories = [
      CategoryItem(
        title: '基础动画',
        subtitle: '5 个组件',
        icon: Icons.stars,
        gradient: AppColors.gradientBlue,
        difficulty: 1,
        description: '淡入淡出、缩放、旋转、滑动、颜色渐变',
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const BasicAnimationsScreen(),
            ),
          );
        },
      ),
      CategoryItem(
        title: '中级动画',
        subtitle: '5 个组件',
        icon: Icons.layers,
        gradient: AppColors.gradientPurple,
        difficulty: 3,
        description: '交错动画、序列动画、Hero、列表动画',
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const IntermediateAnimationsScreen(),
            ),
          );
        },
      ),
      CategoryItem(
        title: '高级动画',
        subtitle: '6 个组件',
        icon: Icons.rocket_launch,
        gradient: AppColors.gradientOrange,
        difficulty: 4,
        description: '物理模拟、CustomPainter、粒子系统',
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const AdvancedAnimationsScreen(),
            ),
          );
        },
      ),
      CategoryItem(
        title: '交互 & 特效',
        subtitle: '4 个组件',
        icon: Icons.touch_app,
        gradient: AppColors.gradientGreen,
        difficulty: 3,
        description: '滑动删除、缩放平移、涟漪、闪光加载',
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const GesturesAndEffectsScreen(),
            ),
          );
        },
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.85,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        return _buildCategoryCard(categories[index]);
      },
    );
  }

  /// 构建分类卡片
  Widget _buildCategoryCard(CategoryItem item) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: item.onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            gradient: item.gradient,
            borderRadius: BorderRadius.circular(16),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 图标和难度
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: AppColors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      item.icon,
                      color: AppColors.white,
                      size: 28,
                    ),
                  ),
                  _buildDifficultyBadge(item.difficulty),
                ],
              ),

              const Spacer(),

              // 标题
              Text(
                item.title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                ),
              ),
              const SizedBox(height: 4),

              // 副标题
              Text(
                item.subtitle,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.white,
                ),
              ),
              const SizedBox(height: 8),

              // 描述
              Text(
                item.description,
                style: TextStyle(
                  fontSize: 12,
                  color: AppColors.white.withOpacity(0.9),
                  height: 1.3,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 构建难度徽章
  Widget _buildDifficultyBadge(int difficulty) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(
          difficulty,
          (index) => const Icon(
            Icons.star,
            size: 12,
            color: AppColors.white,
          ),
        ),
      ),
    );
  }

  /// 构建综合示例网格
  Widget _buildExamplesGrid(BuildContext context) {
    final examples = [
      ExampleItem(
        title: '动画菜单',
        icon: Icons.menu,
        color: AppColors.primary,
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const ExamplesScreen(),
            ),
          );
        },
      ),
      ExampleItem(
        title: '引导页',
        icon: Icons.swipe,
        color: AppColors.secondary,
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const ExamplesScreen(),
            ),
          );
        },
      ),
      ExampleItem(
        title: '综合示例',
        icon: Icons.apps,
        color: AppColors.success,
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const ExamplesScreen(),
            ),
          );
        },
      ),
      ExampleItem(
        title: '更多示例',
        icon: Icons.star,
        color: AppColors.warning,
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const ExamplesScreen(),
            ),
          );
        },
      ),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.5,
      ),
      itemCount: examples.length,
      itemBuilder: (context, index) {
        return _buildExampleCard(examples[index]);
      },
    );
  }

  /// 构建示例卡片
  Widget _buildExampleCard(ExampleItem item) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: item.onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: item.color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: item.color.withOpacity(0.3),
              width: 2,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                item.icon,
                size: 40,
                color: item.color,
              ),
              const SizedBox(height: 12),
              Text(
                item.title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: item.color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 构建统计卡片
  Widget _buildStatisticsCard() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text(
              '项目统计',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimaryLight,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem('34', '动画组件', Icons.animation),
                _buildStatItem('6', '难度级别', Icons.leaderboard),
                _buildStatItem('4', '综合示例', Icons.star),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// 构建统计项
  Widget _buildStatItem(String value, String label, IconData icon) {
    return Column(
      children: [
        Icon(
          icon,
          size: 32,
          color: AppColors.primary,
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.textSecondaryLight,
          ),
        ),
      ],
    );
  }

  /// 显示"即将推出"对话框
  void _showComingSoonDialog(BuildContext context, String category) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('$category'),
        content: const Text(
          '这个动画分类的组件正在逐步实现中...\n\n'
          '敬请期待！',
          style: TextStyle(height: 1.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('知道了'),
          ),
        ],
      ),
    );
  }
}

/// 分类项数据模型
class CategoryItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final LinearGradient gradient;
  final int difficulty;
  final String description;
  final VoidCallback onTap;

  const CategoryItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.gradient,
    required this.difficulty,
    required this.description,
    required this.onTap,
  });
}

/// 示例项数据模型
class ExampleItem {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const ExampleItem({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });
}
