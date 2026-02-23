import 'package:flutter/material.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';
import 'package:imagine_me/widgets/onboarding_widgets/customprimary_button.dart';

class FeedbackPromptWidget extends StatefulWidget {
  const FeedbackPromptWidget({super.key});

  @override
  State<FeedbackPromptWidget> createState() => _FeedbackPromptWidgetState();
}

class _FeedbackPromptWidgetState extends State<FeedbackPromptWidget> {
  int _currentRating = 5; // Default rating

  Widget _buildStar(int index) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _currentRating = index + 1;
        });
      },
      child: Icon(       
        index < _currentRating ? Icons.star : Icons.star_border,
        color: const Color(0xFFFFCC00),
        size: 30,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final dialogHeight = MediaQuery.of(context).size.height * 0.35; 

    return Dialog(
      
      insetPadding: const EdgeInsets.symmetric(horizontal: 16), 
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(32)
        ),
        width: screenWidth, 
        height: dialogHeight,
        padding: const EdgeInsets.only(left: 20,right: 20,top: 20,bottom: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              AppText.howfeel,
              textAlign: TextAlign.center,
              style: AppTextStyles.medium.copyWith(
                  fontSize: 16, color: const Color(0xFF2C2C2C)),
            ),
            const SizedBox(height: 8),
            Text(
              AppText.yourfeedback,
              textAlign: TextAlign.center,
              style: AppTextStyles.regular.copyWith(
                  fontSize: 14, color: const Color(0xFF888888)),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (index) => _buildStar(index)),
            ),
            const Spacer(), // push buttons to bottom
            CustomPrimaryButton(
              text: AppText.leave,
              onPressed: () {
                print('Feedback Left: $_currentRating');
                Navigator.of(context).pop(); // close dialog
              },
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: SizedBox(
      width: double.infinity,
      height: 56,
      child: ElevatedButton(
          onPressed: () {
      print('Maybe later');
      Navigator.of(context).pop(); 
          },
          style: ElevatedButton.styleFrom(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFFBDBDBD)),
      ),
       // optional elevation
          ),
          child:  Text(
      AppText.maybe,
      style: AppTextStyles.medium.copyWith(
        fontSize: 20,
      ),
          ),
      ),
    ),
    
            ),
          ],
        ),
      ),
    );
  }
}
