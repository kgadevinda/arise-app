import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../models/path_option.dart';
import '../providers/challenge_provider.dart';
import 'home_screen.dart';

class SelectPathScreen extends StatelessWidget {
  static const String routeName = '/select-path';

  const SelectPathScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedIndex = context.select(
      (ChallengeProvider provider) => provider.selectedPathIndex,
    );
    final paths = context.read<ChallengeProvider>().pathOptions;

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
            const Positioned.fill(child: _PathBackground()),
            Positioned.fill(
              child: SafeArea(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return SingleChildScrollView(
                      physics: const ClampingScrollPhysics(),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 31),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const SizedBox(height: 36),
                              const _GradientTitle(),
                              const SizedBox(height: 18),
                              const _Subtitle(),
                              const SizedBox(height: 41),
                              for (var i = 0; i < paths.length; i++) ...[
                                _PathCard(
                                  option: paths[i],
                                  selected: i == selectedIndex,
                                  onTap: () => context
                                      .read<ChallengeProvider>()
                                      .selectPath(i),
                                ),
                                SizedBox(
                                  height: i == paths.length - 1 ? 36 : 20,
                                ),
                              ],
                              const _NotePanel(),
                              const SizedBox(height: 27),
                              _ConfirmButton(
                                onPressed: () async {
                                  await context
                                      .read<ChallengeProvider>()
                                      .confirmSelectedPath();
                                  if (!context.mounted) return;
                                  context.go(HomeScreen.routeName);
                                },
                              ),
                              const SizedBox(height: 35),
                              const _ProgressDots(),
                              const SizedBox(height: 24),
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

class _PathBackground extends StatelessWidget {
  const _PathBackground();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(painter: _PathBackgroundPainter());
  }
}

class _PathBackgroundPainter extends CustomPainter {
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
            Color(0xFF06010A),
            Color(0xFF08020F),
            Color(0xFF050108),
            Color(0xFF010103),
          ],
          stops: [0, 0.22, 0.48, 0.76, 1],
        ).createShader(rect),
    );

    canvas.drawCircle(
      Offset(size.width * 0.5, size.height * 0.42),
      size.width * 0.42,
      Paint()
        ..shader =
            RadialGradient(
              colors: const [
                Color(0x243B0B66),
                Color(0x101D123B),
                Color(0x00000000),
              ],
            ).createShader(
              Rect.fromCircle(
                center: Offset(size.width * 0.5, size.height * 0.42),
                radius: size.width * 0.42,
              ),
            ),
    );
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
          colors: [Color(0xFFC96BFF), Color(0xFF5A87FF), Color(0xFF00DFFF)],
          stops: [0, 0.5, 1],
        ).createShader(bounds),
        child: const Text(
          'SELECT YOUR\nPATH',
          textAlign: TextAlign.center,
          softWrap: false,
          textWidthBasis: TextWidthBasis.longestLine,
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'Orbitron',
            fontSize: 31,
            fontWeight: FontWeight.w400,
            letterSpacing: 1.9,
            height: 1.18,
          ),
        ),
      ),
    );
  }
}

class _Subtitle extends StatelessWidget {
  const _Subtitle();

  @override
  Widget build(BuildContext context) {
    return const Text(
      'Choose your combat specialization. This determines\nyour initial stat distribution.',
      textAlign: TextAlign.center,
      style: TextStyle(
        color: Color(0xFF9990A3),
        fontFamily: 'Rajdhani',
        fontSize: 14,
        fontWeight: FontWeight.w300,
        letterSpacing: 0.1,
        height: 1.55,
      ),
    );
  }
}

class _PathCard extends StatelessWidget {
  const _PathCard({
    required this.option,
    required this.selected,
    required this.onTap,
  });

