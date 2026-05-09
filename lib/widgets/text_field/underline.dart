import 'package:flutter/material.dart';
import 'package:notes_taking_app/color/app_color.dart';

class UnderlineInput extends StatelessWidget {
  final String hintText;
  final TextStyle style;
  TextEditingController? controller;
  UnderlineInput({
    required this.hintText,
    required this.style,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      style: style,
      maxLines: null,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: style.copyWith(
          color: AppColor.kOnSurfaceVariant.withOpacity(0.4),
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColor.kSurfaceVariant),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: AppColor.kPrimaryContainer),
        ),
        contentPadding: const EdgeInsets.only(bottom: 8),
        isDense: true,
      ),
    );
  }
}
