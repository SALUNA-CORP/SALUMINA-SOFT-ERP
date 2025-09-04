import 'dart:ui';
import 'package:flutter/material.dart';
import '../tema/variables_css.dart';

class TarjetaGlass extends StatelessWidget {
  final Widget child;
  const TarjetaGlass({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final vars = Theme.of(context).extension<VariablesCSS>()!;
    return ClipRRect(
      borderRadius: BorderRadius.circular(vars.radioBorde),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: vars.blurGlass, sigmaY: vars.blurGlass),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.white.withOpacity(vars.opacidadGlass),
                Colors.white.withOpacity(vars.opacidadGlass * 0.6),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: vars.colorPrimario.withOpacity(0.25)),
            borderRadius: BorderRadius.circular(vars.radioBorde),
          ),
          child: child,
        ),
      ),
    );
  }
}
