import 'package:flutter/material.dart';
import '../core/widgets/demo_card.dart';
import '../animations/advanced/physics_spring.dart';
import '../animations/advanced/physics_friction.dart';
import '../animations/advanced/custom_painter_wave.dart';
import '../animations/advanced/particle_system.dart';
import '../animations/advanced/liquid_swipe.dart';
import '../animations/advanced/elastic_animation.dart';

/// 高级动画展示页面
///
/// 展示 6 个高级动画组件：
/// 1. PhysicsSpring - 弹簧物理动画
/// 2. PhysicsFriction - 摩擦物理动画
/// 3. CustomPainterWave - 波浪动画
/// 4. ParticleSystem - 粒子系统
/// 5. LiquidSwipe - 液态滑动
/// 6. ElasticAnimation - 弹性动画
class AdvancedAnimationsScreen extends StatelessWidget {
  const AdvancedAnimationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('高级动画'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 页面说明
          _buildIntroCard(),
          const SizedBox(height: 24),

          // === 1. PhysicsSpring - 弹簧物理动画 ===
          DemoCard(
            title: '弹簧弹跳',
            description: '使用 SpringSimulation 创建弹簧效果',
            difficulty: 4,
            tags: const ['SpringSimulation', 'mass', 'stiffness', 'damping'],
            height: 500,
            child: const SpringBounceDemo(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '可拖拽弹簧',
            description: '拖动球体，松手后会弹回中心',
            difficulty: 4,
            tags: const ['拖拽', '弹簧回弹'],
            height: 400,
            child: const DraggableSpringDemo(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '自定义弹簧参数',
            description: '调节质量、刚度、阻尼参数',
            difficulty: 4,
            tags: const ['交互式调节', '实时预览'],
            height: 520,
            child: const CustomSpringDemo(),
          ),
          const SizedBox(height: 16),

          // === 2. PhysicsFriction - 摩擦物理动画 ===
          DemoCard(
            title: '摩擦滚动',
            description: '演示不同摩擦系数的滚动效果',
            difficulty: 4,
            tags: const ['FrictionSimulation', 'drag', 'velocity'],
            height: 500,
            child: const FrictionScrollDemo(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '投掷球',
            description: '水平投掷球的减速效果',
            difficulty: 4,
            tags: const ['摩擦减速', '可调参数'],
            height: 500,
            child: const ThrowingBallDemo(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '自定义摩擦动画',
            description: '火箭上升并减速',
            difficulty: 4,
            tags: const ['旋转', '重力'],
            height: 480,
            child: const CustomFrictionDemo(),
          ),
          const SizedBox(height: 16),

          // === 3. CustomPainterWave - 波浪动画 ===
          DemoCard(
            title: '简单波浪',
            description: '使用正弦函数创建波浪',
            difficulty: 3,
            tags: const ['CustomPainter', 'sin', 'Path'],
            height: 250,
            child: const SimpleWaveDemo(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '多层波浪',
            description: '3层波浪叠加产生深度感',
            difficulty: 4,
            tags: const ['多层叠加', '不同速度'],
            height: 300,
            child: const MultiWaveDemo(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '交互式波浪',
            description: '调节频率、振幅、速度',
            difficulty: 4,
            tags: const ['实时调节', '3个参数'],
            height: 450,
            child: const InteractiveWaveDemo(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '圆形扩散波浪',
            description: '同心圆波浪扩散效果',
            difficulty: 4,
            tags: const ['圆形', '扩散', '透明度'],
            height: 300,
            child: const CircularWaveDemo(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '加载波浪',
            description: '水位上升的加载效果',
            difficulty: 4,
            tags: const ['加载动画', '百分比'],
            height: 380,
            child: const LoadingWaveDemo(),
          ),
          const SizedBox(height: 16),

          // === 4. ParticleSystem - 粒子系统 ===
          DemoCard(
            title: '爆炸粒子',
            description: '点击产生爆炸效果',
            difficulty: 5,
            tags: const ['粒子系统', '重力', '径向发射'],
            height: 350,
            child: const ExplosionParticles(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '飘雪效果',
            description: '持续生成的雪花粒子',
            difficulty: 4,
            tags: const ['连续生成', '水平摆动'],
            height: 300,
            child: const SnowParticles(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '烟花效果',
            description: '自动发射的绚丽烟花',
            difficulty: 5,
            tags: const ['圆形爆炸', '多色', '重力'],
            height: 350,
            child: const FireworksDemo(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '彩纸庆祝',
            description: '点击按钮触发彩纸效果',
            difficulty: 5,
            tags: const ['矩形粒子', '旋转', '重力'],
            height: 350,
            child: const ConfettiDemo(),
          ),
          const SizedBox(height: 16),

          // === 5. LiquidSwipe - 液态滑动 ===
          DemoCard(
            title: '液态滑动',
            description: '向左滑动切换页面',
            difficulty: 5,
            tags: const ['CustomClipper', 'Bezier', '手势'],
            height: 450,
            child: const LiquidSwipeDemo(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '简单液态效果',
            description: '自动往返的液态过渡',
            difficulty: 4,
            tags: const ['自动动画', '双页切换'],
            height: 300,
            child: const SimpleLiquidDemo(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '交互式液态',
            description: '调节进度和波浪强度',
            difficulty: 4,
            tags: const ['实时调节', '日月切换'],
            height: 480,
            child: const InteractiveLiquidDemo(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '波浪揭示',
            description: '点击按钮显示/隐藏内容',
            difficulty: 4,
            tags: const ['按钮触发', '锁定/解锁'],
            height: 350,
            child: const WaveRevealDemo(),
          ),
          const SizedBox(height: 16),

          // === 6. ElasticAnimation - 弹性动画 ===
          DemoCard(
            title: '弹性按钮',
            description: '点击时产生弹性反馈',
            difficulty: 3,
            tags: const ['Curves.elasticOut', '按钮交互'],
            height: 250,
            child: const ElasticButtonDemo(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '弹性菜单',
            description: '菜单项依次弹性展开',
            difficulty: 4,
            tags: const ['交错', 'Interval', '4个菜单项'],
            height: 400,
            child: const ElasticMenuDemo(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '弹性图标',
            description: '4个图标依次弹出',
            difficulty: 3,
            tags: const ['交错出现', '统一触发'],
            height: 250,
            child: const ElasticIconDemo(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '自定义弹性曲线',
            description: '切换不同弹性曲线效果',
            difficulty: 3,
            tags: const ['elasticIn', 'elasticOut', 'elasticInOut'],
            height: 380,
            child: const CustomElasticDemo(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '弹性拖拽',
            description: '拖动卡片，松手弹性回弹',
            difficulty: 4,
            tags: const ['拖拽', '弹性回弹'],
            height: 300,
            child: const ElasticDragDemo(),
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
      color: Colors.orange.shade50,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.rocket_launch,
                  color: Colors.orange.shade700,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Text(
                  '高级动画学习',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.orange.shade900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              '高级动画涉及物理模拟、自定义绘制和复杂交互。'
              '掌握这些技术可以创建专业级的动画效果。',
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
                _buildKeyPoint('物理模拟'),
                _buildKeyPoint('CustomPainter'),
                _buildKeyPoint('粒子系统'),
                _buildKeyPoint('手势交互'),
                _buildKeyPoint('性能优化'),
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
        color: Colors.orange.shade100,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.orange.shade300),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: Colors.orange.shade900,
        ),
      ),
    );
  }

  /// 构建学习总结卡片
  Widget _buildSummaryCard() {
    return Card(
      color: Colors.deepPurple.shade50,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.emoji_events,
                  color: Colors.deepPurple.shade700,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Text(
                  '高级技术要点',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple.shade900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildSummaryPoint(
              '1. 物理模拟',
              'SpringSimulation 和 FrictionSimulation 创建真实的物理效果',
            ),
            _buildSummaryPoint(
              '2. CustomPainter',
              '使用 Canvas API 绘制复杂图形和动画',
            ),
            _buildSummaryPoint(
              '3. 粒子系统',
              '管理大量粒子的生命周期，实现爆炸、雪花等特效',
            ),
            _buildSummaryPoint(
              '4. 自定义裁剪',
              '通过 CustomClipper 和贝塞尔曲线创建液态效果',
            ),
            _buildSummaryPoint(
              '5. 弹性曲线',
              '使用 Curves.elastic* 系列曲线增强交互反馈',
            ),
            _buildSummaryPoint(
              '6. 性能优化',
              '合理使用 RepaintBoundary 和 const 优化性能',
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
            color: Colors.deepPurple.shade700,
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
