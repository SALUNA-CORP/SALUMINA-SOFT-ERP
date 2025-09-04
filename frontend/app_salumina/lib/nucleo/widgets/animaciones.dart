import 'package:flutter/material.dart';

class HoverElevacion extends StatefulWidget {
  final Widget child;
  final double elevacion;
  const HoverElevacion({super.key, required this.child, this.elevacion = 6});
  @override
  State<HoverElevacion> createState() => _HoverElevacionState();
}
class _HoverElevacionState extends State<HoverElevacion> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedScale(
        duration: const Duration(milliseconds: 180),
        scale: _hover ? 1.02 : 1.0,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          transform: Matrix4.translationValues(0, _hover ? -2 : 0, 0),
          child: widget.child,
        ),
      ),
    );
  }
}
