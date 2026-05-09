import 'package:flutter/material.dart';

class GlassIconButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  VoidCallback? func;
  GlassIconButton({
    super.key,
    required this.icon,
    required this.color,
    this.func,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: func,
      child: Container(
        width: 40,
        height: 40,
        margin: const EdgeInsets.symmetric(horizontal: 2),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFF181C20).withValues(alpha: 0.4),
          border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
        ),
        child: Icon(icon, color: color, size: 20),
      ),
    );
  }
}
