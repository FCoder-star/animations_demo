import 'package:flutter/material.dart';
import '../core/widgets/demo_card.dart';
import '../animations/intermediate/staggered_animation.dart';
import '../animations/intermediate/sequence_animation.dart';
import '../animations/intermediate/hero_animation.dart';
import '../animations/intermediate/animated_list_demo.dart';
import '../animations/intermediate/morphing_shapes.dart';

/// 中级动画展示页面
///
/// 展示 5 个中级动画组件：
/// 1. StaggeredAnimation - 交错动画
/// 2. SequenceAnimation - 序列动画
/// 3. HeroAnimation - Hero共享元素动画
/// 4. AnimatedListDemo - 列表动画
/// 5. MorphingShapes - 形状变换动画
class IntermediateAnimationsScreen extends StatelessWidget {
  const IntermediateAnimationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('中级动画'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 页面说明
          _buildIntroCard(),
          const SizedBox(height: 24),

          // 1. 交错动画
          DemoCard(
            title: '交错动画',
            description: '使用 Interval 让多个元素依次出现',
            difficulty: 3,
            tags: const ['Interval', '单Controller', '时间轴'],
            height: 450,
            child: const StaggeredListDemo(),
          ),
          const SizedBox(height: 16),

          // 2. 交错卡片
          DemoCard(
            title: '交错卡片',
            description: '多属性同时进行交错动画',
            difficulty: 3,
            tags: const ['多属性', '淡入+缩放+滑动'],
            height: 350,
            child: const StaggeredCardsDemo(),
          ),
          const SizedBox(height: 16),

          // 3. 复杂交错
          DemoCard(
            title: '柱状图动画',
            description: '弹性曲线的交错效果',
            difficulty: 3,
            tags: const ['Curves.elasticOut', '视觉效果'],
            height: 350,
            child: const ComplexStaggeredDemo(),
          ),
          const SizedBox(height: 16),

          // 4. 序列动画
          DemoCard(
            title: '序列动画',
            description: '多个动画按顺序依次播放',
            difficulty: 3,
            tags: const ['addStatusListener', '链式调用'],
            height: 450,
            child: const SimpleSequenceDemo(),
          ),
          const SizedBox(height: 16),

          // 5. 多元素序列
          DemoCard(
            title: '多元素序列',
            description: '多个元素依次出现',
            difficulty: 3,
            tags: const ['顺序执行', '状态监听'],
            height: 350,
            child: const MultiElementSequenceDemo(),
          ),
          const SizedBox(height: 16),

          // 6. 链式变换
          DemoCard(
            title: '链式变换',
            description: '复杂的链式动画序列',
            difficulty: 4,
            tags: const ['Interval组合', '多阶段'],
            height: 350,
            child: const ChainedTransformDemo(),
          ),
          const SizedBox(height: 16),

          // 7. Hero动画
          DemoCard(
            title: 'Hero 共享元素',
            description: '页面间的流畅过渡动画',
            difficulty: 2,
            tags: const ['Hero', '页面转场', 'MaterialPageRoute'],
            height: 300,
            child: const HeroAnimationDemo(),
          ),
          const SizedBox(height: 16),

          // 8. Hero网格
          DemoCard(
            title: 'Hero 网格',
            description: '多个Hero元素演示',
            difficulty: 3,
            tags: const ['多Hero', '网格布局'],
            height: 250,
            child: const HeroGridDemo(),
          ),
          const SizedBox(height: 16),

          // 9. 动画列表
          DemoCard(
            title: '动画列表',
            description: '使用 AnimatedList 创建列表动画',
            difficulty: 3,
            tags: const ['AnimatedList', 'insertItem', 'removeItem'],
            height: 400,
            child: const AnimatedListDemo(),
          ),
          const SizedBox(height: 16),

          // 10. 形状变换
          DemoCard(
            title: '形状变换',
            description: '使用 CustomPainter 创建形状变换动画',
            difficulty: 4,
            tags: const ['CustomPainter', 'Path', '路径插值'],
            height: 300,
            child: const MorphingShapes(),
          ),
          const SizedBox(height: 16),

          // 11. 简单形状变换
          DemoCard(
            title: '圆形到方形',
            description: '简单的形状变换效果',
            difficulty: 3,
            tags: const ['BorderRadius', '动画插值'],
            height: 250,
            child: const SimpleShapeMorph(),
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
      color: Colors.purple.shade50,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.layers,
                  color: Colors.purple.shade700,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Text(
                  '中级动画学习',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.purple.shade900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              '中级动画组合多个基础动画创建复杂效果。'
              '掌握交错动画、序列动画和Hero动画是进阶的关键。',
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
                _buildKeyPoint('Interval'),
                _buildKeyPoint('addStatusListener'),
                _buildKeyPoint('Hero'),
                _buildKeyPoint('AnimatedList'),
                _buildKeyPoint('CustomPainter'),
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
        color: Colors.purple.shade100,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.purple.shade300),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: Colors.purple.shade900,
        ),
      ),
    );
  }

  /// 构建学习总结卡片
  Widget _buildSummaryCard() {
    return Card(
      color: Colors.orange.shade50,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.school,
                  color: Colors.orange.shade700,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Text(
                  '进阶要点',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange.shade900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildSummaryPoint(
              '1. 交错动画',
              '使用单个Controller+Interval实现多个元素的时序动画',
            ),
            _buildSummaryPoint(
              '2. 序列动画',
              '通过 addStatusListener 监听状态，实现动画链式执行',
            ),
            _buildSummaryPoint(
              '3. Hero 动画',
              '使用相同 tag 在页面间创建共享元素过渡',
            ),
            _buildSummaryPoint(
              '4. AnimatedList',
              '使用 GlobalKey 控制列表项的插入和删除动画',
            ),
            _buildSummaryPoint(
              '5. CustomPainter',
              '结合动画创建复杂的自定义图形变换效果',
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
            color: Colors.orange.shade700,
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
