import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';

class BsMonogram extends StatelessWidget {
  const BsMonogram({super.key, this.size = 36});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.obsidian,
        borderRadius: BorderRadius.circular(size * 0.16),
        border: Border.all(color: AppColors.blue.withValues(alpha: 0.75)),
        boxShadow: [
          BoxShadow(
            color: AppColors.yellow.withValues(alpha: 0.18),
            blurRadius: 10,
          ),
        ],
      ),
      child: Text(
        'Z',
        style: GoogleFonts.syne(
          fontSize: size * 0.5,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
          color: AppColors.yellow,
        ),
      ),
    );
  }
}
