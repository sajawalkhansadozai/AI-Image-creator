import 'package:flutter/material.dart';

class GradientTextWithStyle extends StatelessWidget {
  final String text;
  final TextStyle baseStyle; // Your AppTextStyles
  final double underlineHeight;

  const GradientTextWithStyle({
    super.key,
    required this.text,
    required this.baseStyle,
    this.underlineHeight = 2,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomLeft,
      children: [
        // Gradient Text
        Text(
          text,
          style: baseStyle.copyWith(
            foreground: Paint()
              ..shader = LinearGradient(
                colors: [Color(0xFF4A00C8), Color(0xFF7D2DFE)],
              ).createShader(
                const Rect.fromLTWH(0, 0, 200, 70),
              ),
          ),
        ),

        // Gradient underline
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            height: underlineHeight,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF4A00C8), Color(0xFF7D2DFE)],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
