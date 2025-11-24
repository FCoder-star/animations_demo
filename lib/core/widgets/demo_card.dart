import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// 统一的演示卡片组件
///
/// 用于在各个展示页面中统一展示动画示例
/// 提供一致的视觉风格和交互体验
class DemoCard extends StatelessWidget {
  /// 卡片标题
  final String title;

  /// 卡片描述
  final String? description;

  /// 难度级别（1-5星）
  final int difficulty;

  /// 核心概念标签
  final List<String>? tags;

  /// 动画演示内容
  final Widget child;

  /// 点击事件（可选）
  final VoidCallback? onTap;

  /// 卡片高度（可选）
  final double? height;

  /// 是否显示边框
  final bool showBorder;

  /// 是否显示阴影
  final bool showShadow;

  /// 背景渐变色（可选）
  final LinearGradient? gradient;

  const DemoCard({
    super.key,
    required this.title,
    this.description,
    this.difficulty = 1,
    this.tags,
    required this.child,
    this.onTap,
    this.height,
    this.showBorder = false,
    this.showShadow = true,
    this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: showShadow ? 4 : 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: showBorder
            ? const BorderSide(color: AppColors.greyLight, width: 1)
            : BorderSide.none,
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          height: height,
          decoration: gradient != null
              ? BoxDecoration(
                  gradient: gradient,
                  borderRadius: BorderRadius.circular(16),
                )
              : null,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 标题栏
              _buildHeader(),

              // 动画演示区域
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Center(child: child),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 构建卡片标题栏
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: gradient != null
            ? AppColors.white.withOpacity(0.1)
            : AppColors.greyExtraLight,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16),
          topRight: Radius.circular(16),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 标题和难度
          Row(
            children: [
              // 标题
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimaryLight,
                  ),
                ),
              ),

              // 难度指示器
              _buildDifficultyIndicator(),
            ],
          ),

          // 描述
          if (description != null) ...[
            const SizedBox(height: 8),
            Text(
              description!,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondaryLight,
              ),
            ),
          ],

          // 标签
          if (tags != null && tags!.isNotEmpty) ...[
            const SizedBox(height: 12),
            _buildTags(),
          ],
        ],
      ),
    );
  }

  /// 构建难度指示器
  Widget _buildDifficultyIndicator() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        5,
        (index) => Padding(
          padding: const EdgeInsets.only(left: 2),
          child: Icon(
            Icons.star,
            size: 16,
            color: index < difficulty
                ? AppColors.warning
                : AppColors.greyLight,
          ),
        ),
      ),
    );
  }

  /// 构建标签列表
  Widget _buildTags() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: tags!
          .map(
            (tag) => Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.primary.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: Text(
                tag,
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

/// 简化版演示卡片
///
/// 用于快速创建简单的动画演示
class SimpleDemoCard extends StatelessWidget {
  /// 卡片标题
  final String title;

  /// 动画演示内容
  final Widget child;

  /// 卡片高度
  final double height;

  const SimpleDemoCard({
    super.key,
    required this.title,
    required this.child,
    this.height = 200,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Container(
        height: height,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 标题
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimaryLight,
              ),
            ),
            const SizedBox(height: 16),

            // 动画演示区域
            Expanded(
              child: Center(child: child),
            ),
          ],
        ),
      ),
    );
  }
}

/// 带代码示例的演示卡片
///
/// 除了动画演示外，还可以显示代码片段
class DemoCardWithCode extends StatefulWidget {
  /// 卡片标题
  final String title;

  /// 卡片描述
  final String? description;

  /// 难度级别
  final int difficulty;

  /// 核心概念标签
  final List<String>? tags;

  /// 动画演示内容
  final Widget child;

  /// 代码片段
  final String? codeSnippet;

  const DemoCardWithCode({
    super.key,
    required this.title,
    this.description,
    this.difficulty = 1,
    this.tags,
    required this.child,
    this.codeSnippet,
  });

  @override
  State<DemoCardWithCode> createState() => _DemoCardWithCodeState();
}

class _DemoCardWithCodeState extends State<DemoCardWithCode> {
  bool _showCode = false;

  @override
  Widget build(BuildContext context) {
    return DemoCard(
      title: widget.title,
      description: widget.description,
      difficulty: widget.difficulty,
      tags: widget.tags,
      child: Column(
        children: [
          // 动画演示区域
          Expanded(
            child: _showCode
                ? _buildCodeView()
                : widget.child,
          ),

          // 切换按钮
          if (widget.codeSnippet != null) ...[
            const Divider(height: 1),
            _buildToggleButton(),
          ],
        ],
      ),
    );
  }

  /// 构建代码视图
  Widget _buildCodeView() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.greyDark,
        borderRadius: BorderRadius.circular(8),
      ),
      child: SingleChildScrollView(
        child: Text(
          widget.codeSnippet ?? '',
          style: const TextStyle(
            fontSize: 12,
            fontFamily: 'monospace',
            color: AppColors.white,
          ),
        ),
      ),
    );
  }

  /// 构建切换按钮
  Widget _buildToggleButton() {
    return TextButton.icon(
      onPressed: () {
        setState(() {
          _showCode = !_showCode;
        });
      },
      icon: Icon(
        _showCode ? Icons.visibility : Icons.code,
        size: 18,
      ),
      label: Text(
        _showCode ? '查看动画' : '查看代码',
        style: const TextStyle(fontSize: 14),
      ),
    );
  }
}

/// 可交互的演示卡片
///
/// 带有控制按钮，可以启动/停止/重置动画
class InteractiveDemoCard extends StatelessWidget {
  /// 卡片标题
  final String title;

  /// 卡片描述
  final String? description;

  /// 难度级别
  final int difficulty;

  /// 核心概念标签
  final List<String>? tags;

  /// 动画演示内容
  final Widget child;

  /// 播放回调
  final VoidCallback? onPlay;

  /// 停止回调
  final VoidCallback? onStop;

  /// 重置回调
  final VoidCallback? onReset;

  /// 当前是否正在播放
  final bool isPlaying;

  const InteractiveDemoCard({
    super.key,
    required this.title,
    this.description,
    this.difficulty = 1,
    this.tags,
    required this.child,
    this.onPlay,
    this.onStop,
    this.onReset,
    this.isPlaying = false,
  });

  @override
  Widget build(BuildContext context) {
    return DemoCard(
      title: title,
      description: description,
      difficulty: difficulty,
      tags: tags,
      child: Column(
        children: [
          // 动画演示区域
          Expanded(child: child),

          // 控制按钮
          const Divider(height: 1),
          _buildControlButtons(),
        ],
      ),
    );
  }

  /// 构建控制按钮
  Widget _buildControlButtons() {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // 播放/停止按钮
          IconButton(
            onPressed: isPlaying ? onStop : onPlay,
            icon: Icon(
              isPlaying ? Icons.pause : Icons.play_arrow,
              color: AppColors.primary,
            ),
            tooltip: isPlaying ? '停止' : '播放',
          ),

          const SizedBox(width: 8),

          // 重置按钮
          IconButton(
            onPressed: onReset,
            icon: const Icon(
              Icons.refresh,
              color: AppColors.secondary,
            ),
            tooltip: '重置',
          ),
        ],
      ),
    );
  }
}
