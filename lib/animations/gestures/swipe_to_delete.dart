import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// SwipeToDelete - 滑动删除动画
///
/// 演示如何使用 Dismissible 和自定义手势创建滑动删除效果。
///
/// 核心概念：
/// - Dismissible: Flutter内置的滑动删除组件
/// - DragUpdateDetails: 手势更新信息
/// - AnimationController: 动画控制
///
/// 应用场景：
/// - 列表项删除
/// - 邮件应用
/// - 待办事项
/// - 购物车管理
///

/// SimpleSwipeToDelete - 简单滑动删除
class SimpleSwipeToDelete extends StatefulWidget {
  const SimpleSwipeToDelete({super.key});

  @override
  State<SimpleSwipeToDelete> createState() => _SimpleSwipeToDeleteState();
}

class _SimpleSwipeToDeleteState extends State<SimpleSwipeToDelete> {
  final List<String> _items = List.generate(5, (index) => '项目 ${index + 1}');

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          '向左或向右滑动删除',
          style: TextStyle(fontSize: 14, color: Colors.grey),
        ),
        const SizedBox(height: 16),
        Container(
          height: 300,
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            itemCount: _items.length,
            itemBuilder: (context, index) {
              final item = _items[index];
              return Dismissible(
                key: ValueKey(item),
                background: Container(
                  color: Colors.red,
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.only(left: 20),
                  child: const Icon(Icons.delete, color: Colors.white, size: 32),
                ),
                secondaryBackground: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  child: const Icon(Icons.delete, color: Colors.white, size: 32),
                ),
                onDismissed: (direction) {
                  setState(() {
                    _items.removeAt(index);
                  });
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('$item 已删除')),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.blue,
                        child: Text('${index + 1}'),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        item,
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

/// CustomSwipeToDelete - 自定义滑动删除
class CustomSwipeToDelete extends StatefulWidget {
  const CustomSwipeToDelete({super.key});

  @override
  State<CustomSwipeToDelete> createState() => _CustomSwipeToDeleteState();
}

class _CustomSwipeToDeleteState extends State<CustomSwipeToDelete> {
  final List<TodoItem> _items = [
    TodoItem('完成项目报告', Icons.work, Colors.blue),
    TodoItem('购买groceries', Icons.shopping_cart, Colors.green),
    TodoItem('健身锻炼', Icons.fitness_center, Colors.orange),
    TodoItem('阅读书籍', Icons.book, Colors.purple),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          '向右滑动完成，向左滑动删除',
          style: TextStyle(fontSize: 14, color: Colors.grey),
        ),
        const SizedBox(height: 16),
        Container(
          height: 300,
          decoration: BoxDecoration(
            color: Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            itemCount: _items.length,
            itemBuilder: (context, index) {
              final item = _items[index];
              return Dismissible(
                key: ValueKey(item.title),
                confirmDismiss: (direction) async {
                  if (direction == DismissDirection.startToEnd) {
                    // 向右滑动 - 标记为完成
                    setState(() {
                      item.isCompleted = !item.isCompleted;
                    });
                    return false; // 不删除
                  }
                  // 向左滑动 - 确认删除
                  return true;
                },
                background: Container(
                  color: Colors.green,
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.only(left: 20),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.check, color: Colors.white, size: 32),
                      Text('完成', style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
                secondaryBackground: Container(
                  color: Colors.red,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.delete, color: Colors.white, size: 32),
                      Text('删除', style: TextStyle(color: Colors.white)),
                    ],
                  ),
                ),
                onDismissed: (direction) {
                  setState(() {
                    _items.removeAt(index);
                  });
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        item.icon,
                        color: item.isCompleted ? Colors.grey : item.color,
                        size: 32,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          item.title,
                          style: TextStyle(
                            fontSize: 16,
                            decoration: item.isCompleted
                                ? TextDecoration.lineThrough
                                : null,
                            color: item.isCompleted ? Colors.grey : Colors.black,
                          ),
                        ),
                      ),
                      if (item.isCompleted)
                        const Icon(Icons.check_circle, color: Colors.green),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

/// ManualSwipeToDelete - 手动控制滑动删除
class ManualSwipeToDelete extends StatefulWidget {
  const ManualSwipeToDelete({super.key});

  @override
  State<ManualSwipeToDelete> createState() => _ManualSwipeToDeleteState();
}

class _ManualSwipeToDeleteState extends State<ManualSwipeToDelete>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  double _dragExtent = 0.0;
  final double _threshold = 100.0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onHorizontalDragUpdate(DragUpdateDetails details) {
    setState(() {
      _dragExtent = (_dragExtent + details.delta.dx).clamp(-150.0, 150.0);
    });
  }

  void _onHorizontalDragEnd(DragEndDetails details) {
    if (_dragExtent.abs() > _threshold) {
      // 超过阈值，执行删除动画
      _controller.forward().then((_) {
        setState(() {
          _dragExtent = 0.0;
        });
        _controller.reset();
      });
    } else {
      // 未超过阈值，回弹
      setState(() {
        _dragExtent = 0.0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          '拖动卡片超过阈值触发删除',
          style: TextStyle(fontSize: 14, color: Colors.grey),
        ),
        const SizedBox(height: 24),
        Stack(
          children: [
            // 背景操作按钮
            Container(
              height: 80,
              margin: const EdgeInsets.symmetric(horizontal: 24),
              decoration: BoxDecoration(
                color: _dragExtent > 0 ? Colors.green : Colors.red,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: _dragExtent > 0
                    ? MainAxisAlignment.start
                    : MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Icon(
                      _dragExtent > 0 ? Icons.check : Icons.delete,
                      color: Colors.white,
                      size: 32,
                    ),
                  ),
                ],
              ),
            ),
            // 可拖动的卡片
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                final opacity = 1.0 - _controller.value;
                final scale = 1.0 - _controller.value * 0.2;
                return Transform.translate(
                  offset: Offset(_dragExtent * (1 - _controller.value), 0),
                  child: Transform.scale(
                    scale: scale,
                    child: Opacity(
                      opacity: opacity,
                      child: child,
                    ),
                  ),
                );
              },
              child: GestureDetector(
                onHorizontalDragUpdate: _onHorizontalDragUpdate,
                onHorizontalDragEnd: _onHorizontalDragEnd,
                child: Container(
                  height: 80,
                  margin: const EdgeInsets.symmetric(horizontal: 24),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: AppColors.gradientBlue,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.drag_indicator, color: Colors.white),
                      SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          '拖动我试试',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Icon(Icons.arrow_forward, color: Colors.white),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          '当前偏移: ${_dragExtent.toStringAsFixed(0)}px',
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
        Text(
          '阈值: ${_threshold.toStringAsFixed(0)}px',
          style: const TextStyle(fontSize: 12, color: Colors.grey),
        ),
      ],
    );
  }
}

/// TodoItem - 待办事项数据模型
class TodoItem {
  final String title;
  final IconData icon;
  final Color color;
  bool isCompleted;

  TodoItem(this.title, this.icon, this.color, {this.isCompleted = false});
}
