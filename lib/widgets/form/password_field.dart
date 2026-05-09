import 'package:flutter/material.dart';
import 'package:notes_taking_app/color/app_color.dart';

class PasswordField extends StatelessWidget {
  final bool obscure;
  final VoidCallback onToggle;
  final ValueChanged<String> onChanged;
  TextEditingController? controller;
  PasswordField({
    required this.obscure,
    required this.onToggle,
    required this.onChanged,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'PASSWORD',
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
          obscureText: obscure,
          onChanged: onChanged,
          controller: controller,
          style: TextStyle(
            fontFamily: 'Manrope',
            fontSize: 18,
            color: AppColor.kOnSurface,
          ),
          decoration: InputDecoration(
            hintText: '••••••••',
            hintStyle: TextStyle(
              color: AppColor.kOnSurfaceVariant.withValues(alpha: 0.3),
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
            suffixIcon: IconButton(
              icon: Icon(
                obscure
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                color: AppColor.kOutline,
                size: 20,
              ),
              onPressed: onToggle,
            ),
          ),
        ),
      ],
    );
  }
}
