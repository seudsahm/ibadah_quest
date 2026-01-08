import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ibadah_quest/core/theme/eternal_ascension/noor_palette.dart';

/// Qibla Finder Screen (F77)
/// Premium compass UI pointing towards the Kaaba in Makkah
class QiblaScreen extends StatefulWidget {
  const QiblaScreen({super.key});

  @override
  State<QiblaScreen> createState() => _QiblaScreenState();
}

class _QiblaScreenState extends State<QiblaScreen>
    with TickerProviderStateMixin {
  // Kaaba coordinates
  static const double _kaabaLat = 21.4225;
  static const double _kaabaLng = 39.8262;

  double? _qiblaDirection;
  double? _currentHeading;
  double? _accuracy;
  String? _error;
  bool _isLoading = true;
  bool _needsCalibration = false;

  late AnimationController _pulseController;
  late AnimationController _rotateController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _rotateController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();

    _initQibla();
  }

  @override
  void dispose() {
    _pulseController.dispose();
    _rotateController.dispose();
    super.dispose();
  }

  Future<void> _initQibla() async {
    try {
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          setState(() {
            _error = "Location permission denied";
            _isLoading = false;
          });
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        setState(() {
          _error =
              "Location permission permanently denied.\nPlease enable in settings.";
          _isLoading = false;
        });
        return;
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      final qibla =
          _calculateQiblaDirection(position.latitude, position.longitude);

      setState(() {
        _qiblaDirection = qibla;
        _isLoading = false;
      });

      // Listen to compass with reduced frequency to avoid log spam
      FlutterCompass.events?.listen((event) {
        if (mounted) {
          setState(() {
            _currentHeading = event.heading;
            _accuracy = event.accuracy;
            // Check if calibration needed (accuracy > 15 degrees is unreliable)
            _needsCalibration = event.accuracy == null || event.accuracy! > 15;
          });
        }
      });
    } catch (e) {
      setState(() {
        _error = "Error: $e";
        _isLoading = false;
      });
    }
  }

  double _calculateQiblaDirection(double lat, double lng) {
    final latRad = lat * (math.pi / 180);
    final lngRad = lng * (math.pi / 180);
    final kaabaLatRad = _kaabaLat * (math.pi / 180);
    final kaabaLngRad = _kaabaLng * (math.pi / 180);

    final dLng = kaabaLngRad - lngRad;

    final y = math.sin(dLng) * math.cos(kaabaLatRad);
    final x = math.cos(latRad) * math.sin(kaabaLatRad) -
        math.sin(latRad) * math.cos(kaabaLatRad) * math.cos(dLng);

    var bearing = math.atan2(y, x) * (180 / math.pi);
    bearing = (bearing + 360) % 360;

    return bearing;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0A1628), // Deep night blue
              Color(0xFF1A2940), // Midnight blue
              Color(0xFF0D1B2A), // Dark navy
            ],
          ),
        ),
        child: SafeArea(
          child: _isLoading
              ? _buildLoading()
              : _error != null
                  ? _buildError()
                  : _buildCompass(),
        ),
      ),
    );
  }

  Widget _buildLoading() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Animated Kaaba icon
          AnimatedBuilder(
            animation: _pulseAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: _pulseAnimation.value,
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: NoorPalette.softGold.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.mosque,
                    size: 50,
                    color: NoorPalette.softGold,
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 32),
          Text(
            "Finding your location...",
            style: GoogleFonts.outfit(
              color: Colors.white70,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: 150,
            child: LinearProgressIndicator(
              backgroundColor: Colors.white12,
              valueColor: AlwaysStoppedAnimation<Color>(
                  NoorPalette.softGold.withOpacity(0.7)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildError() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.location_off,
                  color: Colors.red.shade300, size: 50),
            ),
            const SizedBox(height: 24),
            Text(
              _error!,
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(color: Colors.white70, fontSize: 16),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  _isLoading = true;
                  _error = null;
                });
                _initQibla();
              },
              icon: const Icon(Icons.refresh),
              label: const Text("Retry"),
              style: ElevatedButton.styleFrom(
                backgroundColor: NoorPalette.softGold,
                foregroundColor: Colors.black,
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompass() {
    final rotation = _qiblaDirection != null && _currentHeading != null
        ? (_qiblaDirection! - _currentHeading!) * (math.pi / 180)
        : 0.0;

    final isAligned = _currentHeading != null &&
        _qiblaDirection != null &&
        ((_qiblaDirection! - _currentHeading!).abs() < 5 ||
            (360 - (_qiblaDirection! - _currentHeading!).abs()) < 5);

    return Stack(
      children: [
        // Subtle star pattern background
        AnimatedBuilder(
          animation: _rotateController,
          builder: (context, child) {
            return CustomPaint(
              painter: _StarFieldPainter(_rotateController.value),
              size: Size.infinite,
            );
          },
        ),

        Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  IconButton(
                    icon:
                        const Icon(Icons.arrow_back_ios, color: Colors.white70),
                    onPressed: () => Navigator.pop(context),
                  ),
                  const Spacer(),
                  Text(
                    "QIBLA FINDER",
                    style: GoogleFonts.outfit(
                      color: NoorPalette.softGold,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 3,
                    ),
                  ),
                  const Spacer(),
                  const SizedBox(width: 48), // Balance
                ],
              ),
            ),

            // Calibration Banner
            if (_needsCalibration) _buildCalibrationBanner(),

            const SizedBox(height: 20),

            // Direction info
            Text(
              "Qibla Direction",
              style: GoogleFonts.outfit(color: Colors.white54, fontSize: 14),
            ),
            const SizedBox(height: 4),
            Text(
              _qiblaDirection != null
                  ? "${_qiblaDirection!.toStringAsFixed(0)}° from North"
                  : "...",
              style: GoogleFonts.outfit(
                color: NoorPalette.softGold,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),

            const Spacer(),

            // Main Compass
            Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Outer decorative ring
                  Container(
                    width: 320,
                    height: 320,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: NoorPalette.softGold.withOpacity(0.1),
                        width: 1,
                      ),
                    ),
                  ),

                  // Compass base with gradient
                  Container(
                    width: 280,
                    height: 280,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          const Color(0xFF1E3A5F),
                          const Color(0xFF0D1B2A),
                        ],
                      ),
                      border: Border.all(
                        color: NoorPalette.softGold.withOpacity(0.3),
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: NoorPalette.softGold
                              .withOpacity(isAligned ? 0.3 : 0.1),
                          blurRadius: isAligned ? 40 : 20,
                          spreadRadius: isAligned ? 5 : 0,
                        ),
                        BoxShadow(
                          color: Colors.black.withOpacity(0.5),
                          blurRadius: 30,
                          offset: const Offset(0, 15),
                        ),
                      ],
                    ),
                  ),

                  // Compass markings
                  SizedBox(
                    width: 260,
                    height: 260,
                    child: CustomPaint(
                      painter: _CompassMarkingsPainter(),
                    ),
                  ),

                  // Cardinal directions (rotate opposite to heading)
                  Transform.rotate(
                    angle: _currentHeading != null
                        ? -_currentHeading! * (math.pi / 180)
                        : 0,
                    child: SizedBox(
                      width: 240,
                      height: 240,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          _buildCardinal("N", 0, Colors.red.shade400),
                          _buildCardinal("E", 90, Colors.white54),
                          _buildCardinal("S", 180, Colors.white54),
                          _buildCardinal("W", 270, Colors.white54),
                        ],
                      ),
                    ),
                  ),

                  // Qibla indicator (Kaaba icon)
                  Transform.rotate(
                    angle: rotation,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Kaaba icon at top
                        Transform.translate(
                          offset: const Offset(0, -80),
                          child: AnimatedBuilder(
                            animation: _pulseAnimation,
                            builder: (context, child) {
                              return Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: isAligned
                                      ? NoorPalette.softGold.withOpacity(0.3)
                                      : NoorPalette.softGold.withOpacity(0.1),
                                  shape: BoxShape.circle,
                                  boxShadow: isAligned
                                      ? [
                                          BoxShadow(
                                            color: NoorPalette.softGold
                                                .withOpacity(0.5 *
                                                    _pulseAnimation.value),
                                            blurRadius: 20,
                                            spreadRadius: 5,
                                          ),
                                        ]
                                      : [],
                                ),
                                child: Icon(
                                  Icons.mosque,
                                  color: isAligned
                                      ? NoorPalette.softGold
                                      : Colors.white70,
                                  size: 28,
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Direction pointer (always points up)
                  Icon(
                    Icons.navigation,
                    color: NoorPalette.softGold.withOpacity(0.8),
                    size: 40,
                  ),

                  // Center pin
                  Container(
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          NoorPalette.softGold,
                          NoorPalette.softGold.withOpacity(0.7),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: NoorPalette.softGold.withOpacity(0.5),
                          blurRadius: 10,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const Spacer(),

            // Status indicator
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.only(bottom: 40),
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
              decoration: BoxDecoration(
                color: isAligned
                    ? NoorPalette.emeraldInk.withOpacity(0.2)
                    : Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: isAligned ? NoorPalette.emeraldInk : Colors.white24,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    isAligned ? Icons.check_circle : Icons.explore,
                    color: isAligned ? NoorPalette.emeraldInk : Colors.white54,
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Text(
                    isAligned
                        ? "You are facing the Qibla"
                        : "Rotate to find Qibla",
                    style: GoogleFonts.outfit(
                      color:
                          isAligned ? NoorPalette.emeraldInk : Colors.white70,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildCalibrationBanner() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.amber.withOpacity(0.15),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.amber.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(Icons.warning_amber_rounded, color: Colors.amber, size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Compass needs calibration",
                  style: GoogleFonts.outfit(
                    color: Colors.amber,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  "Move your phone in a figure-8 pattern",
                  style: GoogleFonts.outfit(
                    color: Colors.amber.withOpacity(0.8),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          // Small figure-8 icon
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.amber.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Text(
              "∞",
              style: GoogleFonts.outfit(
                color: Colors.amber,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardinal(String label, double angleDeg, Color color) {
    final angleRad = angleDeg * (math.pi / 180);
    const radius = 100.0;

    return Transform.translate(
      offset: Offset(
        radius * math.sin(angleRad),
        -radius * math.cos(angleRad),
      ),
      child: Text(
        label,
        style: GoogleFonts.outfit(
          color: color,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

/// Compass tick marks painter
class _CompassMarkingsPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final majorPaint = Paint()
      ..color = Colors.white.withOpacity(0.5)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;

    final minorPaint = Paint()
      ..color = Colors.white.withOpacity(0.2)
      ..strokeWidth = 1
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < 72; i++) {
      final angle = i * 5 * (math.pi / 180);
      final isMajor = i % 6 == 0; // Every 30 degrees

      final innerRadius = isMajor ? radius - 20 : radius - 12;
      final outerRadius = radius - 5;

      final start = Offset(
        center.dx + innerRadius * math.sin(angle),
        center.dy - innerRadius * math.cos(angle),
      );
      final end = Offset(
        center.dx + outerRadius * math.sin(angle),
        center.dy - outerRadius * math.cos(angle),
      );

      canvas.drawLine(start, end, isMajor ? majorPaint : minorPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Subtle animated star field
class _StarFieldPainter extends CustomPainter {
  final double animValue;
  final math.Random _random = math.Random(42);

  _StarFieldPainter(this.animValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.white;

    for (int i = 0; i < 50; i++) {
      final x = _random.nextDouble() * size.width;
      final y = _random.nextDouble() * size.height;
      final opacity = 0.1 + 0.2 * math.sin((animValue * 2 * math.pi) + i);
      paint.color = Colors.white.withOpacity(opacity.clamp(0.05, 0.3));
      canvas.drawCircle(Offset(x, y), _random.nextDouble() * 1.5 + 0.5, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _StarFieldPainter oldDelegate) => true;
}
