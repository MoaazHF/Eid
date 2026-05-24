import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const kPrimaryOrange = Color(0xFFF5962A);
const kBackgroundCream = Color(0xFFFAF8F5);
const kTextDark = Color(0xFF1C1C1E);
const kTextGrey = Color(0xFF8E8E93);
const kCardWhite = Color(0xFFFFFFFF);
const kSuccessGreen = Color(0xFF34C759);
const kShadowColor = Color(0x14000000);

const kRadiusCard = 16.0;
const kRadiusButton = 12.0;

ThemeData buildAppTheme() => ThemeData(
      fontFamily: GoogleFonts.tajawal().fontFamily,
      colorScheme: ColorScheme.fromSeed(seedColor: kPrimaryOrange),
      scaffoldBackgroundColor: kBackgroundCream,
      useMaterial3: true,
    );
