import 'package:flutter/material.dart';
import '../core/widgets/demo_card.dart';
import '../animations/basic/fade_animation.dart';
import '../animations/basic/scale_animation.dart';
import '../animations/basic/rotation_animation.dart';
import '../animations/basic/slide_animation.dart';
import '../animations/basic/color_tween_animation.dart';

/// 基础动画展示页面
///
/// 展示 5 个基础动画组件：
/// 1. FadeAnimation - 淡入淡出
/// 2. ScaleAnimation - 缩放动画
/// 3. RotationAnimation - 旋转动画
/// 4. SlideAnimation - 滑动动画
/// 5. ColorTweenAnimation - 颜色渐变
class BasicAnimationsScreen extends StatelessWidget {
  const BasicAnimationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('基础动画'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 页面说明
          _buildIntroCard(),
          const SizedBox(height: 24),

          // 1. 淡入淡出动画
          DemoCard(
            title: '淡入淡出动画',
            description: '使用 AnimationController 和 Tween 控制透明度',
            difficulty: 1,
            tags: const ['AnimationController', 'Tween', 'FadeTransition'],
            height: 350,
            child: const FadeInDemo(),
          ),
          const SizedBox(height: 16),

          // 2. 缩放动画
          DemoCard(
            title: '缩放动画',
            description: '使用 ScaleTransition 创建缩放效果',
            difficulty: 1,
            tags: const ['ScaleTransition', 'Tween<double>', 'Transform.scale'],
            height: 350,
            child: const ScaleInDemo(),
          ),
          const SizedBox(height: 16),

          // 3. 脉冲动画
          DemoCard(
            title: '脉冲动画',
            description: '循环缩放动画，创建脉冲效果',
            difficulty: 1,
            tags: const ['循环动画', 'repeat()'],
            height: 250,
            child: const PulseDemo(),
          ),
          const SizedBox(height: 16),

          // 4. 旋转动画
          DemoCard(
            title: '旋转加载器',
            description: '使用 RotationTransition 创建旋转效果',
            difficulty: 1,
            tags: const ['RotationTransition', '弧度转换'],
            height: 250,
            child: const SpinnerDemo(),
          ),
          const SizedBox(height: 16),

          // 5. 翻转动画
          DemoCard(
            title: '卡片翻转',
            description: '180度翻转效果，正反面切换',
            difficulty: 2,
            tags: const ['Transform', 'Matrix4', '3D变换'],
            height: 350,
            child: const FlipDemo(),
          ),
          const SizedBox(height: 16),

          // 6. 滑动动画
          DemoCard(
            title: '滑动进入',
            description: '使用 SlideTransition 创建滑动效果',
            difficulty: 1,
            tags: const ['SlideTransition', 'Offset', '方向控制'],
            height: 420,
            child: const SlideInDemo(),
          ),
          const SizedBox(height: 16),

          // 7. 颜色渐变
          DemoCard(
            title: '颜色过渡',
            description: '使用 ColorTween 创建颜色渐变效果',
            difficulty: 1,
            tags: const ['ColorTween', 'Color.lerp', 'AnimatedBuilder'],
            height: 250,
            child: const SimpleColorTransition(),
          ),
          const SizedBox(height: 16),

          // 8. 彩虹动画
          DemoCard(
            title: '彩虹循环',
            description: '多个颜色之间的循环渐变',
            difficulty: 2,
            tags: const ['多色渐变', 'addStatusListener'],
            height: 250,
            child: const RainbowAnimation(),
          ),
          const SizedBox(height: 16),

          // 9. 渐变动画
          DemoCard(
            title: '渐变色动画',
            description: '动态渐变效果',
            difficulty: 2,
            tags: const ['LinearGradient', '渐变动画'],
            height: 250,
            child: const GradientAnimation(),
          ),
          const SizedBox(height: 16),

          // 交互式演示
          _buildInteractiveDemos(),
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
      color: Colors.blue.shade50,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.school,
                  color: Colors.blue.shade700,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Text(
                  '基础动画学习',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue.shade900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              '这些是 Flutter 动画的基础概念，掌握它们是学习更复杂动画的前提。'
              '每个动画都演示了核心的 AnimationController 和 Tween 用法。',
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
                _buildKeyPoint('AnimationController'),
                _buildKeyPoint('Tween'),
                _buildKeyPoint('CurvedAnimation'),
                _buildKeyPoint('AnimatedBuilder'),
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
        color: Colors.blue.shade100,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.blue.shade300),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: Colors.blue.shade900,
        ),
      ),
    );
  }

  /// 构建交互式演示
  Widget _buildInteractiveDemos() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            '交互式演示',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 16),

        // 可交互的淡入淡出
        DemoCard(
          title: '手动控制 - 淡入淡出',
          description: '通过按钮控制动画的播放',
          difficulty: 2,
          tags: const ['手动控制', 'GlobalKey'],
          height: 350,
          child: const InteractiveFadeDemo(),
        ),
        const SizedBox(height: 16),

        // 可交互的缩放
        DemoCard(
          title: '手动控制 - 缩放',
          description: '灵活控制放大缩小',
          difficulty: 2,
          tags: const ['forward()', 'reverse()'],
          height: 350,
          child: const InteractiveScaleDemo(),
        ),
        const SizedBox(height: 16),

        // 可交互的颜色
        DemoCard(
          title: '手动控制 - 颜色',
          description: '随机切换颜色',
          difficulty: 2,
          tags: const ['随机颜色', 'ColorTween'],
          height: 320,
          child: const InteractiveColorDemo(),
        ),
      ],
    );
  }

  /// 构建学习总结卡片
  Widget _buildSummaryCard() {
    return Card(
      color: Colors.green.shade50,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.lightbulb,
                  color: Colors.green.shade700,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Text(
                  '关键要点',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.green.shade900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildSummaryPoint(
              '1. AnimationController',
              '动画的核心控制器，需要 TickerProvider 和 vsync',
            ),
            _buildSummaryPoint(
              '2. Tween',
              '定义动画的起始值和结束值，如 Tween<double>(begin: 0.0, end: 1.0)',
            ),
            _buildSummaryPoint(
              '3. 资源管理',
              '必须在 dispose() 中释放 AnimationController，防止内存泄漏',
            ),
            _buildSummaryPoint(
              '4. 性能优化',
              '使用 AnimatedBuilder 和 child 参数减少不必要的重建',
            ),
            _buildSummaryPoint(
              '5. 动画曲线',
              '使用 CurvedAnimation 为动画添加缓动效果，如 Curves.easeInOut',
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
            color: Colors.green.shade700,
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
