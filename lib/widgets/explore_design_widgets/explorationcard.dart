import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagine_me/controllers/explore/explore_controller.dart';
import 'package:imagine_me/widgets/explore_design_widgets/glassexplorebutton.dart';

class ExplorationCard extends StatelessWidget {
  final ExplorationItem item;
  final VoidCallback onTap;

  ExplorationCard({
    super.key,
    required this.item,
    required this.onTap,
  });

  final controller = Get.find<ExploreController>();

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    // Responsive card size
    double cardWidth = screenWidth * 0.42;   
    double cardHeight = cardWidth * 1.2;      

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: cardHeight,
        width: cardWidth,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
        ),
        child: Stack(
          children: [
            // Background Image
            Container(
              height: cardHeight,
              width: cardWidth,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: DecorationImage(
                  image: AssetImage(item.imageUrl),
                  fit: BoxFit.cover, // important for responsive UI
                ),
              ),
            ),

            // Title Button
         Positioned(
  bottom: cardHeight * 0.08,
  left: cardWidth * 0.05,    // 5% of card width
  right: cardWidth * 0.06,   // 5% of card width
  child: Padding(
    padding: const EdgeInsets.only(right: 0.0),
    child: GlassExploreButton(
      title: item.title,
      onTap: () => controller.selectItem(item),
    ),
  ),
),


          ],
        ),
      ),
    );
  }
}