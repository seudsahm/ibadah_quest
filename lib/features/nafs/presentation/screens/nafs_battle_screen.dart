import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ibadah_quest/presentation/theme/app_styles.dart';
import 'package:ibadah_quest/features/nafs/logic/nafs_battle_service.dart';
import 'package:ibadah_quest/features/family/logic/family_service.dart';
import 'package:ibadah_quest/data/local_db.dart';
import 'package:ibadah_quest/features/gamification/data/models/user_entity.dart';

class NafsBattleScreen extends ConsumerStatefulWidget {
  final NafsBattle battle;

  const NafsBattleScreen({super.key, required this.battle});

  @override
  ConsumerState<NafsBattleScreen> createState() => _NafsBattleScreenState();
}

class _NafsBattleScreenState extends ConsumerState<NafsBattleScreen>
    with TickerProviderStateMixin {
  int _progress = 0;
  int _timeRemaining = 0;
  bool _battleActive = false;
  bool _battleComplete = false;
  NafsBattleResult? _result;

  Timer? _gameTimer;
  late AnimationController _shakeController;
  late AnimationController _pulseController;

  // For long press
  DateTime? _pressStartTime;

  // For slow tap
  DateTime? _lastTapTime;
  int _correctSlowTaps = 0;

  @override
  void initState() {
    super.initState();
    _timeRemaining = widget.battle.timeLimitSeconds;

    _shakeController = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );

    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _gameTimer?.cancel();
    _shakeController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  void _startBattle() {
    setState(() {
      _battleActive = true;
      _progress = 0;
      _correctSlowTaps = 0;
    });

    _gameTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_timeRemaining > 0) {
        setState(() => _timeRemaining--);
      } else {
        _endBattle();
      }
    });
  }

  Future<void> _endBattle() async {
    _gameTimer?.cancel();

    final target =
        widget.battle.targetCount ?? widget.battle.targetDurationSeconds ?? 10;

    final achieved = widget.battle.type == NafsBattleType.slowTap
        ? _correctSlowTaps
        : _progress;

    final result = ref.read(nafsBattleServiceProvider.notifier).calculateResult(
          widget.battle,
          achieved,
          target,
        );

    // Award XP
    if (result.xpEarned > 0) {
      final activeUser = ref.read(familyServiceProvider).value;
      if (activeUser != null) {
        final db = await ref.read(localDbProvider.future);
        await db.writeTxn(() async {
          activeUser.xp += result.xpEarned;
          await db.userEntitys.put(activeUser);
        });
      }
    }

    setState(() {
      _battleActive = false;
      _battleComplete = true;
      _result = result;
    });

    // Haptic feedback
    if (result.victory) {
      HapticFeedback.heavyImpact();
    } else {
      HapticFeedback.lightImpact();
    }
  }

  void _handleTap() {
    if (!_battleActive) return;

    switch (widget.battle.type) {
      case NafsBattleType.rapidTap:
        setState(() => _progress++);
        HapticFeedback.selectionClick();
        if (_progress >= (widget.battle.targetCount ?? 30)) {
          _endBattle();
        }
        break;

      case NafsBattleType.slowTap:
        final now = DateTime.now();
        if (_lastTapTime != null) {
          final elapsed = now.difference(_lastTapTime!).inMilliseconds;
          final targetInterval = widget.battle.intervalMs ?? 1000;
          final tolerance = widget.battle.toleranceMs ?? 200;

          if ((elapsed - targetInterval).abs() <= tolerance) {
            setState(() => _correctSlowTaps++);
            HapticFeedback.mediumImpact();
          } else {
            HapticFeedback.lightImpact();
          }
        }
        _lastTapTime = now;
        setState(() => _progress++);

        if (_correctSlowTaps >= (widget.battle.targetCount ?? 10)) {
          _endBattle();
        }
        break;

      case NafsBattleType.swipeAway:
        setState(() => _progress++);
        HapticFeedback.selectionClick();
        if (_progress >= (widget.battle.targetCount ?? 20)) {
          _endBattle();
        }
        break;

      default:
        break;
    }
  }

  void _handleLongPressStart() {
    if (!_battleActive) return;
    if (widget.battle.type != NafsBattleType.longPress) return;

    _pressStartTime = DateTime.now();
    HapticFeedback.mediumImpact();
  }

  void _handleLongPressEnd() {
    if (!_battleActive) return;
    if (widget.battle.type != NafsBattleType.longPress) return;
    if (_pressStartTime == null) return;

    final elapsed = DateTime.now().difference(_pressStartTime!).inSeconds;
    setState(() => _progress = elapsed);

    if (elapsed >= (widget.battle.targetDurationSeconds ?? 5)) {
      _endBattle();
    }

    _pressStartTime = null;
  }

  @override
  Widget build(BuildContext context) {
    final battle = widget.battle;
    final bossColor =
        Color(int.parse(battle.bossColor.replaceFirst('#', '0xFF')));

    return Scaffold(
      backgroundColor: Colors.black,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              bossColor.withOpacity(0.3),
              Colors.black,
              bossColor.withOpacity(0.1),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Spacer(),
                    if (_battleActive)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color:
                              _timeRemaining <= 3 ? Colors.red : Colors.white24,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          "$_timeRemaining s",
                          style: TextStyle(
                            color: _timeRemaining <= 3
                                ? Colors.white
                                : Colors.white70,
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              const Spacer(),

              // Battle Content
              if (!_battleComplete) ...[
                // Boss Display
                AnimatedBuilder(
                  animation: _pulseController,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: 1.0 + (_pulseController.value * 0.1),
                      child: Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: bossColor.withOpacity(0.3),
                          border: Border.all(color: bossColor, width: 3),
                          boxShadow: [
                            BoxShadow(
                              color: bossColor.withOpacity(0.5),
                              blurRadius: 30,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: Icon(
                          _getBossIcon(battle.bossIcon),
                          size: 60,
                          color: bossColor,
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 24),

                // Battle Name
                Text(battle.arabicName,
                    style: const TextStyle(
                      fontFamily: 'Amiri',
                      fontSize: 28,
                      color: Colors.white70,
                    )),
                const SizedBox(height: 8),
                Text(battle.name, style: AppStyles.h1),
                const SizedBox(height: 16),

                // Description
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Text(
                    battle.description,
                    style: AppStyles.body,
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 32),

                // Progress Display
                if (_battleActive) ...[
                  _buildProgressDisplay(),
                  const SizedBox(height: 24),
                ],

                // Action Area
                if (!_battleActive)
                  ElevatedButton(
                    onPressed: _startBattle,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: bossColor,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 48, vertical: 16),
                    ),
                    child: const Text("BEGIN BATTLE",
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 18)),
                  )
                else
                  _buildActionArea(),
              ] else ...[
                // Result Display
                _buildResultDisplay(),
              ],

              const Spacer(),

              // Motivational Quote
              Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  battle.motivationalQuote,
                  style:
                      AppStyles.caption.copyWith(fontStyle: FontStyle.italic),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProgressDisplay() {
    final battle = widget.battle;
    final target = battle.targetCount ?? battle.targetDurationSeconds ?? 10;
    final current =
        battle.type == NafsBattleType.slowTap ? _correctSlowTaps : _progress;
    final progress = (current / target).clamp(0.0, 1.0);

    return Column(
      children: [
        Text(
          "$current / $target",
          style: const TextStyle(
              fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 48),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.white24,
              color: progress >= 1.0 ? Colors.greenAccent : Colors.amber,
              minHeight: 12,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActionArea() {
    final battle = widget.battle;
    final bossColor =
        Color(int.parse(battle.bossColor.replaceFirst('#', '0xFF')));

    switch (battle.type) {
      case NafsBattleType.rapidTap:
      case NafsBattleType.slowTap:
      case NafsBattleType.swipeAway:
        return GestureDetector(
          onTap: _handleTap,
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: bossColor.withOpacity(0.3),
              border: Border.all(color: Colors.white, width: 3),
            ),
            child: Center(
              child: Text(
                battle.type == NafsBattleType.slowTap ? "TAP\nSLOWLY" : "TAP!",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        );

      case NafsBattleType.longPress:
        return GestureDetector(
          onLongPressStart: (_) => _handleLongPressStart(),
          onLongPressEnd: (_) => _handleLongPressEnd(),
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: _pressStartTime != null
                  ? bossColor
                  : bossColor.withOpacity(0.3),
              border: Border.all(color: Colors.white, width: 3),
            ),
            child: const Center(
              child: Text(
                "HOLD",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
            ),
          ),
        );

      case NafsBattleType.shake:
        return const Column(
          children: [
            Icon(Icons.vibration, size: 80, color: Colors.white),
            SizedBox(height: 12),
            Text("SHAKE YOUR DEVICE!",
                style: TextStyle(color: Colors.white, fontSize: 18)),
          ],
        );
    }
  }

  Widget _buildResultDisplay() {
    final result = _result;
    if (result == null) return const SizedBox.shrink();

    return Column(
      children: [
        Icon(
          result.victory ? Icons.emoji_events : Icons.refresh,
          size: 80,
          color: result.victory ? Colors.amber : Colors.white54,
        ),
        const SizedBox(height: 16),
        Text(
          result.victory ? "VICTORY!" : "Try Again",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: result.victory ? Colors.greenAccent : Colors.white70,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          "+${result.xpEarned} XP",
          style: const TextStyle(fontSize: 24, color: Colors.amber),
        ),
        const SizedBox(height: 24),
        ElevatedButton(
          onPressed: () => Navigator.pop(context),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white24,
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
          ),
          child: const Text("RETURN", style: TextStyle(color: Colors.white)),
        ),
      ],
    );
  }

  IconData _getBossIcon(String iconName) {
    switch (iconName) {
      case 'bedtime':
        return Icons.bedtime;
      case 'phone_android':
        return Icons.phone_android;
      case 'hourglass_empty':
        return Icons.hourglass_empty;
      case 'local_fire_department':
        return Icons.local_fire_department;
      case 'attach_money':
        return Icons.attach_money;
      default:
        return Icons.psychology;
    }
  }
}
