import 'package:flutter/material.dart';
import '../core/widgets/demo_card.dart';
import '../animations/gestures/swipe_to_delete.dart';
import '../animations/gestures/interactive_viewer.dart';
import '../animations/ui_effects/ripple_effect.dart';
import '../animations/ui_effects/shimmer_loading.dart';

/// 手势交互和UI特效展示页面
///
/// 展示手势交互和UI特效组件：
/// 1. SwipeToDelete - 滑动删除
/// 2. InteractiveViewer - 交互式查看器
/// 3. RippleEffect - 涟漪效果
/// 4. ShimmerLoading - 闪光加载
class GesturesAndEffectsScreen extends StatelessWidget {
  const GesturesAndEffectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('手势交互 & UI特效'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 页面说明
          _buildIntroCard(),
          const SizedBox(height: 24),

          // === 手势交互动画 ===
          _buildSectionTitle('手势交互动画'),
          const SizedBox(height: 16),

          // 1. 滑动删除
          DemoCard(
            title: '简单滑动删除',
            description: '使用 Dismissible 实现滑动删除',
            difficulty: 2,
            tags: const ['Dismissible', 'onDismissed'],
            height: 400,
            child: const SimpleSwipeToDelete(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '自定义滑动删除',
            description: '向右完成，向左删除',
            difficulty: 3,
            tags: const ['confirmDismiss', '双向操作'],
            height: 400,
            child: const CustomSwipeToDelete(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '手动控制滑动',
            description: '自定义拖动和回弹逻辑',
            difficulty: 4,
            tags: const ['GestureDetector', '阈值触发'],
            height: 350,
            child: const ManualSwipeToDelete(),
          ),
          const SizedBox(height: 16),

          // 2. 交互式查看器
          DemoCard(
            title: '简单交互式查看器',
            description: '双指捏合缩放，单指拖动平移',
            difficulty: 2,
            tags: const ['InteractiveViewer', 'minScale', 'maxScale'],
            height: 400,
            child: const SimpleInteractiveViewer(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '图片缩放查看器',
            description: '带缩放控制和重置功能',
            difficulty: 3,
            tags: const ['TransformationController', '实时显示'],
            height: 420,
            child: const ImageZoomViewer(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '自定义平移缩放',
            description: '手动处理 ScaleUpdateDetails',
            difficulty: 4,
            tags: const ['GestureDetector', 'onScaleUpdate'],
            height: 480,
            child: const CustomPanZoom(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '双击缩放',
            description: '双击切换缩放状态',
            difficulty: 2,
            tags: const ['onDoubleTap', '动画过渡'],
            height: 300,
            child: const DoubleTapZoom(),
          ),
          const SizedBox(height: 24),

          // === UI特效动画 ===
          _buildSectionTitle('UI特效动画'),
          const SizedBox(height: 16),

          // 3. 涟漪效果
          DemoCard(
            title: '简单涟漪',
            description: '点击产生单个涟漪扩散',
            difficulty: 3,
            tags: const ['CustomPainter', '圆形扩散'],
            height: 350,
            child: const SimpleRipple(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '多重涟漪',
            description: '多个涟漪依次扩散',
            difficulty: 3,
            tags: const ['多层动画', '延迟效果'],
            height: 350,
            child: const MultiRipple(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '连续涟漪',
            description: '雷达扫描效果',
            difficulty: 3,
            tags: const ['循环动画', '透明度渐变'],
            height: 300,
            child: const ContinuousRipple(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: 'Ink涟漪效果',
            description: 'Material Design 风格',
            difficulty: 2,
            tags: const ['InkWell', 'Material'],
            height: 300,
            child: const InkRippleDemo(),
          ),
          const SizedBox(height: 16),

          // 4. 闪光加载
          DemoCard(
            title: '简单闪光效果',
            description: '卡片骨架屏加载',
            difficulty: 3,
            tags: const ['Shimmer', 'LinearGradient'],
            height: 330,
            child: const SimpleShimmerDemo(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '闪光列表',
            description: '列表加载骨架屏',
            difficulty: 3,
            tags: const ['ListView', '骨架屏'],
            height: 400,
            child: const ShimmerListDemo(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '闪光卡片',
            description: '个人信息卡片加载',
            difficulty: 3,
            tags: const ['复杂布局', '自定义颜色'],
            height: 330,
            child: const ShimmerCardDemo(),
          ),
          const SizedBox(height: 16),

          DemoCard(
            title: '加载状态切换',
            description: '切换加载和内容状态',
            difficulty: 3,
            tags: const ['AnimatedSwitcher', '状态管理'],
            height: 250,
            child: const LoadingStateDemo(),
          ),
          const SizedBox(height: 24),

          // 学习总结
          _buildSummaryCard(),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
    );
  }

  /// 构建介绍卡片
  Widget _buildIntroCard() {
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
                  Icons.touch_app,
                  color: Colors.green.shade700,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Text(
                  '交互与特效',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.green.shade900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text(
              '手势交互和UI特效是提升用户体验的关键。'
              '本节涵盖滑动、缩放、涟漪、加载等常用效果。',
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
                _buildKeyPoint('手势识别'),
                _buildKeyPoint('视觉反馈'),
                _buildKeyPoint('加载状态'),
                _buildKeyPoint('用户体验'),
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
        color: Colors.green.shade100,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.green.shade300),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: Colors.green.shade900,
        ),
      ),
    );
  }

  /// 构建学习总结卡片
  Widget _buildSummaryCard() {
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
                  Icons.lightbulb,
                  color: Colors.blue.shade700,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Text(
                  '关键技术要点',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue.shade900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildSummaryPoint(
              '1. Dismissible',
              '快速实现滑动删除，支持双向滑动和确认回调',
            ),
            _buildSummaryPoint(
              '2. InteractiveViewer',
              'Flutter内置组件，轻松实现缩放和平移',
            ),
            _buildSummaryPoint(
              '3. GestureDetector',
              '底层手势检测，可实现任意自定义交互',
            ),
            _buildSummaryPoint(
              '4. CustomPainter + 动画',
              '绘制涟漪扩散等复杂视觉效果',
            ),
            _buildSummaryPoint(
              '5. Shimmer + ShaderMask',
              '使用渐变着色器实现闪光加载效果',
            ),
            _buildSummaryPoint(
              '6. 骨架屏设计',
              '在内容加载时提供清晰的结构预览，提升感知性能',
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
            color: Colors.blue.shade700,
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
