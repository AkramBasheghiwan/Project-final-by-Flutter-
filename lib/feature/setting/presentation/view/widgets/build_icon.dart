import 'package:flutter/material.dart';

class BuildIcon extends StatelessWidget {
  const BuildIcon({super.key, required this.icon, required this.iconColor});

  final IconData icon;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: iconColor.withValues(
          alpha: 0.15,
        ), // Light background matching the color
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, color: iconColor, size: 22),
    );
  }
}
