import 'package:flutter/material.dart';
import 'package:notes_taking_app/color/app_color.dart';

class ToolBtn extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  VoidCallback? onPress;
  ToolBtn({required this.icon, required this.tooltip, this.onPress});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        borderRadius: BorderRadius.circular(4),
        onTap: onPress,
        child: Container(
          width: 32,
          height: 32,
          alignment: Alignment.center,
          child: Icon(icon, size: 18, color: AppColor.kOnSurfaceVariant),
        ),
      ),
    );
  }
}
