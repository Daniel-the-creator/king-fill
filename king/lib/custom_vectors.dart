import 'dart:math';
import 'package:flutter/material.dart';

// ----------------------------------------------------
// 1. MAP PIN ILLUSTRATION (Pin your spot)
// ----------------------------------------------------
class MapPinIllustration extends StatelessWidget {
  const MapPinIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      width: 140,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Isometric Map Board
          Transform(
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.002)
              ..rotateX(1.0)
              ..rotateZ(-0.6),
            alignment: Alignment.center,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: const Color(0xFFC5E1A5), // Light green map
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white, width: 3),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: const Offset(4, 8),
                  ),
                ],
              ),
              child: GridPaper(
                color: const Color(0x337CB342),
                divisions: 1,
                subdivisions: 1,
                interval: 25,
                child: Stack(
                  children: [
                    // A diagonal blue path representing a river/road
                    Positioned(
                      left: -20,
                      top: 40,
                      child: Transform.rotate(
                        angle: 0.3,
                        child: Container(
                          width: 140,
                          height: 18,
                          color: const Color(0xFF90CAF9), // river
                        ),
                      ),
                    ),
                    // Secondary road
                    Positioned(
                      left: 40,
                      top: -20,
                      child: Transform.rotate(
                        angle: 1.1,
                        child: Container(
                          width: 140,
                          height: 10,
                          color: const Color(0xFFFFF59D), // road
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // Floating Location Pin with bounce animation
          const Positioned(
            bottom: 45,
            child: FloatingPin(),
          ),
        ],
      ),
    );
  }
}

class FloatingPin extends StatefulWidget {
  const FloatingPin({super.key});

  @override
  State<FloatingPin> createState() => _FloatingPinState();
}

class _FloatingPinState extends State<FloatingPin> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    
    _animation = Tween<double>(begin: 0.0, end: 12.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, -_animation.value),
          child: child,
        );
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Shadow below the pin
          Transform.translate(
            offset: const Offset(0, 32),
            child: Container(
              width: 16,
              height: 6,
              decoration: BoxDecoration(
                color: Colors.black38,
                borderRadius: BorderRadius.all(Radius.elliptical(16, 6)),
              ),
            ),
          ),
          // Red 3D Location Pin
          CustomPaint(
            size: const Size(32, 44),
            painter: PinPainter(),
          ),
        ],
      ),
    );
  }
}

class PinPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFE53935)
      ..style = PaintingStyle.fill;

    final path = Path()
      ..moveTo(size.width / 2, size.height)
      ..cubicTo(
        0, size.height * 0.6,
        0, 0,
        size.width / 2, 0,
      )
      ..cubicTo(
        size.width, 0,
        size.width, size.height * 0.6,
        size.width / 2, size.height,
      );

    canvas.drawPath(path, paint);

    // Inner White Dot
    final whitePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(size.width / 2, size.height * 0.35), size.width * 0.22, whitePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ----------------------------------------------------
// 2. QUANTITY SELECTOR (Interactive Slider widget)
// ----------------------------------------------------
class QuantitySelectorIllustration extends StatefulWidget {
  const QuantitySelectorIllustration({super.key});

  @override
  State<QuantitySelectorIllustration> createState() => _QuantitySelectorIllustrationState();
}

