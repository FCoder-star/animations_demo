import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../../core/constants/app_colors.dart';

/// Particle - 粒子数据模型
class Particle {
  Offset position;
  Offset velocity;
  Color color;
  double size;
  double opacity;
  double lifetime;
  double age;

  Particle({
    required this.position,
    required this.velocity,
    required this.color,
    required this.size,
    this.opacity = 1.0,
    this.lifetime = 1.0,
    this.age = 0.0,
  });

  /// 更新粒子状态
  void update(double deltaTime) {
    position += velocity * deltaTime;
    age += deltaTime;

    // 根据生命周期更新透明度
    opacity = 1.0 - (age / lifetime).clamp(0.0, 1.0);
  }

  /// 是否已死亡
  bool get isDead => age >= lifetime;
}

/// ParticleSystem - 粒子系统基类
class ParticleSystem extends StatefulWidget {
  final int maxParticles;
  final Duration emissionRate;
  final Widget? child;

  const ParticleSystem({
    super.key,
    this.maxParticles = 100,
    this.emissionRate = const Duration(milliseconds: 50),
    this.child,
  });

  @override
  State<ParticleSystem> createState() => _ParticleSystemState();
}

class _ParticleSystemState extends State<ParticleSystem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<Particle> _particles = [];
  DateTime _lastTime = DateTime.now();

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(days: 1),
    )..repeat();

    _controller.addListener(_updateParticles);
  }

  void _updateParticles() {
    final now = DateTime.now();
    final deltaTime = now.difference(_lastTime).inMilliseconds / 1000.0;
    _lastTime = now;

    setState(() {
      // 更新现有粒子
      for (var particle in _particles) {
        particle.update(deltaTime);
      }

      // 移除死亡粒子
      _particles.removeWhere((particle) => particle.isDead);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: ParticlePainter(_particles),
      child: widget.child,
    );
  }
}

/// ParticlePainter - 粒子绘制器
class ParticlePainter extends CustomPainter {
  final List<Particle> particles;

  ParticlePainter(this.particles);

  @override
  void paint(Canvas canvas, Size size) {
    for (var particle in particles) {
      final paint = Paint()
        ..color = particle.color.withOpacity(particle.opacity)
        ..style = PaintingStyle.fill;

      canvas.drawCircle(particle.position, particle.size, paint);
    }
  }

  @override
  bool shouldRepaint(ParticlePainter oldDelegate) => true;
}

/// ExplosionParticles - 爆炸粒子效果
class ExplosionParticles extends StatefulWidget {
  const ExplosionParticles({super.key});

  @override
  State<ExplosionParticles> createState() => _ExplosionParticlesState();
}

