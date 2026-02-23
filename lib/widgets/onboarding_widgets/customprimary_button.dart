import 'package:flutter/material.dart';
import 'package:imagine_me/utils/app_text_style.dart';

class CustomPrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final String? imagePath;

  const CustomPrimaryButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 56,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(
            colors: [
              Color(0xFF4A00C8), // top color
              Color(0xFF7D2DFE), // bottom color
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              text,
              style: AppTextStyles.bold.copyWith(
                fontSize: 20,
                color: Colors.white,
              ),
            ),
            // Only show image if imagePath is not null
            if (imagePath != null) ...[
              const SizedBox(width: 8),
              Image.asset(
                imagePath!,
                height: 24,
                width: 24,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
