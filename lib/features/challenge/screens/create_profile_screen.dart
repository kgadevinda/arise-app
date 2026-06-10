import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../providers/challenge_provider.dart';
import 'select_path_screen.dart';

class CreateProfileScreen extends StatelessWidget {
  static const String routeName = '/create-profile';

  const CreateProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final challengeProvider = context.read<ChallengeProvider>();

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
            const Positioned.fill(child: _ProfileBackground()),
            Positioned.fill(
              child: SafeArea(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final height = constraints.maxHeight;
                    final topSpacing = (height * 0.075).clamp(34.0, 56.0);

                    return SingleChildScrollView(
                      physics: const ClampingScrollPhysics(),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(
                            minHeight: height,
                            maxWidth: 393,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                SizedBox(height: topSpacing),
                                const Center(child: _ProfileSeal()),
                                const SizedBox(height: 24),
                                const _GradientTitle(),
                                const SizedBox(height: 10),
                                const Text(
                                  'Register your identity with the System',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Color(0xFF86798F),
                                    fontFamily: 'Rajdhani',
                                    fontSize: 13,
                                    fontWeight: FontWeight.w300,
                                    letterSpacing: 0.1,
                                    height: 1.3,
                                  ),
                                ),
                                const SizedBox(height: 31),
                                const _SectionLabel('HUNTER NAME'),
                                const SizedBox(height: 9),
                                _HunterNameField(
                                  initialValue: challengeProvider.hunterName,
                                  onChanged: challengeProvider.setHunterName,
                                ),
                                const SizedBox(height: 8),
                                const Text(
                                  'This name will be displayed throughout your journey',
                                  style: TextStyle(
                                    color: Color(0xFF58515F),
                                    fontFamily: 'Rajdhani',
                                    fontSize: 10,
                                    fontWeight: FontWeight.w300,
                                    letterSpacing: 0.1,
                                    height: 1.25,
                                  ),
                                ),
                                const SizedBox(height: 23),
                                const _SystemCard(
                                  label: 'INITIAL ASSIGNMENT',
                                  message:
                                      'All future growth will be revealed through dedication.',
                                  borderColor: Color(0xFF8422A7),
                                  backgroundStart: Color(0x80310A49),
                                  backgroundEnd: Color(0x59210539),
                                ),
                                const SizedBox(height: 12),
                                const _SystemCard(
                                  label: 'SYSTEM RECORD',
                                  message:
                                      'The System will track your progress, achievements, and growth permanently.',
                                  borderColor: Color(0xFF005C89),
                                  backgroundStart: Color(0x6B061B43),
                                  backgroundEnd: Color(0x5C071534),
                                  labelColor: Color(0xFF00D9FF),
                                ),
                                const SizedBox(height: 21),
                                _ContinueButton(
                                  onPressed: () async {
                                    await challengeProvider.saveHunterName();
                                    if (!context.mounted) return;
                                    context.go(SelectPathScreen.routeName);
                                  },
                                ),
                                const SizedBox(height: 27),
                                const _ProgressDots(),
                                const SizedBox(height: 24),
                              ],
                            ),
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

class _ProfileBackground extends StatelessWidget {
  const _ProfileBackground();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _ProfileBackgroundPainter());
  }
}

class _ProfileBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    canvas.drawRect(rect, Paint()..color = const Color(0xFF02040B));

    canvas.drawRect(
      rect,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF000000),
            Color(0xD9000000),
            Color(0x2E3C0366),
            Color(0xD9000000),
            Color(0xFF000000),
          ],
          stops: [0, 0.2, 0.5, 0.8, 1],
        ).createShader(rect),
    );

    canvas.drawRect(
      rect,
      Paint()
        ..shader = const RadialGradient(
          center: Alignment(0, -0.02),
          radius: 0.62,
          colors: [
            Color(0x1A7B2EFF),
            Color(0x0F7B2EFF),
            Color(0x067B2EFF),
            Color(0x00000000),
          ],
          stops: [0, 0.42, 0.72, 1],
        ).createShader(rect),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ProfileSeal extends StatelessWidget {
  const _ProfileSeal();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 68,
      height: 68,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF8B5CF6), Color(0xFF8B5CF6), Color(0xFF38BDF8)],
          stops: [0.0, 0.65, 1.0],
        ),
        border: Border.all(color: const Color(0x993347A8), width: 1.5),
        boxShadow: const [
          BoxShadow(color: Color(0xAA6D27FF), blurRadius: 32, spreadRadius: 2),
        ],
      ),
      child: const Center(
        child: CustomPaint(
          size: Size(38.5, 38.5),
          painter: _ProfileIconPainter(),
        ),
      ),
    );
  }
}

class _ProfileIconPainter extends CustomPainter {
  const _ProfileIconPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.45
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawCircle(
      Offset(size.width * 0.5, size.height * 0.35),
      size.width * 0.16,
      paint,
    );