class _QuantitySelectorIllustrationState extends State<QuantitySelectorIllustration> {
  double _liters = 35.0;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      width: 220,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0CFFB300),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Mini Gas Pump Vector
              Container(
                width: 32,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFB300), // Gold Pump
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: const Color(0xFF0A1C2A), width: 1.5),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Container(
                      width: 20,
                      height: 12,
                      color: Colors.white,
                      alignment: Alignment.center,
                      child: Text(
                        _liters.toStringAsFixed(0),
                        style: const TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: Colors.black),
                      ),
                    ),
                    const Text(
                      'King Fill',
                      style: TextStyle(fontSize: 5, fontWeight: FontWeight.w900, color: Color(0xFF0A1C2A)),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Quantity',
                    style: TextStyle(fontFamily: 'Outfit', fontWeight: FontWeight.bold, fontSize: 12, color: Color(0xFF0A1C2A)),
                  ),
                  Text(
                    '${_liters.toStringAsFixed(1)} Litres',
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: Color(0xFFFFB300)),
                  ),
                  Text(
                    'Est: \$${(_liters * 1.62).toStringAsFixed(2)}',
                    style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 6),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: const Color(0xFFFFB300),
              inactiveTrackColor: Colors.grey.shade200,
              thumbColor: const Color(0xFFFFB300),
              overlayColor: const Color(0x29FFB300),
              trackHeight: 4.0,
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8.0),
            ),
            child: Slider(
              value: _liters,
              min: 5.0,
              max: 80.0,
              onChanged: (val) {
                setState(() {
                  _liters = val;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ----------------------------------------------------
// 3. GET TOPPED UP (Worker refueling vehicle vector)
// ----------------------------------------------------
class GetToppedUpIllustration extends StatelessWidget {
  const GetToppedUpIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      width: 180,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background Sun/Circle
          Positioned(
            right: 20,
            top: 10,
            child: Container(
              width: 80,
              height: 80,
              decoration: const BoxDecoration(
                color: Color(0xFFFFFDF0),
                shape: BoxShape.circle,
              ),
            ),
          ),
          // Dispatcher/Worker Vector
          Positioned(
            left: 10,
            bottom: 0,
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    // Head
                    Container(
                      width: 22,
                      height: 22,
                      margin: const EdgeInsets.only(bottom: 55),
                      decoration: const BoxDecoration(
                        color: Color(0xFFFDD835), // Cap
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Container(
                        width: 16,
                        height: 16,
                        decoration: const BoxDecoration(
                          color: Color(0xFFFFCC80), // Face
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    // Vest / Body
                    Container(
                      width: 26,
                      height: 48,
                      margin: const EdgeInsets.only(bottom: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF6D00), // Orange safety vest
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Column(
                        children: [
                          Container(width: 4, height: 48, color: Colors.blue.shade900), // blue overalls underneath
                        ],
                      ),
                    ),
                    // Legs
                    Container(
                      width: 20,
                      height: 12,
                      color: Colors.blue.shade900,
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Gold Car Vector
          Positioned(
            right: 15,
            bottom: 5,
            child: Container(
              width: 110,
              height: 52,
              decoration: BoxDecoration(
                color: const Color(0xFFE2B034), // Gold Car
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(20),
                  topRight: Radius.circular(16),
                  bottomLeft: Radius.circular(8),
                  bottomRight: Radius.circular(8),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withValues(alpha: 0.3),
                    blurRadius: 4,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Stack(
                children: [
                  // Windows
                  Positioned(
                    left: 20,
                    top: 6,
                    child: Row(
                      children: [
                        Container(
                          width: 30,
                          height: 18,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(topLeft: Radius.circular(10)),
                          ),
                        ),
                        const SizedBox(width: 4),
                        Container(
                          width: 30,
                          height: 18,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.only(topRight: Radius.circular(8)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Wheels
                  Positioned(
                    left: 15,
                    bottom: -6,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: const BoxDecoration(color: Color(0xFF212121), shape: BoxShape.circle),
                      alignment: Alignment.center,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(color: Colors.grey, shape: BoxShape.circle),
                      ),
                    ),
                  ),
                  Positioned(
                    right: 15,
                    bottom: -6,
                    child: Container(
                      width: 20,
                      height: 20,
                      decoration: const BoxDecoration(color: Color(0xFF212121), shape: BoxShape.circle),
                      alignment: Alignment.center,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(color: Colors.grey, shape: BoxShape.circle),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Hose connecting Worker to Car
          Positioned(
            left: 32,
            bottom: 24,
            child: CustomPaint(
              size: const Size(55, 30),
              painter: HosePainter(),
            ),
          ),
        ],
      ),
    );
  }
}

class HosePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black87
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    final path = Path()
      ..moveTo(0, 0)
      ..cubicTo(size.width * 0.3, size.height * 0.8, size.width * 0.7, size.height * 0.8, size.width, 10);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ----------------------------------------------------
// 4. HERO SECTION ILLUSTRATION (Car + Worker + Phone Mockup)
// ----------------------------------------------------
class HeroIllustration extends StatelessWidget {
  const HeroIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final isMobile = constraints.maxWidth < 450;
      
      return SizedBox(
        height: isMobile ? 240 : 380,
        width: isMobile ? 320 : 540,
        child: Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            // Background Soft Green Hill Blob
            Positioned(
              left: 40,
              bottom: 20,
              child: Container(
                width: isMobile ? 200 : 340,
                height: isMobile ? 120 : 200,
                decoration: const BoxDecoration(
                  color: Color(0xFFE8F5E9), // pale green
                  borderRadius: BorderRadius.all(Radius.elliptical(250, 150)),
                ),
              ),
            ),
            // Background Trees (simple shapes)
            Positioned(
              left: 100,
              bottom: isMobile ? 80 : 140,
              child: Container(
                width: isMobile ? 35 : 60,
                height: isMobile ? 35 : 60,
                decoration: const BoxDecoration(color: Color(0xFFA5D6A7), shape: BoxShape.circle),
              ),
            ),
            Positioned(
              left: 140,
              bottom: isMobile ? 70 : 120,
              child: Container(
                width: isMobile ? 45 : 80,
                height: isMobile ? 45 : 80,
                decoration: const BoxDecoration(color: Color(0xFF81C784), shape: BoxShape.circle),
              ),
            ),
            
            // White Car Vector
            Positioned(
              left: isMobile ? 10 : 30,
              bottom: isMobile ? 10 : 20,
              child: Container(
                width: isMobile ? 180 : 320,
                height: isMobile ? 90 : 160,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(isMobile ? 35 : 60),
                    topRight: Radius.circular(isMobile ? 25 : 45),
                    bottomLeft: Radius.circular(isMobile ? 12 : 20),
                    bottomRight: Radius.circular(isMobile ? 12 : 20),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 15,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    // Windows (dark slate)
                    Positioned(
                      left: isMobile ? 45 : 80,
                      top: isMobile ? 15 : 25,
                      child: Row(
                        children: [
                          Container(
                            width: isMobile ? 40 : 70,
                            height: isMobile ? 22 : 40,
                            decoration: const BoxDecoration(
                              color: Color(0xFF2C3E50),
                              borderRadius: BorderRadius.only(topLeft: Radius.circular(20)),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            width: isMobile ? 45 : 80,
                            height: isMobile ? 22 : 40,
                            decoration: const BoxDecoration(
                              color: Color(0xFF2C3E50),
                              borderRadius: BorderRadius.only(topRight: Radius.circular(15)),
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Front Light
                    Positioned(
                      right: 0,
                      top: isMobile ? 45 : 80,
                      child: Container(
                        width: 8,
                        height: 16,
                        decoration: const BoxDecoration(
                          color: Color(0xFFFFEB3B),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(4),
                            bottomLeft: Radius.circular(4),
                          ),
                        ),
                      ),
                    ),
                    // Wheels
                    Positioned(
                      left: isMobile ? 30 : 55,
                      bottom: isMobile ? -12 : -20,
                      child: _buildWheel(isMobile),
                    ),
                    Positioned(
                      right: isMobile ? 35 : 60,
                      bottom: isMobile ? -12 : -20,
                      child: _buildWheel(isMobile),
                    ),
                  ],
                ),
              ),
            ),

            // Refueling Dispatcher
            Positioned(
              left: isMobile ? 165 : 290,
              bottom: isMobile ? 10 : 20,
              child: const HeroWorker(),
            ),

            // Phone Mockup (leaning on right side)
            Positioned(
              right: isMobile ? -10 : -30,
              bottom: isMobile ? 0 : 10,
              child: const PhoneMockup(),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildWheel(bool isMobile) {
    final size = isMobile ? 35.0 : 64.0;
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: Color(0xFF1E1E1E),
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Container(
        width: size * 0.45,
        height: size * 0.45,
        decoration: const BoxDecoration(
          color: Color(0xFFCCCCCC),
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: Container(
          width: size * 0.15,
          height: size * 0.15,
          decoration: const BoxDecoration(
            color: Color(0xFF1E1E1E),
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}

class HeroWorker extends StatelessWidget {
  const HeroWorker({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      return SizedBox(
        height: 180,
        width: 80,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            // Legs (red pants)
            Positioned(
              bottom: 0,
              child: Row(
                children: [
                  Container(width: 14, height: 60, color: const Color(0xFFD32F2F)), // Red
                  const SizedBox(width: 4),
                  Container(width: 14, height: 60, color: const Color(0xFFD32F2F)), // Red
                ],
              ),
            ),
            // Shoes
            Positioned(
              bottom: 0,
              child: Row(
                children: [
                  Container(width: 16, height: 10, color: Colors.black),
                  const SizedBox(width: 2),
                  Container(width: 16, height: 10, color: Colors.black),
                ],
              ),
            ),
            // Body (red overalls over orange shirt)
            Positioned(
              bottom: 50,
              child: Container(
                width: 36,
                height: 70,
                decoration: BoxDecoration(
                  color: const Color(0xFFD32F2F), // Red overalls
                  borderRadius: BorderRadius.circular(4),
                ),
                alignment: Alignment.topCenter,
                child: Container(
                  width: 12,
                  height: 15,
                  color: const Color(0xFFFF8F00), // Orange inner collar
                ),
              ),
            ),
            // Arms & Refueling Hose
            Positioned(
              bottom: 75,
              left: -10,
              child: Row(
                children: [
                  // Arm holding hose
                  Transform.rotate(
                    angle: -0.4,
                    child: Container(
                      width: 32,
                      height: 10,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFFCC80), // Skin tone
                        borderRadius: BorderRadius.all(Radius.circular(5)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Head & Cap
            Positioned(
              top: 10,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Cap
                  Container(
                    width: 32,
                    height: 32,
                    alignment: Alignment.topCenter,
                    child: Container(
                      width: 24,
                      height: 12,
                      decoration: const BoxDecoration(
                        color: Color(0xFFD32F2F),
                        borderRadius: BorderRadius.only(topLeft: Radius.circular(10), topRight: Radius.circular(10)),
                      ),
                    ),
                  ),
                  // Face
                  Container(
                    width: 20,
                    height: 20,
                    margin: const EdgeInsets.only(top: 8),
                    decoration: const BoxDecoration(
                      color: Color(0xFFFFCC80), // Skin
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}

class PhoneMockup extends StatelessWidget {
  const PhoneMockup({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      height: 330,
      decoration: BoxDecoration(
        color: const Color(0xFF2C3E50), // Phone bezel (dark gray/blue)
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: const Color(0xFFE53935), width: 6), // Red phone outer shell
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 20,
            offset: const Offset(8, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Container(
          color: Colors.white, // Screen background
          child: Column(
            children: [
              // Top Bar/Notch
              Container(
                height: 18,
                color: Colors.grey.shade100,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('9:41', style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold)),
                    Row(
                      children: [
                        const Icon(Icons.signal_cellular_4_bar, size: 8),
                        const SizedBox(width: 2),
                        const Icon(Icons.battery_std, size: 8),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              // App logo on phone
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Small dial vector
                  CustomPaint(
                    size: const Size(20, 20),
                    painter: SimpleDialPainter(),
                  ),
                  const SizedBox(width: 4),
                  const Text(
                    'King Fill',
                    style: TextStyle(
                      fontFamily: 'Outfit',
                      fontWeight: FontWeight.w900,
                      fontSize: 12,
                      color: Color(0xFF0A1C2A),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              // Gas pump illustration on screen
              Container(
                width: 90,
                height: 130,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300, width: 2),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Screen inside pump
                    Container(
                      width: 50,
                      height: 30,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        border: Border.all(color: Colors.grey.shade400),
                      ),
                      child: const Center(
                        child: Icon(Icons.trending_up, size: 16, color: Color(0xFFFFB300)),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Large fuel drop vector
                    Container(
                      width: 24,
                      height: 36,
                      decoration: const BoxDecoration(
                        color: Color(0xFFD32F2F), // Red drop
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(12),
                          topRight: Radius.circular(12),
                          bottomLeft: Radius.circular(12),
                          bottomRight: Radius.circular(12),
                        ),
                      ),
                      child: const Center(
                        child: Icon(Icons.opacity, color: Colors.white, size: 12),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              // ORDER button
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                width: 120,
                height: 36,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFB300), // Gold
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x33FFB300),
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: const Center(
                  child: Text(
                    'ORDER NOW',
                    style: TextStyle(
                      color: Color(0xFF0A1C2A),
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SimpleDialPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF0A1C2A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawArc(
      Rect.fromCircle(center: Offset(size.width / 2, size.height / 2), radius: size.width / 2 - 2),
      pi,
      pi * 1.5,
      false,
      paint,
    );

    final needlePaint = Paint()
      ..color = const Color(0xFFFFB300)
      ..strokeWidth = 1.5;
    canvas.drawLine(
      Offset(size.width / 2, size.height / 2),
      Offset(size.width * 0.8, size.height * 0.2),
      needlePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ----------------------------------------------------
// 5. FEATURE ICONS (Vectors for grid)
// ----------------------------------------------------
class FeatureIcon extends StatelessWidget {
  final int index;
  const FeatureIcon({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    switch (index) {
      case 0: // Gift Family and Friends
        return Image.asset(
          'assets/feature_gift_friends.png',
          width: 80,
          height: 80,
          fit: BoxFit.contain,
        );
      case 1: // Fast Delivery in Minutes
        return Image.asset(
          'assets/feature_fast_delivery.png',
          width: 80,
          height: 80,
          fit: BoxFit.contain,
        );
      case 2: // Save Fuel
        return Image.asset(
          'assets/feature_save_fuel.png',
          width: 80,
          height: 80,
          fit: BoxFit.contain,
        );
      case 3: // Fuel Price Tracker
        return Image.asset(
          'assets/feature_price_tracker.png',
          width: 80,
          height: 80,
          fit: BoxFit.contain,
        );
      case 4: // Find Nearest Fuel Station
        return Image.asset(
          'assets/feature_nearest_station.png',
          width: 80,
          height: 80,
          fit: BoxFit.contain,
        );
      case 5: // Track delivery status
        return Image.asset(
          'assets/feature_track_delivery.png',
          width: 80,
          height: 80,
          fit: BoxFit.contain,
        );
      default:
        return const Icon(Icons.help);
    }
  }
}
