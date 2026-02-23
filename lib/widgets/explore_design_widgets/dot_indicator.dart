import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagine_me/controllers/explore/explore_controller.dart';

class TwoDotIndicator extends StatelessWidget {
  final ExploreController controller;

  const TwoDotIndicator({super.key, required this.controller, });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Dot 1
          _buildDot(
            isActive: controller.currentIndex.value == 0,
          ),

          const SizedBox(width: 6),

          // Dot 2
          _buildDot(
            isActive: controller.currentIndex.value == 1,
          ),
        ],
      );
    });
  }

 Widget _buildDot({required bool isActive}) {
  return AnimatedContainer(
    duration: const Duration(milliseconds: 250),
     height: 10,
     width: 10,
    // width: isActive ? 10 : 6,
    // height: isActive ? 10 : 6,
    decoration: BoxDecoration(
      color: isActive ? Colors.purple : Colors.white,
      shape: BoxShape.circle,
    ),
  );
}

}
