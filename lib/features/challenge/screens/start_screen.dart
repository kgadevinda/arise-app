import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'create_profile_screen.dart';

class StartScreen extends StatelessWidget {
  static const String routeName = '/start';

  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: Colors.black,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            const Positioned.fill(child: _SystemBackground()),
            Positioned.fill(
              child: SafeArea(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final height = constraints.maxHeight;
                    final topSpacing = (height * 0.21).clamp(82.0, 160.0);

                    return SingleChildScrollView(
                      physics: const ClampingScrollPhysics(),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(minHeight: height),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(height: topSpacing),
                              const _EnergySeal(),
                              const SizedBox(height: 27),
                              const _NotificationPill(),
                              const SizedBox(height: 25),
                              const _GradientTitle(),
                              const SizedBox(height: 15),
                              const Text(
                                'You have been chosen as a Player.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFFD8D0DF),
                                  fontFamily: 'Rajdhani',
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: 0.2,
                                  height: 1.35,
                                ),
                              ),
                              const SizedBox(height: 11),
                              const Text(
                                'Complete awakening to unlock unlimited growth potential.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFF8F8698),
                                  fontFamily: 'Rajdhani',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w300,
                                  letterSpacing: 0.1,
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 44),
                              _AwakeningButton(
                                onPressed: () => Navigator.pushNamed(
                                  context,
                                  CreateProfileScreen.routeName,
                                ),
                              ),
                              const SizedBox(height: 24),
                              const Text(
                                'The System is watching. The System is waiting.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFF5F5867),
                                  fontFamily: 'Rajdhani',
                                  fontSize: 10,
                                  fontWeight: FontWeight.w300,
                                  letterSpacing: 0.1,
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 28),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SystemBackground extends StatelessWidget {
  const _SystemBackground();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _SystemBackgroundPainter());
  }
}

class _SystemBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF020105),
            Color(0xFF050109),
            Color(0xFF07020D),
            Color(0xFF040107),
            Color(0xFF010103),
          ],
          stops: [0, 0.22, 0.46, 0.74, 1],
        ).createShader(rect),
    );

    canvas.drawCircle(
      const Offset(2, 2),
      1.8,
      Paint()..color = const Color(0xFFB54AFF),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _EnergySeal extends StatelessWidget {
  const _EnergySeal();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 86,
      height: 86,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF8E49FF), Color(0xFF10C8D8)],
        ),
        border: Border.all(color: const Color(0xFF6B39D4), width: 1.4),
        boxShadow: const [
          BoxShadow(color: Color(0xA05F24FF), blurRadius: 38, spreadRadius: 4),
        ],
      ),
      child: Center(
        child: CustomPaint(
          size: const Size(47, 47),
          painter: _LightningPainter(),
        ),
      ),
    );
  }
}

class _LightningPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width * 0.58, size.height * 0.1)
      ..lineTo(size.width * 0.2, size.height * 0.48)
      ..lineTo(size.width * 0.46, size.height * 0.48)
      ..lineTo(size.width * 0.36, size.height * 0.9)
      ..lineTo(size.width * 0.8, size.height * 0.38)
      ..lineTo(size.width * 0.53, size.height * 0.38)
      ..lineTo(size.width * 0.58, size.height * 0.1);

    canvas.drawPath(
      path,
      Paint()
        ..color = const Color(0x551AE8FF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 7
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    canvas.drawPath(
      path,
      Paint()
        ..color = const Color(0xFFE9F6FF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.4
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _NotificationPill extends StatelessWidget {
  const _NotificationPill();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 31,
      decoration: BoxDecoration(
        color: const Color(0x66320D4F),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF7E24C8), width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.auto_awesome, size: 14, color: Color(0xFFD78BFF)),
              SizedBox(width: 7),
              Text(
                'SYSTEM NOTIFICATION',
                style: TextStyle(
                  color: Color(0xFFC6B3D7),
                  fontFamily: 'Orbitron',
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0.6,
                  height: 1,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GradientTitle extends StatelessWidget {
  const _GradientTitle();

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: ShaderMask(
        blendMode: BlendMode.srcIn,
        shaderCallback: (bounds) => const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [Color(0xFFC06CFF), Color(0xFF1D8BFF), Color(0xFF00F3FF)],
          stops: [0, 0.48, 1],
        ).createShader(bounds),
        child: const Text(
          'YOU HAVE BEEN\nSELECTED',
          textAlign: TextAlign.center,
          softWrap: false,
          textWidthBasis: TextWidthBasis.longestLine,
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'Orbitron',
            fontSize: 27,
            fontWeight: FontWeight.w400,
            letterSpacing: 1.6,
            height: 1.13,
          ),
        ),
      ),
    );
  }
}

class _AwakeningButton extends StatelessWidget {
  const _AwakeningButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 304),
      child: Container(
        height: 55,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: const LinearGradient(
            colors: [Color(0xFFB319FF), Color(0xFF00DFFF)],
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x3EBB19FF),
              blurRadius: 18,
              spreadRadius: 0,
              offset: Offset(-6, 4),
            ),
            BoxShadow(
              color: Color(0x3300DFFF),
              blurRadius: 18,
              spreadRadius: 0,
              offset: Offset(7, 4),
            ),
          ],
        ),
        padding: const EdgeInsets.all(2),
        child: Material(
          color: Colors.black,
          borderRadius: BorderRadius.circular(8),
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(8),
            child: const Center(
              child: Text(
                'START AWAKENING',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontFamily: 'Orbitron',
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1,
                  height: 1,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
