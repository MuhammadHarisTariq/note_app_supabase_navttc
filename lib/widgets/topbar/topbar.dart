import 'package:flutter/material.dart';
import 'package:notes_taking_app/color/app_color.dart';

class TopBar extends StatelessWidget {
  final VoidCallback? onPress;
  const TopBar({super.key, required this.onPress});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: SizedBox(
        height: 64,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: const Icon(Icons.arrow_back, color: Color(0xFFF5A623)),
              ),
              const Text(
                'Library',
                style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFF5A623),
                  letterSpacing: 2,
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, "description");
                },
                style: TextButton.styleFrom(
                  backgroundColor: AppColor.kPrimaryContainer,
                  foregroundColor: const Color(0xFF644000),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  shape: StadiumBorder(),
                  minimumSize: Size.zero,
                ),
                child: InkWell(
                  onTap: onPress,
                  child: Text(
                    'SAVE',
                    style: TextStyle(
                      fontFamily: 'Manrope',
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
