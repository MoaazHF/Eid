import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_theme.dart';

class AttemptIndicator extends StatelessWidget {
  const AttemptIndicator({
    super.key,
    required this.attemptsLeft,
    this.maxAttempts = 3,
  });

  final int attemptsLeft;
  final int maxAttempts;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'المحاولات المتبقية: $attemptsLeft/$maxAttempts',
          style: GoogleFonts.tajawal(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: kTextDark,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(maxAttempts, (index) {
            final active = index < attemptsLeft;
            return Container(
              width: 12,
              height: 12,
              margin: const EdgeInsets.symmetric(horizontal: 6),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: active ? kPrimaryOrange : kTextGrey,
              ),
            );
          }),
        ),
      ],
    );
  }
}