class _ExplosionParticlesState extends State<ExplosionParticles>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<Particle> _particles = [];
  DateTime _lastTime = DateTime.now();
  final _random = math.Random();

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(days: 1),
    )..repeat();

    _controller.addListener(_updateParticles);
  }

  void _updateParticles() {
    final now = DateTime.now();
    final deltaTime = now.difference(_lastTime).inMilliseconds / 1000.0;
    _lastTime = now;

    setState(() {
      for (var particle in _particles) {
        particle.update(deltaTime);
        // 添加重力效果
        particle.velocity += const Offset(0, 100) * deltaTime;
      }

      _particles.removeWhere((particle) => particle.isDead);
    });
  }

  void _explode(Offset position) {
    final colors = [
      Colors.red,
      Colors.orange,
      Colors.yellow,
      Colors.pink,
      Colors.purple,
    ];

    for (int i = 0; i < 50; i++) {
      final angle = _random.nextDouble() * 2 * math.pi;
      final speed = 100 + _random.nextDouble() * 200;

      _particles.add(
        Particle(
          position: position,
          velocity: Offset(
            math.cos(angle) * speed,
            math.sin(angle) * speed,
          ),
          color: colors[_random.nextInt(colors.length)],
          size: 3 + _random.nextDouble() * 5,
          lifetime: 1.0 + _random.nextDouble() * 1.0,
        ),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (details) {
        _explode(details.localPosition);
      },
      child: Container(
        height: 300,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.grey.shade900,
              Colors.grey.shade800,
            ],
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            CustomPaint(
              painter: ParticlePainter(_particles),
              size: Size.infinite,
            ),
            const Center(
              child: Text(
                '点击任意位置产生爆炸',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// SnowParticles - 雪花粒子效果
class SnowParticles extends StatefulWidget {
  const SnowParticles({super.key});

  @override
  State<SnowParticles> createState() => _SnowParticlesState();
}

class _SnowParticlesState extends State<SnowParticles>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<Particle> _particles = [];
  DateTime _lastTime = DateTime.now();
  DateTime _lastEmission = DateTime.now();
  final _random = math.Random();
  Size _size = Size.zero;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(days: 1),
    )..repeat();

    _controller.addListener(_updateParticles);
  }

  void _updateParticles() {
    final now = DateTime.now();
    final deltaTime = now.difference(_lastTime).inMilliseconds / 1000.0;
    _lastTime = now;

    if (_size != Size.zero) {
      // 发射新粒子
      if (now.difference(_lastEmission).inMilliseconds > 100) {
        _emitSnowflake();
        _lastEmission = now;
      }

      setState(() {
        for (var particle in _particles) {
          particle.update(deltaTime);
          // 添加轻微的水平摆动
          particle.velocity = Offset(
            20 * math.sin(particle.age * 2),
            particle.velocity.dy,
          );
        }

        // 移除超出屏幕的粒子
        _particles.removeWhere((particle) =>
            particle.isDead ||
            particle.position.dy > _size.height ||
            particle.position.dx < 0 ||
            particle.position.dx > _size.width);
      });
    }
  }

  void _emitSnowflake() {
    _particles.add(
      Particle(
        position: Offset(_random.nextDouble() * _size.width, -10),
        velocity: Offset(0, 30 + _random.nextDouble() * 20),
        color: Colors.white,
        size: 3 + _random.nextDouble() * 4,
        lifetime: 10.0,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        _size = Size(constraints.maxWidth, 250);
        return Container(
          height: 250,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.blue.shade900,
                Colors.blue.shade700,
              ],
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              children: [
                CustomPaint(
                  painter: ParticlePainter(_particles),
                  size: _size,
                ),
                const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.ac_unit,
                        color: Colors.white,
                        size: 48,
                      ),
                      SizedBox(height: 8),
                      Text(
                        '飘雪效果',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// FireworksDemo - 烟花效果
class FireworksDemo extends StatefulWidget {
  const FireworksDemo({super.key});

  @override
  State<FireworksDemo> createState() => _FireworksDemoState();
}

class _FireworksDemoState extends State<FireworksDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<Particle> _particles = [];
  DateTime _lastTime = DateTime.now();
  DateTime _lastFirework = DateTime.now();
  final _random = math.Random();
  Size _size = Size.zero;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(days: 1),
    )..repeat();

    _controller.addListener(_updateParticles);
  }

  void _updateParticles() {
    final now = DateTime.now();
    final deltaTime = now.difference(_lastTime).inMilliseconds / 1000.0;
    _lastTime = now;

    if (_size != Size.zero) {
      // 自动发射烟花
      if (now.difference(_lastFirework).inMilliseconds > 1500) {
        _launchFirework();
        _lastFirework = now;
      }

      setState(() {
        for (var particle in _particles) {
          particle.update(deltaTime);
          // 添加重力
          particle.velocity += const Offset(0, 50) * deltaTime;
        }

        _particles.removeWhere((particle) => particle.isDead);
      });
    }
  }

  void _launchFirework() {
    final x = 50 + _random.nextDouble() * (_size.width - 100);
    final y = 50 + _random.nextDouble() * 100;
    final position = Offset(x, y);

    final colors = [
      [Colors.red, Colors.orange],
      [Colors.blue, Colors.cyan],
      [Colors.green, Colors.lime],
      [Colors.purple, Colors.pink],
      [Colors.yellow, Colors.orange],
    ];

    final colorPair = colors[_random.nextInt(colors.length)];

    for (int i = 0; i < 80; i++) {
      final angle = (i / 80) * 2 * math.pi;
      final speed = 80 + _random.nextDouble() * 60;
      final color = _random.nextBool() ? colorPair[0] : colorPair[1];

      _particles.add(
        Particle(
          position: position,
          velocity: Offset(
            math.cos(angle) * speed,
            math.sin(angle) * speed,
          ),
          color: color,
          size: 2 + _random.nextDouble() * 3,
          lifetime: 1.5 + _random.nextDouble() * 1.0,
        ),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        _size = Size(constraints.maxWidth - 48, 300);
        return Container(
          height: 300,
          margin: const EdgeInsets.symmetric(horizontal: 24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.indigo.shade900,
                Colors.black,
              ],
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              children: [
                CustomPaint(
                  painter: ParticlePainter(_particles),
                  size: _size,
                ),
                Positioned(
                  bottom: 16,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        '烟花自动绽放',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// ConfettiDemo - 彩纸效果
class ConfettiDemo extends StatefulWidget {
  const ConfettiDemo({super.key});

  @override
  State<ConfettiDemo> createState() => _ConfettiDemoState();
}

class _ConfettiDemoState extends State<ConfettiDemo>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<ConfettiParticle> _particles = [];
  DateTime _lastTime = DateTime.now();
  final _random = math.Random();
  Size _size = Size.zero;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(days: 1),
    )..repeat();

    _controller.addListener(_updateParticles);
  }

  void _updateParticles() {
    final now = DateTime.now();
    final deltaTime = now.difference(_lastTime).inMilliseconds / 1000.0;
    _lastTime = now;

    if (_size != Size.zero) {
      setState(() {
        for (var particle in _particles) {
          particle.update(deltaTime);
        }

        _particles.removeWhere((particle) =>
            particle.age > particle.lifetime ||
            particle.position.dy > _size.height);
      });
    }
  }

  void _celebrate() {
    final colors = [
      Colors.red,
      Colors.orange,
      Colors.yellow,
      Colors.green,
      Colors.blue,
      Colors.purple,
      Colors.pink,
    ];

    for (int i = 0; i < 100; i++) {
      final x = _size.width / 2 + (_random.nextDouble() - 0.5) * 100;

      _particles.add(
        ConfettiParticle(
          position: Offset(x, _size.height),
          velocity: Offset(
            (_random.nextDouble() - 0.5) * 200,
            -300 - _random.nextDouble() * 200,
          ),
          color: colors[_random.nextInt(colors.length)],
          size: const Size(8, 12),
          rotation: _random.nextDouble() * 2 * math.pi,
          rotationSpeed: (_random.nextDouble() - 0.5) * 10,
          lifetime: 3.0 + _random.nextDouble() * 2.0,
        ),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        _size = Size(constraints.maxWidth - 48, 300);
        return Container(
          height: 300,
          margin: const EdgeInsets.symmetric(horizontal: 24),
          decoration: BoxDecoration(
            gradient: AppColors.gradientPurple,
            borderRadius: BorderRadius.circular(16),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              children: [
                CustomPaint(
                  painter: ConfettiPainter(_particles),
                  size: _size,
                ),
                Center(
                  child: ElevatedButton.icon(
                    onPressed: _celebrate,
                    icon: const Icon(Icons.celebration),
                    label: const Text('庆祝'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// ConfettiParticle - 彩纸粒子（带旋转）
class ConfettiParticle {
  Offset position;
  Offset velocity;
  Color color;
  Size size;
  double rotation;
  double rotationSpeed;
  double lifetime;
  double age;

  ConfettiParticle({
    required this.position,
    required this.velocity,
    required this.color,
    required this.size,
    required this.rotation,
    required this.rotationSpeed,
    required this.lifetime,
    this.age = 0.0,
  });

  void update(double deltaTime) {
    position += velocity * deltaTime;
    velocity += const Offset(0, 300) * deltaTime; // 重力
    rotation += rotationSpeed * deltaTime;
    age += deltaTime;
  }
}

/// ConfettiPainter - 彩纸绘制器
class ConfettiPainter extends CustomPainter {
  final List<ConfettiParticle> particles;

  ConfettiPainter(this.particles);

  @override
  void paint(Canvas canvas, Size size) {
    for (var particle in particles) {
      final opacity = (1.0 - (particle.age / particle.lifetime).clamp(0.0, 1.0));
      final paint = Paint()
        ..color = particle.color.withOpacity(opacity)
        ..style = PaintingStyle.fill;

      canvas.save();
      canvas.translate(particle.position.dx, particle.position.dy);
      canvas.rotate(particle.rotation);
      canvas.drawRect(
        Rect.fromCenter(
          center: Offset.zero,
          width: particle.size.width,
          height: particle.size.height,
        ),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(ConfettiPainter oldDelegate) => true;
}
