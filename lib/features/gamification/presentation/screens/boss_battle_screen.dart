import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';
import 'package:ibadah_quest/features/gamification/bosses/boss_battle_controller.dart';
import 'package:ibadah_quest/features/gamification/bosses/boss_entity.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/presentation/widgets/glass_card.dart';

class BossBattleScreen extends ConsumerStatefulWidget {
  final BossEntity boss;

  const BossBattleScreen({super.key, required this.boss});

  @override
  ConsumerState<BossBattleScreen> createState() => _BossBattleScreenState();
}

class _BossBattleScreenState extends ConsumerState<BossBattleScreen>
    with SingleTickerProviderStateMixin {
  late BossBattleController _controller;
  late AnimationController _animController;

  // Fake log for demo
  final List<String> _battleLog = [];

  @override
  void initState() {
    super.initState();
    _controller = BossBattleController(currentBoss: widget.boss);
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      lowerBound: 0.95,
      upperBound: 1.0,
    );
  }

  void _performAttack() {
    setState(() {
      // Simulate tap damage directly for this UI version since Controller logic is pure Dart
      widget.boss.takeDamage(BattleInput.tap);
      _battleLog.insert(0, 'Hit! ${widget.boss.name} took 10 damage!');

      _animController.forward().then((_) => _animController.reverse());

      if (widget.boss.isDefeated) {
        _showVictoryDialog();
      }
    });
  }

  void _showVictoryDialog() async {
    final activeUser = ref.read(familyServiceProvider).value;
    if (activeUser != null) {
      final db = await ref.read(localDbProvider.future);
      await db.writeTxn(() async {
        activeUser.xp += 100;
        await db.userEntitys.put(activeUser);
      });
    }

    if (!mounted) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.indigo.shade900,
        title: const Text('Victory!', style: AppStyles.h1),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.emoji_events, size: 64, color: Colors.amber),
            const SizedBox(height: 16),
            Text('You defeated ${widget.boss.name}!', style: AppStyles.body),
            const SizedBox(height: 8),
            const Text('+100 XP Earned',
                style: TextStyle(color: Colors.greenAccent, fontSize: 16)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Close dialog
              Navigator.of(context).pop(); // Close screen
            },
            child:
                const Text('Claim Loot', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hpPercent = widget.boss.hp / widget.boss.maxHp;

    return Scaffold(
      backgroundColor: Colors.black, // Immersive mode
      body: Stack(
        children: [
          // Background (Placeholder or Generated)
          Positioned.fill(
            child: Opacity(
              opacity: 0.3,
              child: Image.asset(
                'assets/images/ramadan_bg.png',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    Container(color: Colors.deepPurple),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // Top Bar: Boss Info
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: GlassCard(
                    child: Column(
                      children: [
                        Text(widget.boss.name, style: AppStyles.h2),
                        const SizedBox(height: 8),
                        LinearProgressIndicator(
                          value: hpPercent,
                          backgroundColor: Colors.red.withOpacity(0.3),
                          color: Colors.redAccent,
                          minHeight: 12,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        const SizedBox(height: 4),
                        Text('${widget.boss.hp} / ${widget.boss.maxHp} HP',
                            style: AppStyles.caption),
                      ],
                    ),
                  ),
                ),

                const Spacer(),

                // Center: Boss Visual
                ScaleTransition(
                  scale: _animController,
                  child: GestureDetector(
                    onTap: _performAttack,
                    child: Container(
                      width: 200,
                      height: 200,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white10,
                        border: Border.all(color: Colors.white24, width: 2),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.red.withOpacity(0.2),
                              blurRadius: 20,
                              spreadRadius: 5),
                        ],
                      ),
                      child: const Center(
                        child: Icon(Icons.android,
                            size: 80,
                            color:
                                Colors.white70), // Placeholder for Boss Asset
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),
                const Text('TAP TO ATTACK!',
                    style: TextStyle(
                        color: Colors.white70,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2)),

                const Spacer(),

                // Bottom: Battle Log
                Container(
                  height: 150,
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black45,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: ListView.builder(
                    itemCount: _battleLog.length,
                    itemBuilder: (context, index) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Text(_battleLog[index],
                          style: const TextStyle(
                              color: Colors.white54, fontSize: 12)),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Back Button
          Positioned(
            top: 40,
            left: 16,
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }
}
