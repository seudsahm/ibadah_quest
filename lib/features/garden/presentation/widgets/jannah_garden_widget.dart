import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/features/gamification/providers/user_provider.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';

class JannahGardenWidget extends ConsumerStatefulWidget {
  const JannahGardenWidget({super.key});

  @override
  ConsumerState<JannahGardenWidget> createState() => _JannahGardenWidgetState();
}

class _JannahGardenWidgetState extends ConsumerState<JannahGardenWidget>
    with TickerProviderStateMixin {
  late AnimationController _waterController;
  late AnimationController _treeSwayController;
  late AnimationController _flowerBloomController;

  @override
  void initState() {
    super.initState();

    _waterController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat();

    _treeSwayController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..repeat(reverse: true);

    _flowerBloomController = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _waterController.dispose();
    _treeSwayController.dispose();
    _flowerBloomController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userAsync = ref.watch(userStreamProvider);

    return userAsync.when(
      data: (user) {
        final xp = user?.xp ?? 0;
        final level = user?.level ?? 1;
        final streak = user?.currentStreak ?? 0;

        // Calculate garden growth stages
        final gardenLevel = _calculateGardenLevel(xp, level, streak);

        return Container(
          height: 280,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                const Color(0xFF87CEEB), // Sky blue
                const Color(0xFF98FB98).withOpacity(0.8), // Pale green
              ],
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              children: [
                // Sky
                _buildSky(),

                // Mountains/Background
                if (gardenLevel >= 3) _buildMountains(),

                // River
                if (gardenLevel >= 2) _buildRiver(),

                // Ground
                _buildGround(gardenLevel),

                // Trees
                if (gardenLevel >= 1) ..._buildTrees(gardenLevel),

                // Flowers
                if (gardenLevel >= 1) ..._buildFlowers(gardenLevel),

                // Palace (high level)
                if (gardenLevel >= 5) _buildPalace(),

                // Stats Overlay
                _buildStatsOverlay(xp, level, streak, gardenLevel),
              ],
            ),
          ),
        );
      },
      loading: () => Container(
        height: 280,
        decoration: BoxDecoration(
          color: Colors.green.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Center(child: CircularProgressIndicator()),
      ),
      error: (_, __) => const SizedBox.shrink(),
    );
  }

  int _calculateGardenLevel(int xp, int level, int streak) {
    // Level 1: Starting garden (0-500 XP)
    // Level 2: River appears (500-1500 XP)
    // Level 3: Mountains appear (1500-3000 XP)
    // Level 4: Many trees & flowers (3000-5000 XP)
    // Level 5: Palace appears (5000+ XP)

    final totalScore = xp + (level * 100) + (streak * 10);

    if (totalScore >= 5000) return 5;
    if (totalScore >= 3000) return 4;
    if (totalScore >= 1500) return 3;
    if (totalScore >= 500) return 2;
    return 1;
  }

  Widget _buildSky() {
    return Container(
      height: 120,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF4FC3F7),
            Color(0xFF81D4FA),
          ],
        ),
      ),
      child: Stack(
        children: [
          // Sun
          Positioned(
            top: 20,
            right: 30,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.yellow.shade300,
                boxShadow: [
                  BoxShadow(
                    color: Colors.yellow.withOpacity(0.5),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
            ),
          ),
          // Clouds
          Positioned(top: 30, left: 20, child: _buildCloud(50)),
          Positioned(top: 15, left: 100, child: _buildCloud(40)),
          Positioned(top: 40, right: 80, child: _buildCloud(35)),
        ],
      ),
    );
  }

  Widget _buildCloud(double width) {
    return Container(
      width: width,
      height: width * 0.5,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(width),
      ),
    );
  }

  Widget _buildMountains() {
    return Positioned(
      bottom: 80,
      left: 0,
      right: 0,
      child: CustomPaint(
        size: const Size(double.infinity, 60),
        painter: _MountainPainter(),
      ),
    );
  }

  Widget _buildRiver() {
    return AnimatedBuilder(
      animation: _waterController,
      builder: (context, child) {
        return Positioned(
          bottom: 40,
          left: 0,
          right: 0,
          child: Container(
            height: 25,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.blue.shade300.withOpacity(0.7),
                  Colors.blue.shade400.withOpacity(0.8),
                  Colors.blue.shade300.withOpacity(0.7),
                ],
                stops: [
                  0.0,
                  _waterController.value,
                  1.0,
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildGround(int gardenLevel) {
    final greenIntensity = (gardenLevel * 0.15).clamp(0.3, 0.8);

    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        height: 80,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color.lerp(Colors.green.shade300, Colors.green.shade600,
                  greenIntensity)!,
              Color.lerp(Colors.green.shade400, Colors.green.shade800,
                  greenIntensity)!,
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _buildTrees(int gardenLevel) {
    final treeCount = min(gardenLevel + 1, 5);
    final trees = <Widget>[];
    final random = Random(42); // Fixed seed for consistent placement

    for (var i = 0; i < treeCount; i++) {
      final leftPos = 20.0 + (i * 60) + random.nextDouble() * 20;
      trees.add(
        AnimatedBuilder(
          animation: _treeSwayController,
          builder: (context, child) {
            return Positioned(
              bottom: 50 + random.nextDouble() * 20,
              left: leftPos,
              child: Transform.rotate(
                angle: sin(_treeSwayController.value * pi * 2) * 0.02,
                child: _buildTree(30 + random.nextDouble() * 20),
              ),
            );
          },
        ),
      );
    }

    return trees;
  }

  Widget _buildTree(double height) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Foliage
        Container(
          width: height * 0.8,
          height: height * 0.6,
          decoration: BoxDecoration(
            color: Colors.green.shade600,
            borderRadius: BorderRadius.circular(height * 0.4),
          ),
        ),
        // Trunk
        Container(
          width: height * 0.2,
          height: height * 0.4,
          decoration: BoxDecoration(
            color: Colors.brown.shade600,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ],
    );
  }

  List<Widget> _buildFlowers(int gardenLevel) {
    final flowerCount = min(gardenLevel * 3, 12);
    final flowers = <Widget>[];
    final random = Random(123);
    final colors = [
      Colors.pink,
      Colors.red,
      Colors.purple,
      Colors.yellow,
      Colors.orange
    ];

    for (var i = 0; i < flowerCount; i++) {
      flowers.add(
        AnimatedBuilder(
          animation: _flowerBloomController,
          builder: (context, child) {
            return Positioned(
              bottom: 55 + random.nextDouble() * 15,
              left: 10.0 + (i * 25) + random.nextDouble() * 10,
              child: Transform.scale(
                scale: 0.8 + _flowerBloomController.value * 0.2,
                child: Icon(
                  Icons.local_florist,
                  color: colors[i % colors.length],
                  size: 16 + random.nextDouble() * 8,
                ),
              ),
            );
          },
        ),
      );
    }

    return flowers;
  }

  Widget _buildPalace() {
    return Positioned(
      bottom: 80,
      right: 20,
      child: Container(
        width: 60,
        height: 70,
        decoration: BoxDecoration(
          color: Colors.amber.shade200,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(8),
            topRight: Radius.circular(8),
          ),
          border: Border.all(color: Colors.amber.shade400, width: 2),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.mosque, color: Colors.amber.shade700, size: 30),
            const SizedBox(height: 4),
            Container(
              width: 15,
              height: 20,
              decoration: BoxDecoration(
                color: Colors.brown.shade400,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(8),
                  topRight: Radius.circular(8),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsOverlay(int xp, int level, int streak, int gardenLevel) {
    return Positioned(
      top: 12,
      left: 12,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: Colors.black54,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Your Jannah Garden",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                )),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.eco, color: Colors.greenAccent, size: 14),
                const SizedBox(width: 4),
                Text("Level $gardenLevel",
                    style: AppStyles.caption.copyWith(color: Colors.white70)),
                const SizedBox(width: 12),
                const Icon(Icons.local_fire_department,
                    color: Colors.orange, size: 14),
                const SizedBox(width: 4),
                Text("$streak day streak",
                    style: AppStyles.caption.copyWith(color: Colors.white70)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _MountainPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.blueGrey.shade300
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, size.height);
    path.lineTo(size.width * 0.2, size.height * 0.3);
    path.lineTo(size.width * 0.4, size.height);
    path.lineTo(size.width * 0.5, size.height * 0.4);
    path.lineTo(size.width * 0.7, size.height);
    path.lineTo(size.width * 0.85, size.height * 0.2);
    path.lineTo(size.width, size.height);
    path.close();

    canvas.drawPath(path, paint);

    // Snow caps
    final snowPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final snowPath = Path();
    snowPath.moveTo(size.width * 0.2, size.height * 0.3);
    snowPath.lineTo(size.width * 0.15, size.height * 0.5);
    snowPath.lineTo(size.width * 0.25, size.height * 0.5);
    snowPath.close();

    snowPath.moveTo(size.width * 0.85, size.height * 0.2);
    snowPath.lineTo(size.width * 0.8, size.height * 0.4);
    snowPath.lineTo(size.width * 0.9, size.height * 0.4);
    snowPath.close();

    canvas.drawPath(snowPath, snowPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
