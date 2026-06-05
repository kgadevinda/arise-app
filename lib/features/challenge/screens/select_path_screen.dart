import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'home_screen.dart';

class SelectPathScreen extends StatefulWidget {
  static const String routeName = '/select-path';

  const SelectPathScreen({super.key});

  @override
  State<SelectPathScreen> createState() => _SelectPathScreenState();
}

class _SelectPathScreenState extends State<SelectPathScreen> {
  int _selectedIndex = 0;

  static const List<_PathOption> _paths = [
    _PathOption(
      title: 'FIGHTER',
      description: 'Masters of close combat and physical prowess',
      focus: 'Focus: Strength & Vitality',
      ability: 'Direct confrontation, high damage output',
      icon: _PathIconType.sword,
      accent: Color(0xFFFF2D3F),
      secondary: Color(0xFFFF6A14),
      glow: Color(0x66FF233A),
      surfaceStart: Color(0x662A0712),
      surfaceEnd: Color(0xA20F0309),
    ),
    _PathOption(
      title: 'ASSASSIN',
      description: 'Swift and deadly, striking from the shadows',
      focus: 'Focus: Agility & Precision',
      ability: 'Speed-based attacks, critical strikes',
      icon: _PathIconType.target,
      accent: Color(0xFFC238FF),
      secondary: Color(0xFFFF2C93),
      glow: Color(0x66C238FF),
      surfaceStart: Color(0x66340759),
      surfaceEnd: Color(0xA10D0318),
    ),
    _PathOption(
      title: 'MAGE',
      description: 'Wielders of arcane power and devastating spells',
      focus: 'Focus: Intelligence & Mana',
      ability: 'Ranged magic attacks, crowd control',
      icon: _PathIconType.bolt,
      accent: Color(0xFF287BFF),
      secondary: Color(0xFF13DDF7),
      glow: Color(0x66159DFF),
      surfaceStart: Color(0x662B2768),
      surfaceEnd: Color(0xA006102A),
    ),
    _PathOption(
      title: 'TANK',
      description: 'Immovable defenders who protect allies',
      focus: 'Focus: Defense & Endurance',
      ability: 'Damage absorption, team protection',
      icon: _PathIconType.shield,
      accent: Color(0xFF00CC66),
      secondary: Color(0xFF00E286),
      glow: Color(0x6600CC66),
      surfaceStart: Color(0x66102A22),
      surfaceEnd: Color(0xA006111A),
    ),
    _PathOption(
      title: 'STRATEGIST',
      description: 'Tactical geniuses who outthink their opponents',
      focus: 'Focus: Intelligence & Perception',
      ability: 'Buff allies, debuff enemies, analyze weaknesses',
      icon: _PathIconType.brain,
      accent: Color(0xFFFFBA00),
      secondary: Color(0xFFFF8B00),
      glow: Color(0x66FFB000),
      surfaceStart: Color(0x66361712),
      surfaceEnd: Color(0xA00E0508),
    ),
  ];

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
                              for (var i = 0; i < _paths.length; i++) ...[
                                _PathCard(
                                  option: _paths[i],
                                  selected: i == _selectedIndex,
                                  onTap: () {
                                    setState(() => _selectedIndex = i);
                                  },
                                ),
                                SizedBox(
                                  height: i == _paths.length - 1 ? 36 : 20,
                                ),
                              ],
                              const _NotePanel(),
                              const SizedBox(height: 27),
                              _ConfirmButton(
                                onPressed: () => Navigator.pushNamed(
                                  context,
                                  HomeScreen.routeName,
                                ),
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

class _PathOption {
  const _PathOption({
    required this.title,
    required this.description,
    required this.focus,
    required this.ability,
    required this.icon,
    required this.accent,
    required this.secondary,
    required this.glow,
    required this.surfaceStart,
    required this.surfaceEnd,
  });

  final String title;
  final String description;
  final String focus;
  final String ability;
  final _PathIconType icon;
  final Color accent;
  final Color secondary;
  final Color glow;
  final Color surfaceStart;
  final Color surfaceEnd;
}

enum _PathIconType { sword, target, bolt, shield, brain }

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

  final _PathOption option;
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
                      Align(
                        alignment: Alignment.center,
                        child: _InfoChip(
                          text: option.focus,
                          textColor: const Color(0xFFB986DD),
                          borderColor: const Color(0x7A7F2BB8),
                          maxWidth: 190,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Align(
                        alignment: Alignment.center,
                        child: _InfoChip(
                          text: option.ability,
                          textColor: const Color(0xFF00D3FF),
                          borderColor: const Color(0x80521E7D),
                          maxWidth: 236,
                          minHeight: 36,
                          alignLeft: true,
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

  final _PathOption option;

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

  final _PathIconType type;

  @override
  Widget build(BuildContext context) {
    if (type == _PathIconType.sword) {
      return CustomPaint(size: const Size(31, 31), painter: _SwordPainter());
    }

    final icon = switch (type) {
      _PathIconType.target => Icons.adjust_rounded,
      _PathIconType.bolt => Icons.bolt_rounded,
      _PathIconType.shield => Icons.shield_outlined,
      _PathIconType.brain => Icons.psychology_outlined,
      _PathIconType.sword => Icons.close_rounded,
    };

    return Icon(icon, color: Colors.white, size: 33);
  }
}

class _SwordPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final shadow = Paint()
      ..color = const Color(0x55FFFFFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final blade = Path()
      ..moveTo(size.width * 0.18, size.height * 0.17)
      ..lineTo(size.width * 0.72, size.height * 0.71);

    final guard = Path()
      ..moveTo(size.width * 0.45, size.height * 0.63)
      ..lineTo(size.width * 0.62, size.height * 0.46);

    final handle = Path()
      ..moveTo(size.width * 0.68, size.height * 0.74)
      ..lineTo(size.width * 0.83, size.height * 0.89);

    canvas.drawPath(blade, shadow);
    canvas.drawPath(blade, paint);
    canvas.drawPath(guard, paint);
    canvas.drawPath(handle, paint);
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
  });

  final String text;
  final Color textColor;
  final Color borderColor;
  final double maxWidth;
  final double minHeight;
  final bool alignLeft;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth, minHeight: minHeight),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0x80100617),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: borderColor, width: 1),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: alignLeft ? 14 : 12,
          vertical: 10,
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
