import 'package:flutter/material.dart';
import 'package:imagine_me/utils/app_text.dart';

class WarningPill extends StatelessWidget {
  const WarningPill({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFFFE1E1), // light red background
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.error_outline,
            color: Color(0xFFFF383C), // red icon
            size: 20,
          ),
          const SizedBox(width: 6),
           Text(
          AppText.inappropriateprompt,
            style: TextStyle(
              color: Color(0xFFE53935),
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          )
        ],
      ),
    );
  }
}
