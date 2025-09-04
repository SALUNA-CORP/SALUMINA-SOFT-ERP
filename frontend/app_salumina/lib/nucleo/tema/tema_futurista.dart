import 'package:flutter/material.dart';
import 'variables_css.dart';

ThemeData temaFuturistaClaro = ThemeData(
  brightness: Brightness.light,
  colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF00E5FF)),
  useMaterial3: true,
  extensions: [
    const VariablesCSS(
      colorPrimario: Color(0xFF00E5FF),
      colorSecundario: Color(0xFF7B61FF),
      colorNeon: Color(0xFF39FF14),
      radioBorde: 24,
      blurGlass: 24,
      opacidadGlass: 0.10,
    )
  ],
  pageTransitionsTheme: const PageTransitionsTheme(
    builders: {
      TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
      TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      TargetPlatform.windows: FadeUpwardsPageTransitionsBuilder(),
      TargetPlatform.macOS: FadeUpwardsPageTransitionsBuilder(),
      TargetPlatform.linux: FadeUpwardsPageTransitionsBuilder(),
    },
  ),
);

ThemeData temaFuturistaOscuro = temaFuturistaClaro.copyWith(
  brightness: Brightness.dark,
  colorScheme: ColorScheme.fromSeed(
    seedColor: const Color(0xFF00E5FF),
    brightness: Brightness.dark,
  ),
  extensions: [
    const VariablesCSS(
      colorPrimario: Color(0xFF00E5FF),
      colorSecundario: Color(0xFF7B61FF),
      colorNeon: Color(0xFF00FFA7),
      radioBorde: 24,
      blurGlass: 28,
      opacidadGlass: 0.16,
    )
  ],
);
