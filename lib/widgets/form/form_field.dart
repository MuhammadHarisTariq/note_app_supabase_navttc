import 'package:flutter/material.dart';
import 'package:notes_taking_app/color/app_color.dart';

class FormFields extends StatelessWidget {
  final String label;
  final String hint;
  final TextInputType keyboardType;
  TextEditingController? controller;
  FormFields({
    required this.label,
    required this.hint,
    required this.keyboardType,
    this.controller
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontFamily: 'Manrope',
            fontSize: 12,
            letterSpacing: 1.4,
            fontWeight: FontWeight.w600,
            color: AppColor.kOutline,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          style: TextStyle(
            fontFamily: 'Manrope',
            fontSize: 18,
            color: AppColor.kOnSurface,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(
              color: AppColor.kOnSurfaceVariant.withValues(alpha:  0.3),
              fontFamily: 'Manrope',
              fontSize: 18,
            ),
            enabledBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0x1AFFFFFF)),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: AppColor.kPrimaryContainer),
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 8,
            ),
            isDense: true,
          ),
        ),
      ],
    );
  }
}