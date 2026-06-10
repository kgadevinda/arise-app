import 'package:flutter/material.dart';

enum PathIconType { sword, target, bolt, shield, brain }

class PathOption {
  const PathOption({
    required this.id,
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

  final String id;
  final String title;
  final String description;
  final String focus;
  final String ability;
  final PathIconType icon;
  final Color accent;
  final Color secondary;
  final Color glow;
  final Color surfaceStart;
  final Color surfaceEnd;
}

const challengePathOptions = [
  PathOption(
    id: 'fighter',
    title: 'FIGHTER',
    description: 'Masters of close combat and physical prowess',
    focus: 'Focus: Strength & Vitality',
    ability: 'Direct confrontation, high damage\noutput',
    icon: PathIconType.sword,
    accent: Color(0xFFFF2D3F),
    secondary: Color(0xFFFF6A14),
    glow: Color(0x66FF233A),
    surfaceStart: Color(0x662A0712),
    surfaceEnd: Color(0xA20F0309),
  ),
  PathOption(
    id: 'assassin',
    title: 'ASSASSIN',
    description: 'Swift and deadly, striking from the shadows',
    focus: 'Focus: Agility & Precision',
    ability: 'Speed-based attacks, critical strikes',
    icon: PathIconType.target,
    accent: Color(0xFFC238FF),
    secondary: Color(0xFFFF2C93),
    glow: Color(0x66C238FF),
    surfaceStart: Color(0x66340759),
    surfaceEnd: Color(0xA10D0318),
  ),
  PathOption(
    id: 'mage',
    title: 'MAGE',
    description: 'Wielders of arcane power and devastating spells',
    focus: 'Focus: Intelligence & Mana',
    ability: 'Ranged magic attacks, crowd control',
    icon: PathIconType.bolt,
    accent: Color(0xFF287BFF),
    secondary: Color(0xFF13DDF7),
    glow: Color(0x66159DFF),
    surfaceStart: Color(0x662B2768),
    surfaceEnd: Color(0xA006102A),
  ),
  PathOption(
    id: 'tank',
    title: 'TANK',
    description: 'Immovable defenders who protect allies',
    focus: 'Focus: Defense & Endurance',
    ability: 'Damage absorption, team protection',
    icon: PathIconType.shield,
    accent: Color(0xFF00CC66),
    secondary: Color(0xFF00E286),
    glow: Color(0x6600CC66),
    surfaceStart: Color(0x66102A22),
    surfaceEnd: Color(0xA006111A),
  ),
  PathOption(
    id: 'strategist',
    title: 'STRATEGIST',
    description: 'Tactical geniuses who outthink their opponents',
    focus: 'Focus: Intelligence & Perception',
    ability: 'Buff allies, debuff enemies, analyze\nweaknesses',
    icon: PathIconType.brain,
    accent: Color(0xFFFFBA00),
    secondary: Color(0xFFFF8B00),
    glow: Color(0x66FFB000),
    surfaceStart: Color(0x66361712),
    surfaceEnd: Color(0xA00E0508),
  ),
];
