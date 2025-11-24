import 'package:flutter/animation.dart';
import '../constants/animation_constants.dart';

/// 动画工具类
///
/// 提供常用的动画辅助函数和工具方法
class AnimationUtils {
  AnimationUtils._(); // 私有构造函数，防止实例化

  // ==================== Tween 创建工具 ====================

  /// 创建透明度 Tween（从透明到不透明）
  ///
  /// 返回 0.0 到 1.0 的 Tween
  static Tween<double> createFadeInTween() {
    return Tween<double>(
      begin: AnimationConstants.opacityZero,
      end: AnimationConstants.opacityFull,
    );
  }

  /// 创建透明度 Tween（从不透明到透明）
  ///
  /// 返回 1.0 到 0.0 的 Tween
  static Tween<double> createFadeOutTween() {
    return Tween<double>(
      begin: AnimationConstants.opacityFull,
      end: AnimationConstants.opacityZero,
    );
  }

  /// 创建缩放 Tween（从小到正常）
  ///
  /// 返回 0.0 到 1.0 的 Tween
  static Tween<double> createScaleInTween() {
    return Tween<double>(
      begin: AnimationConstants.scaleMin,
      end: AnimationConstants.scaleNormal,
    );
  }

  /// 创建缩放 Tween（从正常到小）
  ///
  /// 返回 1.0 到 0.0 的 Tween
  static Tween<double> createScaleOutTween() {
    return Tween<double>(
      begin: AnimationConstants.scaleNormal,
      end: AnimationConstants.scaleMin,
    );
  }

  /// 创建旋转 Tween（完整旋转一圈）
  ///
  /// 返回 0.0 到 2π 的 Tween
  static Tween<double> createRotationTween({double turns = 1.0}) {
    return Tween<double>(
      begin: 0.0,
      end: AnimationConstants.rotationFull * turns,
    );
  }

  /// 创建滑动 Tween（从左侧滑入）
  ///
  /// 返回 Offset(-1.0, 0.0) 到 Offset(0.0, 0.0)
  static Tween<Offset> createSlideInFromLeftTween() {
    return Tween<Offset>(
      begin: const Offset(-1.0, 0.0),
      end: Offset.zero,
    );
  }

  /// 创建滑动 Tween（从右侧滑入）
  ///
  /// 返回 Offset(1.0, 0.0) 到 Offset(0.0, 0.0)
  static Tween<Offset> createSlideInFromRightTween() {
    return Tween<Offset>(
      begin: const Offset(1.0, 0.0),
      end: Offset.zero,
    );
  }

  /// 创建滑动 Tween（从上方滑入）
  ///
  /// 返回 Offset(0.0, -1.0) 到 Offset(0.0, 0.0)
  static Tween<Offset> createSlideInFromTopTween() {
    return Tween<Offset>(
      begin: const Offset(0.0, -1.0),
      end: Offset.zero,
    );
  }

  /// 创建滑动 Tween（从下方滑入）
  ///
  /// 返回 Offset(0.0, 1.0) 到 Offset(0.0, 0.0)
  static Tween<Offset> createSlideInFromBottomTween() {
    return Tween<Offset>(
      begin: const Offset(0.0, 1.0),
      end: Offset.zero,
    );
  }

  // ==================== 动画控制工具 ====================

  /// 获取交错动画的延迟时间
  ///
  /// [index] 元素索引
  /// [baseDelay] 基础延迟时间（每个元素之间的延迟）
  /// 返回总延迟时间
  static Duration getStaggerDelay(int index, {Duration? baseDelay}) {
    final delay = baseDelay ?? AnimationConstants.staggerDelay;
    return delay * index;
  }

  /// 计算交错动画的 Interval
  ///
  /// [index] 元素索引
  /// [totalCount] 元素总数
  /// [staggerPercentage] 交错百分比（0.0 到 1.0）
  /// 返回该元素的 Interval
  static Interval calculateStaggerInterval(
    int index,
    int totalCount, {
    double staggerPercentage = 0.5,
  }) {
    assert(staggerPercentage >= 0.0 && staggerPercentage <= 1.0);

    final percentPerItem = (1.0 - staggerPercentage) / totalCount;
    final start = percentPerItem * index;
    final end = start + staggerPercentage;

    return Interval(
      start.clamp(0.0, 1.0),
      end.clamp(0.0, 1.0),
      curve: AnimationConstants.curveStandard,
    );
  }

  // ==================== 动画值计算工具 ====================

  /// 线性插值
  ///
  /// [a] 起始值
  /// [b] 结束值
  /// [t] 插值比例（0.0 到 1.0）
  /// 返回插值结果
  static double lerp(double a, double b, double t) {
    return a + (b - a) * t;
  }