    final shoulders = Path()
      ..moveTo(size.width * 0.22, size.height * 0.78)
      ..lineTo(size.width * 0.22, size.height * 0.72)
      ..cubicTo(
        size.width * 0.22,
        size.height * 0.61,
        size.width * 0.31,
        size.height * 0.55,
        size.width * 0.42,
        size.height * 0.55,
      )
      ..lineTo(size.width * 0.58, size.height * 0.55)
      ..cubicTo(
        size.width * 0.69,
        size.height * 0.55,
        size.width * 0.78,
        size.height * 0.61,
        size.width * 0.78,
        size.height * 0.72,
      )
      ..lineTo(size.width * 0.78, size.height * 0.78);

    canvas.drawPath(shoulders, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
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
          colors: [Color(0xFFB76BFF), Color(0xFF3994FF), Color(0xFF00E4FF)],
          stops: [0, 0.52, 1],
        ).createShader(bounds),
        child: const Text(
          'CREATE PROFILE',
          textAlign: TextAlign.center,
          softWrap: false,
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'Orbitron',
            fontSize: 24,
            fontWeight: FontWeight.w400,
            letterSpacing: 1.45,
            height: 1,
          ),
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xFFB574FF),
        fontFamily: 'Orbitron',
        fontSize: 12,
        fontWeight: FontWeight.w400,
        letterSpacing: 0.6,
        height: 1,
      ),
    );
  }
}

class _HunterNameField extends StatelessWidget {
  const _HunterNameField({required this.initialValue, required this.onChanged});

  final String initialValue;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42,
      child: TextFormField(
        initialValue: initialValue,
        onChanged: onChanged,
        cursorColor: const Color(0xFFB96CFF),
        style: const TextStyle(
          color: Color(0xFFECE8F1),
          fontFamily: 'Rajdhani',
          fontSize: 17,
          fontWeight: FontWeight.w400,
          letterSpacing: 0.2,
          height: 1,
        ),
        decoration: InputDecoration(
          hintText: 'Enter your name',
          hintStyle: const TextStyle(
            color: Color(0xFF6F627A),
            fontFamily: 'Rajdhani',
            fontSize: 17,
            fontWeight: FontWeight.w400,
            letterSpacing: 0.2,
          ),
          filled: true,
          fillColor: const Color(0xB5091422),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 12,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: const BorderSide(color: Color(0xFF313075), width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: const BorderSide(color: Color(0xFF9A32E5), width: 1.2),
          ),
        ),
      ),
    );
  }
}

class _SystemCard extends StatelessWidget {
  const _SystemCard({
    required this.label,
    required this.message,
    required this.borderColor,
    required this.backgroundStart,
    required this.backgroundEnd,
    this.labelColor = const Color(0xFFB574FF),
  });

  final String label;
  final String message;
  final Color borderColor;
  final Color backgroundStart;
  final Color backgroundEnd;
  final Color labelColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 82),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: borderColor, width: 1),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [backgroundStart, backgroundEnd],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 13, 14, 13),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: labelColor,
                fontFamily: 'Orbitron',
                fontSize: 8,
                fontWeight: FontWeight.w400,
                letterSpacing: 0.4,
                height: 1.2,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              softWrap: true,
              style: const TextStyle(
                color: Color(0xFFC1B8CA),
                fontFamily: 'Rajdhani',
                fontSize: 12,
                fontWeight: FontWeight.w300,
                letterSpacing: 0.1,
                height: 1.38,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ContinueButton extends StatelessWidget {
  const _ContinueButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: const LinearGradient(
            colors: [Color(0xFFA914FF), Color(0xFF00DFF3)],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(1.8),
          child: Material(
            color: Colors.black,
            borderRadius: BorderRadius.circular(8),
            child: InkWell(
              onTap: onPressed,
              borderRadius: BorderRadius.circular(8),
              child: Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Text(
                      'CONTINUE',
                      style: TextStyle(
                        color: Color(0xFF9A909D),
                        fontFamily: 'Orbitron',
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        letterSpacing: 0.8,
                        height: 1,
                      ),
                    ),
                    SizedBox(width: 9),
                    Icon(
                      Icons.arrow_forward_rounded,
                      color: Color(0xFF9A909D),
                      size: 18,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ProgressDots extends StatelessWidget {
  const _ProgressDots();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        _ProgressDot(color: Color(0xFFB543FF)),
        SizedBox(width: 8),
        _ProgressDot(color: Color(0xFF4F5962)),
        SizedBox(width: 8),
        _ProgressDot(color: Color(0xFF4F5962)),
        SizedBox(width: 8),
        _ProgressDot(color: Color(0xFF4F5962)),
      ],
    );
  }
}

class _ProgressDot extends StatelessWidget {
  const _ProgressDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 7,
      height: 7,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
