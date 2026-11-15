import 'package:flutter/material.dart';

// Amarelo extraído dos ícones fornecidos (lupa.png, prancheta.png, sobre.png).
const Color kBrandYellow = Color(0xFFFFDE59);
const Color kBrandYellowDark = Color(0xFFE6A817);
// Marrom escuro para manter contraste sobre fundos amarelos.
const Color kBrandDark = Color(0xFF3A2E00);

ThemeData buildAppTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: kBrandYellow,
      primary: kBrandYellowDark,
      secondary: kBrandYellow,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: kBrandYellow,
      foregroundColor: kBrandDark,
      centerTitle: true,
      iconTheme: IconThemeData(color: kBrandDark),
      titleTextStyle: TextStyle(color: kBrandDark, fontSize: 20, fontWeight: FontWeight.bold),
    ),
    tabBarTheme: const TabBarThemeData(
      labelColor: kBrandDark,
      unselectedLabelColor: Color(0x993A2E00),
      indicatorColor: kBrandDark,
    ),
    cardTheme: CardThemeData(
      elevation: 2,
      margin: const EdgeInsets.all(6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    ),
    scaffoldBackgroundColor: const Color(0xFFF5F7FA),
  );
}

/// Degradê amarelo das telas de autenticação (substitui @drawable/background_azul).
const BoxDecoration kAuthBackground = BoxDecoration(
  gradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [kBrandYellow, kBrandYellowDark],
  ),
);