  final PathOption option;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 364),
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          constraints: const BoxConstraints(minHeight: 236),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9),
            border: Border.all(
              color: selected
                  ? option.accent
                  : option.accent.withValues(alpha: 0.75),
              width: selected ? 1.25 : 1,
            ),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [option.surfaceStart, option.surfaceEnd],
            ),
            boxShadow: [
              if (selected)
                BoxShadow(
                  color: option.glow,
                  blurRadius: 22,
                  spreadRadius: -8,
                  offset: const Offset(0, 8),
                ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Stack(
              children: [
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: Container(
                    height: 4,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [option.accent, option.secondary],
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 26, 22, 22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _ClassIcon(option: option),
                          const SizedBox(width: 18),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  option.title,
                                  style: const TextStyle(
                                    color: Color(0xFFF5EFF8),
                                    fontFamily: 'Orbitron',
                                    fontSize: 23,
                                    fontWeight: FontWeight.w400,
                                    letterSpacing: 1,
                                    height: 1,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  option.description,
                                  style: const TextStyle(
                                    color: Color(0xFFC3B9CA),
                                    fontFamily: 'Rajdhani',
                                    fontSize: 14,
                                    fontWeight: FontWeight.w300,
                                    letterSpacing: 0.1,
                                    height: 1.48,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.only(left: 80),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _InfoChip(
                              text: option.focus,
                              textColor: const Color(0xFFB986DD),
                              borderColor: const Color(0x7A7F2BB8),
                              maxWidth: 190,
                            ),
                            const SizedBox(height: 10),
                            _InfoChip(
                              text: option.ability,
                              textColor: const Color(0xFF00D3FF),
                              borderColor: const Color(0x80265470),
                              maxWidth: 232,
                              minHeight: option.ability.contains('\n')
                                  ? 62
                                  : 38,
                              alignLeft: true,
                              isAbility: true,
                              fixedWidth: true,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ClassIcon extends StatelessWidget {
  const _ClassIcon({required this.option});

  final PathOption option;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 62,
      height: 62,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [option.accent, option.secondary],
        ),
      ),
      child: Center(child: _IconGlyph(type: option.icon)),
    );
  }
}

class _IconGlyph extends StatelessWidget {
  const _IconGlyph({required this.type});

  final PathIconType type;

  @override
  Widget build(BuildContext context) {
    final painter = switch (type) {
      PathIconType.sword => _SwordPainter(),
      PathIconType.target => _TargetPainter(),
      PathIconType.bolt => _BoltPainter(),
      PathIconType.shield => _ShieldPainter(),
      PathIconType.brain => _BrainPainter(),
    };

    return CustomPaint(size: const Size(34, 34), painter: painter);
  }
}

Paint _whiteStroke(double width) {
  return Paint()
    ..color = Colors.white
    ..style = PaintingStyle.stroke
    ..strokeWidth = width
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;
}

class _SwordPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = _whiteStroke(2.9);
    final scaleX = size.width / 24;
    final scaleY = size.height / 24;
    Offset point(double x, double y) => Offset(x * scaleX, y * scaleY);

    final blade = Path()
      ..moveTo(point(14.5, 17.5).dx, point(14.5, 17.5).dy)
      ..lineTo(point(3, 6).dx, point(3, 6).dy)
      ..lineTo(point(3, 3).dx, point(3, 3).dy)
      ..lineTo(point(6, 3).dx, point(6, 3).dy)
      ..lineTo(point(17.5, 14.5).dx, point(17.5, 14.5).dy);

    final guard = Path()
      ..moveTo(point(13, 19).dx, point(13, 19).dy)
      ..lineTo(point(19, 13).dx, point(19, 13).dy);

    final handle = Path()
      ..moveTo(point(16, 16).dx, point(16, 16).dy)
      ..lineTo(point(20, 20).dx, point(20, 20).dy);

    final pommel = Path()
      ..moveTo(point(19, 21).dx, point(19, 21).dy)
      ..lineTo(point(21, 19).dx, point(21, 19).dy);

    canvas.drawPath(blade, paint);
    canvas.drawPath(guard, paint);
    canvas.drawPath(handle, paint);
    canvas.drawPath(pommel, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TargetPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.5, size.height * 0.5);
    final paint = _whiteStroke(2.5);

    canvas.drawCircle(center, size.width * 0.31, paint);
    canvas.drawCircle(center, size.width * 0.19, paint);
    canvas.drawCircle(center, size.width * 0.07, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _BoltPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width * 0.58, size.height * 0.12)
      ..lineTo(size.width * 0.23, size.height * 0.53)
      ..lineTo(size.width * 0.47, size.height * 0.53)
      ..lineTo(size.width * 0.37, size.height * 0.88)
      ..lineTo(size.width * 0.79, size.height * 0.39)
      ..lineTo(size.width * 0.54, size.height * 0.39)
      ..lineTo(size.width * 0.58, size.height * 0.12);

    canvas.drawPath(path, _whiteStroke(2.5));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ShieldPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width * 0.5, size.height * 0.13)
      ..cubicTo(
        size.width * 0.6,
        size.height * 0.22,
        size.width * 0.73,
        size.height * 0.25,
        size.width * 0.82,
        size.height * 0.27,
      )
      ..lineTo(size.width * 0.82, size.height * 0.52)
      ..cubicTo(
        size.width * 0.82,
        size.height * 0.71,
        size.width * 0.67,
        size.height * 0.84,
        size.width * 0.5,
        size.height * 0.91,
      )
      ..cubicTo(
        size.width * 0.33,
        size.height * 0.84,
        size.width * 0.18,
        size.height * 0.71,
        size.width * 0.18,
        size.height * 0.52,
      )
      ..lineTo(size.width * 0.18, size.height * 0.27)
      ..cubicTo(
        size.width * 0.27,
        size.height * 0.25,
        size.width * 0.4,
        size.height * 0.22,
        size.width * 0.5,
        size.height * 0.13,
      );

    canvas.drawPath(path, _whiteStroke(2.4));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _BrainPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = _whiteStroke(2.4);

    final left = Path()
      ..moveTo(size.width * 0.46, size.height * 0.2)
      ..cubicTo(
        size.width * 0.32,
        size.height * 0.1,
        size.width * 0.18,
        size.height * 0.21,
        size.width * 0.21,
        size.height * 0.36,
      )
      ..cubicTo(
        size.width * 0.08,
        size.height * 0.43,
        size.width * 0.12,
        size.height * 0.62,
        size.width * 0.26,
        size.height * 0.64,
      )
      ..cubicTo(
        size.width * 0.23,
        size.height * 0.79,
        size.width * 0.39,
        size.height * 0.88,
        size.width * 0.49,
        size.height * 0.76,
      )
      ..lineTo(size.width * 0.49, size.height * 0.23);

    final right = Path()
      ..moveTo(size.width * 0.54, size.height * 0.2)
      ..cubicTo(
        size.width * 0.68,
        size.height * 0.1,
        size.width * 0.82,
        size.height * 0.21,
        size.width * 0.79,
        size.height * 0.36,
      )
      ..cubicTo(
        size.width * 0.92,
        size.height * 0.43,
        size.width * 0.88,
        size.height * 0.62,
        size.width * 0.74,
        size.height * 0.64,
      )
      ..cubicTo(
        size.width * 0.77,
        size.height * 0.79,
        size.width * 0.61,
        size.height * 0.88,
        size.width * 0.51,
        size.height * 0.76,
      )
      ..lineTo(size.width * 0.51, size.height * 0.23);

    final folds = Path()
      ..moveTo(size.width * 0.34, size.height * 0.29)
      ..cubicTo(
        size.width * 0.43,
        size.height * 0.32,
        size.width * 0.38,
        size.height * 0.47,
        size.width * 0.3,
        size.height * 0.47,
      )
      ..moveTo(size.width * 0.66, size.height * 0.29)
      ..cubicTo(
        size.width * 0.57,
        size.height * 0.32,
        size.width * 0.62,
        size.height * 0.47,
        size.width * 0.7,
        size.height * 0.47,
      )
      ..moveTo(size.width * 0.35, size.height * 0.62)
      ..cubicTo(
        size.width * 0.43,
        size.height * 0.6,
        size.width * 0.42,
        size.height * 0.72,
        size.width * 0.33,
        size.height * 0.73,
      )
      ..moveTo(size.width * 0.65, size.height * 0.62)
      ..cubicTo(
        size.width * 0.57,
        size.height * 0.6,
        size.width * 0.58,
        size.height * 0.72,
        size.width * 0.67,
        size.height * 0.73,
      );

    canvas.drawPath(left, paint);
    canvas.drawPath(right, paint);
    canvas.drawPath(folds, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({
    required this.text,
    required this.textColor,
    required this.borderColor,
    required this.maxWidth,
    this.minHeight = 36,
    this.alignLeft = false,
    this.isAbility = false,
    this.fixedWidth = false,
  });

  final String text;
  final Color textColor;
  final Color borderColor;
  final double maxWidth;
  final double minHeight;
  final bool alignLeft;
  final bool isAbility;
  final bool fixedWidth;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(
        minWidth: fixedWidth ? maxWidth : 0,
        maxWidth: maxWidth,
        minHeight: minHeight,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: isAbility ? const Color(0x9006070E) : const Color(0x80100617),
          borderRadius: BorderRadius.circular(isAbility ? 7 : 8),
          border: Border.all(color: borderColor, width: 1),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: alignLeft ? 14 : 12,
          vertical: isAbility ? 11 : 10,
        ),
        child: Text(
          text,
          textAlign: alignLeft ? TextAlign.left : TextAlign.center,
          style: TextStyle(
            color: textColor,
            fontFamily: 'Rajdhani',
            fontSize: 12,
            fontWeight: FontWeight.w400,
            letterSpacing: 0.1,
            height: 1.35,
          ),
        ),
      ),
    );
  }
}

