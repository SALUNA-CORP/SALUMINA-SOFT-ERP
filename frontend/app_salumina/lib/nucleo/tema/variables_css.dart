import 'package:flutter/material.dart';
import 'dart:ui';

class VariablesCSS extends ThemeExtension<VariablesCSS> {
  final Color colorPrimario;
  final Color colorSecundario;
  final Color colorNeon;
  final double radioBorde;
  final double blurGlass;
  final double opacidadGlass;

  const VariablesCSS({
    required this.colorPrimario,
    required this.colorSecundario,
    required this.colorNeon,
    this.radioBorde = 20,
    this.blurGlass = 20,
    this.opacidadGlass = 0.12,
  });

  @override
  VariablesCSS copyWith({
    Color? colorPrimario,
    Color? colorSecundario,
    Color? colorNeon,
    double? radioBorde,
    double? blurGlass,
    double? opacidadGlass,
  }) {
    return VariablesCSS(
      colorPrimario: colorPrimario ?? this.colorPrimario,
      colorSecundario: colorSecundario ?? this.colorSecundario,
      colorNeon: colorNeon ?? this.colorNeon,
      radioBorde: radioBorde ?? this.radioBorde,
      blurGlass: blurGlass ?? this.blurGlass,
      opacidadGlass: opacidadGlass ?? this.opacidadGlass,
    );
  }

  @override
  ThemeExtension<VariablesCSS> lerp(ThemeExtension<VariablesCSS>? other, double t) {
    if (other is! VariablesCSS) return this;
    return VariablesCSS(
      colorPrimario: Color.lerp(colorPrimario, other.colorPrimario, t)!,
      colorSecundario: Color.lerp(colorSecundario, other.colorSecundario, t)!,
      colorNeon: Color.lerp(colorNeon, other.colorNeon, t)!,
      radioBorde: lerpDouble(radioBorde, other.radioBorde, t)!,
      blurGlass: lerpDouble(blurGlass, other.blurGlass, t)!,
      opacidadGlass: lerpDouble(opacidadGlass, other.opacidadGlass, t)!,
    );
  }
}
