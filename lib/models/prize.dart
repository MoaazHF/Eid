import 'package:flutter/material.dart';

class Prize {
  final String label;
  final String emoji;
  final String emailText;
  final int weight;
  final Color color;

  const Prize({
    required this.label,
    required this.emoji,
    required this.emailText,
    required this.weight,
    required this.color,
  });
}

const List<Prize> kPrizes = [
  Prize(
    label: 'حظ أوفر',
    emoji: '🍀',
    emailText: 'حظ أوفر! جرب مرة تانية في المرة الجاية 😄',
    weight: 40,
    color: Color(0xFF8E8E93),
  ),
  Prize(
    label: 'كيلو لحمة',
    emoji: '🥩',
    emailText: 'مبروك! ربحت كيلو لحمة ضاني طازة 🥩 — هتتواصل معاك الشركة لتسليمها',
    weight: 30,
    color: Color(0xFFE53935),
  ),
  Prize(
    label: 'يوم أجازة',
    emoji: '🏖️',
    emailText: 'مبروك! ربحت يوم أجازة مدفوعة 🏖️ — تنسق موعدها مع مديرك المباشر',
    weight: 20,
    color: Color(0xFF039BE5),
  ),
  Prize(
    label: '1\$',
    emoji: '💵',
    emailText: 'مبروك! ربحت عيدية 1\$ 💵 — هتتحول على حسابك قريباً',
    weight: 8,
    color: Color(0xFF43A047),
  ),
  Prize(
    label: '5\$',
    emoji: '🤑',
    emailText: 'مبروك!! ربحت عيدية 5\$ 🤑🎉 — إنت محظوظ! هتتحول على حسابك قريباً',
    weight: 2,
    color: Color(0xFFF5962A),
  ),
];