class _NotePanel extends StatelessWidget {
  const _NotePanel();

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 364),
      child: SizedBox(
        width: double.infinity,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: const Color(0xFF77239E), width: 1),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0x80300A47), Color(0x59170528)],
            ),
          ),
          padding: const EdgeInsets.fromLTRB(19, 21, 19, 20),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'NOTE',
                style: TextStyle(
                  color: Color(0xFFA571C8),
                  fontFamily: 'Rajdhani',
                  fontSize: 12,
                  fontWeight: FontWeight.w300,
                  letterSpacing: 0.25,
                  height: 1,
                ),
              ),
              SizedBox(height: 11),
              Text(
                'Your class choice affects initial stats but does not\nlimit your growth. All stats can be improved through\ntraining and quests.',
                style: TextStyle(
                  color: Color(0xFFD4CBDC),
                  fontFamily: 'Rajdhani',
                  fontSize: 14,
                  fontWeight: FontWeight.w300,
                  letterSpacing: 0.1,
                  height: 1.55,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ConfirmButton extends StatelessWidget {
  const _ConfirmButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 364),
      child: SizedBox(
        width: double.infinity,
        height: 66,
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(11),
            gradient: const LinearGradient(
              colors: [Color(0xFFA914FF), Color(0xFF00DFF3)],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(2),
            child: Material(
              color: Colors.black,
              borderRadius: BorderRadius.circular(9),
              child: InkWell(
                onTap: onPressed,
                borderRadius: BorderRadius.circular(9),
                child: Center(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Text(
                        'CONFIRM SELECTION',
                        style: TextStyle(
                          color: Color(0xFFECE8F1),
                          fontFamily: 'Orbitron',
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                          letterSpacing: 0.8,
                          height: 1,
                        ),
                      ),
                      SizedBox(width: 12),
                      Icon(
                        Icons.arrow_forward_rounded,
                        color: Color(0xFFECE8F1),
                        size: 22,
                      ),
                    ],
                  ),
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
        _ProgressDot(color: Color(0xFFB543FF)),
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
      width: 9,
      height: 9,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
