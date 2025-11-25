import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../core/constants/app_colors.dart';

/// AnimatedMenu - 动画菜单
///
/// 综合示例：展示如何结合多种动画创建复杂的菜单效果
///
/// 使用的动画技术：
/// - Staggered Animation - 交错动画
/// - Scale + Fade - 缩放和透明度
/// - Rotation - 旋转动画
/// - Elastic Curve - 弹性曲线
///

/// FloatingMenu - 浮动菜单
class FloatingMenu extends StatefulWidget {
  const FloatingMenu({super.key});

  @override
  State<FloatingMenu> createState() => _FloatingMenuState();
}

class _FloatingMenuState extends State<FloatingMenu>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isExpanded = false;

  final List<MenuItem> _menuItems = [
    MenuItem(Icons.home, '首页', Colors.blue),
    MenuItem(Icons.search, '搜索', Colors.green),
    MenuItem(Icons.favorite, '收藏', Colors.red),
    MenuItem(Icons.person, '我的', Colors.orange),
    MenuItem(Icons.settings, '设置', Colors.purple),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleMenu() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
    if (_isExpanded) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // 菜单项
          ..._menuItems.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            return _buildMenuItem(item, index);
          }),
          // 中心按钮
          _buildCenterButton(),
        ],
      ),
    );
  }

  Widget _buildMenuItem(MenuItem item, int index) {
    final animation = CurvedAnimation(
      parent: _controller,
      curve: Interval(
        index * 0.1,
        0.5 + index * 0.1,
        curve: Curves.elasticOut,
      ),
    );

    // 计算圆形排列位置
    final angle = (index / _menuItems.length) * 2 * math.pi - math.pi / 2;
    final radius = 120.0;

    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final scale = animation.value;
        final x = math.cos(angle) * radius * scale;
        final y = math.sin(angle) * radius * scale;

        return Transform.translate(
          offset: Offset(x, y),
          child: Transform.scale(
            scale: scale,
            child: Opacity(
              opacity: scale.clamp(0.0, 1.0),
              child: child,
            ),
          ),
        );
      },
      child: Material(
        color: item.color,
        shape: const CircleBorder(),
        elevation: 8,
        child: InkWell(
          onTap: () {},
          customBorder: const CircleBorder(),
          child: Container(
            width: 56,
            height: 56,
            padding: const EdgeInsets.all(12),
            child: Icon(item.icon, color: Colors.white, size: 24),
          ),
        ),
      ),
    );
  }

  Widget _buildCenterButton() {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.rotate(
          angle: _controller.value * math.pi / 4,
          child: child,
        );
      },
      child: Material(
        color: Colors.indigo,
        shape: const CircleBorder(),
        elevation: 12,
        child: InkWell(
          onTap: _toggleMenu,
          customBorder: const CircleBorder(),
          child: Container(
            width: 70,
            height: 70,
            padding: const EdgeInsets.all(16),
            child: const Icon(Icons.add, color: Colors.white, size: 32),
          ),
        ),
      ),
    );
  }
}

/// BottomNavMenu - 底部导航菜单
class BottomNavMenu extends StatefulWidget {
  const BottomNavMenu({super.key});

  @override
  State<BottomNavMenu> createState() => _BottomNavMenuState();
}

class _BottomNavMenuState extends State<BottomNavMenu> {
  int _selectedIndex = 0;

  final List<NavItem> _navItems = [
    NavItem(Icons.home, '首页'),
    NavItem(Icons.explore, '发现'),
    NavItem(Icons.add_circle, '发布'),
    NavItem(Icons.message, '消息'),
    NavItem(Icons.person, '我的'),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _navItems[_selectedIndex].icon,
                  size: 64,
                  color: Colors.indigo,
                ),
                const SizedBox(height: 16),
                Text(
                  _navItems[_selectedIndex].label,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
        Container(
          height: 70,
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: _navItems.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final isSelected = _selectedIndex == index;

              return _buildNavItem(item, index, isSelected);
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildNavItem(NavItem item, int index, bool isSelected) {
    return InkWell(
      onTap: () {
        setState(() {
          _selectedIndex = index;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedScale(
              scale: isSelected ? 1.2 : 1.0,
              duration: const Duration(milliseconds: 300),
              curve: Curves.elasticOut,
              child: Icon(
                item.icon,
                color: isSelected ? Colors.indigo : Colors.grey,
                size: 28,
              ),
            ),
            const SizedBox(height: 4),
            AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 300),
              style: TextStyle(
                fontSize: isSelected ? 12 : 10,
                color: isSelected ? Colors.indigo : Colors.grey,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              child: Text(item.label),
            ),
          ],
        ),
      ),
    );
  }
}

/// SideDrawerMenu - 侧边抽屉菜单
class SideDrawerMenu extends StatefulWidget {
  const SideDrawerMenu({super.key});

  @override
  State<SideDrawerMenu> createState() => _SideDrawerMenuState();
}

class _SideDrawerMenuState extends State<SideDrawerMenu>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isOpen = false;

  final List<DrawerItem> _drawerItems = [
    DrawerItem(Icons.dashboard, '仪表盘', Colors.blue),
    DrawerItem(Icons.analytics, '数据分析', Colors.green),
    DrawerItem(Icons.notifications, '通知', Colors.orange),
    DrawerItem(Icons.settings, '设置', Colors.purple),
    DrawerItem(Icons.help, '帮助', Colors.red),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleDrawer() {
    setState(() {
      _isOpen = !_isOpen;
    });
    if (_isOpen) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400,
      child: Stack(
        children: [
          // 主内容区
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Colors.blue.shade100, Colors.purple.shade100],
              ),
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    '主内容区',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: _toggleDrawer,
                    icon: const Icon(Icons.menu),
                    label: Text(_isOpen ? '关闭菜单' : '打开菜单'),
                  ),
                ],
              ),
            ),
          ),
          // 侧边抽屉
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(-250 * (1 - _controller.value), 0),
                child: child,
              );
            },
            child: Container(
              width: 250,
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    height: 120,
                    decoration: const BoxDecoration(
                      gradient: AppColors.gradientBlue,
                    ),
                    child: const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 30,
                            backgroundColor: Colors.white,
                            child: Icon(Icons.person, size: 40, color: Colors.blue),
                          ),
                          SizedBox(height: 8),
                          Text(
                            '用户名',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemCount: _drawerItems.length,
                      itemBuilder: (context, index) {
                        final item = _drawerItems[index];
                        final animation = CurvedAnimation(
                          parent: _controller,
                          curve: Interval(
                            index * 0.1,
                            0.5 + index * 0.1,
                            curve: Curves.easeOut,
                          ),
                        );

                        return AnimatedBuilder(
                          animation: animation,
                          builder: (context, child) {
                            return Transform.translate(
                              offset: Offset(-50 * (1 - animation.value), 0),
                              child: Opacity(
                                opacity: animation.value.clamp(0.0, 1.0),
                                child: child,
                              ),
                            );
                          },
                          child: ListTile(
                            leading: Icon(item.icon, color: item.color),
                            title: Text(item.label),
                            onTap: () {},
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 数据模型
class MenuItem {
  final IconData icon;
  final String label;
  final Color color;

  MenuItem(this.icon, this.label, this.color);
}

class NavItem {
  final IconData icon;
  final String label;

  NavItem(this.icon, this.label);
}

class DrawerItem {
  final IconData icon;
  final String label;
  final Color color;

  DrawerItem(this.icon, this.label, this.color);
}
