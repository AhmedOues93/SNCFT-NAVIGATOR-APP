import 'package:flutter/material.dart';

class AppColors {
  static const canvas = Color(0xFFF4F8FB);
  static const surface = Color(0xFFFFFFFF);
  static const elevated = Color(0xFFF8FBFD);
  static const textPrimary = Color(0xFF102A43);
  static const textSecondary = Color(0xFF526277);
  static const textMuted = Color(0xFF7A8898);
  static const midnight = Color(0xFF0D2B52);
  static const royal = Color(0xFF1F5FAF);
  static const turquoise = Color(0xFF18B7B0);
  static const border = Color(0xFFD8E3EC);
  static const borderStrong = Color(0xFFB7C8D8);
  static const success = Color(0xFF18A46C);
  static const warning = Color(0xFFE4A93A);
  static const danger = Color(0xFFD75C5C);
  static const info = Color(0xFF2C7BE5);
}

class AppSpacing {
  static const s1 = 4.0;
  static const s2 = 8.0;
  static const s3 = 12.0;
  static const s4 = 16.0;
  static const s5 = 20.0;
  static const s6 = 24.0;
  static const s7 = 28.0;
  static const s8 = 32.0;
  static const s10 = 40.0;
  static const s12 = 48.0;
  static const s14 = 56.0;
}

class AppRadii {
  static const sm = 12.0;
  static const md = 16.0;
  static const lg = 20.0;
  static const xl = 24.0;
  static const hero = 32.0;
  static const full = 999.0;
}

class AppInsets {
  static const screen = EdgeInsets.symmetric(horizontal: AppSpacing.s5);
  static const card = EdgeInsets.all(AppSpacing.s5);
  static const denseCard = EdgeInsets.all(AppSpacing.s4);
  static const hero = EdgeInsets.all(AppSpacing.s6);
}

class AppShadows {
  static const card = [
    BoxShadow(color: Color(0x140D2B52), blurRadius: 34, offset: Offset(0, 14)),
  ];

  static const subtle = [
    BoxShadow(color: Color(0x0F102A43), blurRadius: 18, offset: Offset(0, 6)),
  ];
}

class AppGradients {
  static const hero = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0x1A0D2B52), Color(0xD10D2B52), Color(0xF00D2B52)],
    stops: [0.0, 0.74, 1.0],
  );

  static const heroAccent = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xF00D2B52), Color(0xB81F5FAF), Color(0x4718B7B0)],
  );

  static const bestCard = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0x1A18B7B0), Color(0x0D1F5FAF)],
  );
}