  /// 反向插值（给定值，计算其在范围内的比例）
  ///
  /// [a] 起始值
  /// [b] 结束值
  /// [value] 当前值
  /// 返回比例（0.0 到 1.0）
  static double inverseLerp(double a, double b, double value) {
    if (a == b) return 0.0;
    return ((value - a) / (b - a)).clamp(0.0, 1.0);
  }

  /// 映射范围（将一个范围的值映射到另一个范围）
  ///
  /// [value] 输入值
  /// [inMin] 输入最小值
  /// [inMax] 输入最大值
  /// [outMin] 输出最小值
  /// [outMax] 输出最大值
  /// 返回映射后的值
  static double mapRange(
    double value,
    double inMin,
    double inMax,
    double outMin,
    double outMax,
  ) {
    final t = inverseLerp(inMin, inMax, value);
    return lerp(outMin, outMax, t);
  }

  // ==================== 弹簧动画工具 ====================

  /// 根据速度创建合适的弹簧描述
  ///
  /// [velocity] 初始速度
  /// 返回 SpringDescription
  static SpringDescription getSpringDescriptionForVelocity(double velocity) {
    final absVelocity = velocity.abs();

    if (absVelocity > 2000) {
      // 高速：使用临界阻尼，快速稳定
      return AnimationConstants.springSmooth;
    } else if (absVelocity > 500) {
      // 中速：使用轻微弹跳
      return AnimationConstants.springLight;
    } else {
      // 低速：使用明显弹跳，增加趣味性
      return AnimationConstants.springBouncy;
    }
  }

  /// 根据距离计算动画持续时间
  ///
  /// [distance] 移动距离（像素）
  /// [minDuration] 最小持续时间
  /// [maxDuration] 最大持续时间
  /// 返回计算后的持续时间
  static Duration calculateDurationForDistance(
    double distance, {
    Duration minDuration = const Duration(milliseconds: 200),
    Duration maxDuration = const Duration(milliseconds: 800),
  }) {
    // 假设速度为每秒 1000 像素
    const pixelsPerSecond = 1000.0;
    final seconds = distance / pixelsPerSecond;
    final milliseconds = (seconds * 1000).round();

    return Duration(milliseconds: milliseconds).clamp(
      minDuration,
      maxDuration,
    );
  }

  // ==================== 曲线工具 ====================

  /// 创建自定义三次贝塞尔曲线
  ///
  /// [a] 控制点 1 的 x 坐标
  /// [b] 控制点 1 的 y 坐标
  /// [c] 控制点 2 的 x 坐标
  /// [d] 控制点 2 的 y 坐标
  /// 返回 Cubic 曲线
  static Cubic createCubicCurve(double a, double b, double c, double d) {
    return Cubic(a, b, c, d);
  }

  /// 创建自定义弹性曲线
  ///
  /// [period] 振荡周期
  /// 返回 ElasticOutCurve
  static Curve createElasticCurve({double period = 0.4}) {
    return ElasticOutCurve(period);
  }

  // ==================== 性能优化工具 ====================

  /// 判断动画是否应该简化（用于性能优化）
  ///
  /// [frameTime] 帧时间（毫秒）
  /// [threshold] 阈值（毫秒），超过此值认为性能不佳
  /// 返回是否应该简化动画
  static bool shouldSimplifyAnimation({
    required double frameTime,
    double threshold = 16.67, // 60fps = 16.67ms/frame
  }) {
    return frameTime > threshold;
  }

  /// 计算帧率
  ///
  /// [frameTime] 帧时间（毫秒）
  /// 返回帧率（fps）
  static double calculateFps(double frameTime) {
    if (frameTime <= 0) return 0;
    return 1000.0 / frameTime;
  }
}

// ==================== 扩展方法 ====================

/// Duration 扩展
extension DurationExtensions on Duration {
  /// 获取毫秒数（double 类型）
  double get inMillisecondsDouble => inMicroseconds / 1000.0;

  /// 限制 Duration 在指定范围内
  Duration clamp(Duration min, Duration max) {
    if (this < min) return min;
    if (this > max) return max;
    return this;
  }
}

/// Animation<double> 扩展
extension AnimationDoubleExtensions on Animation<double> {
  /// 判断动画是否在进行中
  bool get isAnimating => status == AnimationStatus.forward ||
      status == AnimationStatus.reverse;

  /// 判断动画是否已完成
  bool get isCompleted => status == AnimationStatus.completed;

  /// 判断动画是否已取消
  bool get isDismissed => status == AnimationStatus.dismissed;
}
