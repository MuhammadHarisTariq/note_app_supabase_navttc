import 'package:flutter/material.dart';
import 'package:notes_taking_app/color/app_color.dart';

class TagChip extends StatelessWidget {
  final String label;
  final VoidCallback onRemove;
  const TagChip({required this.label, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: AppColor.kSurfaceContainerLow,
        border: Border.all(color: AppColor.kSurfaceVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              fontFamily: 'Manrope',
              fontSize: 12,
              color: AppColor.kOnSurface,
            ),
          ),
          const SizedBox(width: 4),
          GestureDetector(
            onTap: onRemove,
            child: Icon(
              Icons.close,
              size: 12,
              color: AppColor.kOnSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
