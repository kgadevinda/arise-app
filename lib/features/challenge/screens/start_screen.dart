import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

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
                              Transform.translate(
                                offset: Offset(0, 8),
                                child: _EnergySeal(),
                              ),
                              const SizedBox(height: 27),
                              const _NotificationPill(),
                              const SizedBox(height: 5),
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
                              const SizedBox(height: 12),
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
    return const DecoratedBox(
      decoration: BoxDecoration(
        color: Color(0xFF02040B),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF02040B), Color(0xFF120022), Color(0xFF02040B)],
          stops: [0.0, 0.5, 1.0],
        ),
      ),
    );
  }
}

class _EnergySeal extends StatelessWidget {
  const _EnergySeal();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      height: 120,
      child: Transform.translate(
        offset: const Offset(0, -12),
        child: Container(
          width: 116.4,
          height: 116.4,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF8B5CF6), Color(0xFF7C6CF5), Color(0xFF38BDF8)],
            ),
            border: Border.all(color: const Color(0x992E3F8F), width: 1.5),
            boxShadow: const [
              BoxShadow(
                color: Color(0x147B2EFF),
                blurRadius: 70,
                spreadRadius: 0,
              ),
              BoxShadow(
                color: Color(0x8C8B5CF6),
                blurRadius: 40.5,
                spreadRadius: 0,
              ),
            ],
          ),
          child: Center(
            child: Transform.translate(
              offset: const Offset(0, 4),
              child: SvgPicture.string(
                '''
<svg width="48" height="48" viewBox="0 0 48 48" fill="none" xmlns="http://www.w3.org/2000/svg">
  <path d="M27.5 3.5L7.5 26.3Q6.2 27.5 8 27.5H21.1Q22.6 27.5 22.2 29L18.5 43.2Q18 45 19.4 43.6L41 20Q42.4 18.5 40.5 18.5H27.4Q26.2 18.5 26.3 17.3L27.5 3.5Z" stroke="#EAF2FF" stroke-width="4.6" stroke-linecap="round" stroke-linejoin="round"/>
</svg>
''',
                width: 48,
                height: 48,
              ),
            ),
          ),
        ),
      ),
    );
  }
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
              color: Color(0x1FBB19FF),
              blurRadius: 10,
              spreadRadius: 0,
              offset: Offset(-6, 4),
            ),
            BoxShadow(
              color: Color(0x1A00DFFF),
              blurRadius: 10,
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
