import 'package:flutter/animation.dart';

/// 动画常量配置
///
/// 集中管理项目中使用的动画持续时间、曲线等常量
/// 保持动画风格的一致性
class AnimationConstants {
  AnimationConstants._(); // 私有构造函数，防止实例化

  // ==================== 动画持续时间 ====================

  /// 微交互动画时长 (100-200ms)
  /// 适用场景：按钮点击、开关切换、小型图标动画
  static const Duration durationShort = Duration(milliseconds: 150);

  /// 标准动画时长 (300-500ms)
  /// 适用场景：卡片展开、列表项动画、对话框弹出
  static const Duration durationMedium = Duration(milliseconds: 400);

  /// 长动画时长 (500-800ms)
  /// 适用场景：复杂组合动画、页面转场
  static const Duration durationLong = Duration(milliseconds: 600);

  /// 超长动画时长 (800ms+)
  /// 适用场景：特殊效果、引导页动画
  static const Duration durationExtraLong = Duration(milliseconds: 1000);

  // ==================== 动画曲线 ====================

  /// 标准缓动曲线 - 通用场景
  /// Material Design 推荐，适合大多数过渡动画
  static const Curve curveStandard = Curves.fastOutSlowIn;

  /// 缓入缓出曲线 - 对称过渡
  /// 适用场景：往返动画、对称变换
  static const Curve curveEaseInOut = Curves.easeInOut;

  /// 缓入曲线 - 元素消失
  /// 适用场景：元素退出、隐藏动画
  static const Curve curveEaseIn = Curves.easeIn;

  /// 缓出曲线 - 元素出现
  /// 适用场景：元素进入、显示动画
  static const Curve curveEaseOut = Curves.easeOut;

  /// 弹跳曲线 - 活泼效果
  /// 适用场景：按钮反馈、强调动画
  static const Curve curveBounce = Curves.bounceOut;

  /// 弹性曲线 - 弹性效果
  /// 适用场景：对话框弹出、特殊强调
  static const Curve curveElastic = Curves.elasticOut;

  /// 减速曲线 - 自然停止
  /// 适用场景：滚动停止、拖拽释放
  static const Curve curveDecelerate = Curves.decelerate;

  // ==================== 页面转场 ====================

  /// 页面转场时长
  static const Duration pageTransitionDuration = Duration(milliseconds: 350);

  /// 页面转场曲线
  static const Curve pageTransitionCurve = Curves.fastOutSlowIn;

  // ==================== 交错动画 ====================

  /// 交错动画延迟（每个元素之间的延迟）
  static const Duration staggerDelay = Duration(milliseconds: 80);

  /// 交错动画基础持续时间
  static const Duration staggerBaseDuration = Duration(milliseconds: 300);

  // ==================== 列表动画 ====================

  /// 列表项插入动画时长
  static const Duration listItemInsertDuration = Duration(milliseconds: 400);

  /// 列表项删除动画时长
  static const Duration listItemRemoveDuration = Duration(milliseconds: 300);

  // ==================== 物理模拟参数 ====================

  /// 弹簧动画 - 轻微弹跳（推荐）
  static const SpringDescription springLight = SpringDescription(
    mass: 1.0,
    stiffness: 100.0,
    damping: 15.0,
  );

  /// 弹簧动画 - 明显弹跳
  static const SpringDescription springBouncy = SpringDescription(
    mass: 1.0,
    stiffness: 300.0,
    damping: 10.0,
  );

  /// 弹簧动画 - 无弹跳（临界阻尼）
  static const SpringDescription springSmooth = SpringDescription(
    mass: 1.0,
    stiffness: 100.0,
    damping: 20.0,
  );

  /// 摩擦系数 - 标准
  static const double frictionCoefficientNormal = 0.05;

  /// 摩擦系数 - 高摩擦（快速停止）
  static const double frictionCoefficientHigh = 0.1;

  /// 摩擦系数 - 低摩擦（缓慢停止）
  static const double frictionCoefficientLow = 0.02;

  // ==================== 透明度 ====================

  /// 完全不透明
  static const double opacityFull = 1.0;

  /// 半透明
  static const double opacitySemi = 0.5;

  /// 微透明
  static const double opacityLight = 0.8;

  /// 完全透明
  static const double opacityZero = 0.0;

  // ==================== 缩放比例 ====================

  /// 标准缩放比例
  static const double scaleNormal = 1.0;

  /// 缩小
  static const double scaleSmall = 0.8;

  /// 放大
  static const double scaleLarge = 1.2;

  /// 最小缩放（用于消失动画）
  static const double scaleMin = 0.0;

  // ==================== 旋转角度 ====================

  /// 完整旋转（2π 弧度）
  static const double rotationFull = 6.283185307179586; // 2 * π

  /// 半圈旋转（π 弧度）
  static const double rotationHalf = 3.141592653589793; // π

  /// 四分之一圈旋转（π/2 弧度）
  static const double rotationQuarter = 1.5707963267948966; // π / 2

  // ==================== 加载动画 ====================

  /// 加载指示器旋转速度
  static const Duration loadingRotationDuration = Duration(milliseconds: 1000);

  /// 脉冲动画时长
  static const Duration pulseDuration = Duration(milliseconds: 1200);

  /// 骨架屏动画时长
  static const Duration shimmerDuration = Duration(milliseconds: 1500);
}
