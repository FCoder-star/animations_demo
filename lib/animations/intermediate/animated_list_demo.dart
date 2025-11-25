import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// AnimatedListDemo - 动画列表演示
///
/// 演示如何使用 AnimatedList 创建带动画的列表项插入和删除效果。
///
/// 核心概念：
/// - AnimatedList: 支持动画的列表组件
/// - GlobalKey<AnimatedListState>: 控制列表状态
/// - insertItem/removeItem: 插入和删除项目
///
class AnimatedListDemo extends StatefulWidget {
  const AnimatedListDemo({super.key});

  @override
  State<AnimatedListDemo> createState() => _AnimatedListDemoState();
}

class _AnimatedListDemoState extends State<AnimatedListDemo> {
  final GlobalKey<AnimatedListState> _listKey = GlobalKey<AnimatedListState>();
  final List<String> _items = ['项目 1'];
  int _nextItem = 1;

  void _addItem() {
    final index = _items.length;
    _items.insert(index, '项目 $_nextItem');
    _listKey.currentState?.insertItem(index);
    _nextItem++;
  }

  void _removeItem(int index) {
    final removedItem = _items[index];
    _items.removeAt(index);

    _listKey.currentState?.removeItem(
      index,
      (context, animation) => _buildItem(removedItem, animation, index),
    );
  }

  Widget _buildItem(String item, Animation<double> animation, int index) {
    return SizeTransition(
      sizeFactor: animation,
      child: FadeTransition(
        opacity: animation,
        child: Card(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: AppColors.demoRainbow[index % AppColors.demoRainbow.length],
              child: Text('${index + 1}'),
            ),
            title: Text(item),
            trailing: IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () => _removeItem(index),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: AnimatedList(
            physics: NeverScrollableScrollPhysics(),
            key: _listKey,
            initialItemCount: _items.length,
            itemBuilder: (context, index, animation) {
              return _buildItem(_items[index], animation, index);
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: ElevatedButton.icon(
            onPressed: _addItem,
            icon: const Icon(Icons.add),
            label: const Text('添加项目'),
          ),
        ),
      ],
    );
  }
}
