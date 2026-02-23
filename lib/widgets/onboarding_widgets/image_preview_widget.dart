import 'package:flutter/material.dart';
import 'package:imagine_me/widgets/onboarding_widgets/onboarding_action_card.dart';

class ImagePreviewCard extends StatelessWidget {
  final String imagePath;

  const ImagePreviewCard({
    super.key,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    // Get screen size
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    // Dynamic sizing
    final cardWidth = screenWidth * 0.85; // 85% of screen width
    final cardHeight = screenHeight * 0.75; // 75% of screen height
    final imageHeight = cardHeight * 0.45; // Image takes 45% of card height
    final dynamicIslandHeight = cardHeight * 0.06; // 6% for top bar
    final actionCardHeight = cardHeight * 0.15; // 15% for action card
    final verticalSpacing = cardHeight * 0.03; // 3% spacing

    return Center(
      child: Container(
        width: cardWidth,
        height: 500,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFE8C9FF), Colors.white],
            begin: Alignment.topCenter,
          ),
          borderRadius: BorderRadius.circular(60),
          border: Border.all(
            color: Colors.black,
            width: 8,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
              vertical: verticalSpacing, horizontal: verticalSpacing),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // Dynamic Island
              Container(
                height: dynamicIslandHeight,
                width: cardWidth * 0.35,
                decoration: BoxDecoration(
                  color: const Color(0xFF001218),
                  borderRadius: BorderRadius.circular(100),
                ),
              ),

              SizedBox(height: verticalSpacing),

              // Image
              Container(
                width: cardWidth * 0.84,
                height: imageHeight,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.white,
                ),
                clipBehavior: Clip.antiAlias,
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                ),
              ),

              SizedBox(height: verticalSpacing),

              // Action Card
              Container(
                height: 82,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Color(0xFFDCDCDC)
                  )
                ),
                child: SizedBox(
                  width: cardWidth * 0.97,
                  height: actionCardHeight,
                  // child: OnboardingActionCard(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
