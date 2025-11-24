import 'package:flutter/material.dart';

/// 应用颜色常量
///
/// 集中管理项目中使用的颜色配置
/// 便于统一风格和主题切换
class AppColors {
  AppColors._(); // 私有构造函数，防止实例化

  // ==================== 主题色 ====================

  /// 主色调 - 深蓝色
  static const Color primary = Color(0xFF2196F3);

  /// 主色调 - 深色变体
  static const Color primaryDark = Color(0xFF1976D2);

  /// 主色调 - 浅色变体
  static const Color primaryLight = Color(0xFF64B5F6);

  /// 次要色 - 橙色
  static const Color secondary = Color(0xFFFF9800);

  /// 次要色 - 深色变体
  static const Color secondaryDark = Color(0xFFF57C00);

  /// 次要色 - 浅色变体
  static const Color secondaryLight = Color(0xFFFFB74D);

  // ==================== 功能色 ====================

  /// 成功色 - 绿色
  static const Color success = Color(0xFF4CAF50);

  /// 警告色 - 黄色
  static const Color warning = Color(0xFFFFC107);

  /// 错误色 - 红色
  static const Color error = Color(0xFFF44336);

  /// 信息色 - 蓝色
  static const Color info = Color(0xFF2196F3);

  // ==================== 中性色 ====================

  /// 白色
  static const Color white = Color(0xFFFFFFFF);

  /// 黑色
  static const Color black = Color(0xFF000000);

  /// 灰色 - 深
  static const Color greyDark = Color(0xFF424242);

  /// 灰色 - 中
  static const Color greyMedium = Color(0xFF9E9E9E);

  /// 灰色 - 浅
  static const Color greyLight = Color(0xFFE0E0E0);

  /// 灰色 - 超浅（背景色）
  static const Color greyExtraLight = Color(0xFFF5F5F5);

  // ==================== 渐变色 ====================

  /// 蓝色渐变
  static const LinearGradient gradientBlue = LinearGradient(
    colors: [Color(0xFF2196F3), Color(0xFF64B5F6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// 紫色渐变
  static const LinearGradient gradientPurple = LinearGradient(
    colors: [Color(0xFF9C27B0), Color(0xFFBA68C8)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// 橙色渐变
  static const LinearGradient gradientOrange = LinearGradient(
    colors: [Color(0xFFFF9800), Color(0xFFFFB74D)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// 绿色渐变
  static const LinearGradient gradientGreen = LinearGradient(
    colors: [Color(0xFF4CAF50), Color(0xFF81C784)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// 粉色渐变
  static const LinearGradient gradientPink = LinearGradient(
    colors: [Color(0xFFE91E63), Color(0xFFF48FB1)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// 日落渐变
  static const LinearGradient gradientSunset = LinearGradient(
    colors: [Color(0xFFFF5722), Color(0xFFFFC107)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // ==================== 动画演示色 ====================

  /// 动画演示 - 蓝色系列
  static const List<Color> demoBlues = [
    Color(0xFF1976D2),
    Color(0xFF2196F3),
    Color(0xFF42A5F5),
    Color(0xFF64B5F6),
  ];

  /// 动画演示 - 彩虹色系列
  static const List<Color> demoRainbow = [
    Color(0xFFF44336), // 红
    Color(0xFFFF9800), // 橙
    Color(0xFFFFC107), // 黄
    Color(0xFF4CAF50), // 绿
    Color(0xFF2196F3), // 蓝
    Color(0xFF9C27B0), // 紫
  ];

  /// 动画演示 - 暖色系列
  static const List<Color> demoWarm = [
    Color(0xFFFF5722),
    Color(0xFFFF9800),
    Color(0xFFFFC107),
  ];

  /// 动画演示 - 冷色系列
  static const List<Color> demoCool = [
    Color(0xFF2196F3),
    Color(0xFF00BCD4),
    Color(0xFF009688),
  ];

  // ==================== 背景色 ====================

  /// 页面背景色 - 浅色模式
  static const Color backgroundLight = Color(0xFFFAFAFA);

  /// 卡片背景色 - 浅色模式
  static const Color cardBackgroundLight = Color(0xFFFFFFFF);

  /// 页面背景色 - 深色模式
  static const Color backgroundDark = Color(0xFF121212);

  /// 卡片背景色 - 深色模式
  static const Color cardBackgroundDark = Color(0xFF1E1E1E);

  // ==================== 文本色 ====================

  /// 主要文本色 - 浅色模式
  static const Color textPrimaryLight = Color(0xFF212121);

  /// 次要文本色 - 浅色模式
  static const Color textSecondaryLight = Color(0xFF757575);

  /// 提示文本色 - 浅色模式
  static const Color textHintLight = Color(0xFFBDBDBD);

  /// 主要文本色 - 深色模式
  static const Color textPrimaryDark = Color(0xFFFFFFFF);

  /// 次要文本色 - 深色模式
  static const Color textSecondaryDark = Color(0xFFB0B0B0);

  /// 提示文本色 - 深色模式
  static const Color textHintDark = Color(0xFF757575);

  // ==================== 阴影色 ====================

  /// 阴影色 - 浅
  static const Color shadowLight = Color(0x1A000000);

  /// 阴影色 - 中
  static const Color shadowMedium = Color(0x33000000);

  /// 阴影色 - 深
  static const Color shadowDark = Color(0x66000000);

  // ==================== 透明色 ====================

  /// 完全透明
  static const Color transparent = Color(0x00000000);

  /// 半透明黑色（遮罩）
  static const Color overlay = Color(0x80000000);

  /// 半透明白色
  static const Color whiteOverlay = Color(0x80FFFFFF);
}
