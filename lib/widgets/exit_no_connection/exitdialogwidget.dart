import 'package:flutter/material.dart';
import 'package:imagine_me/controllers/exit_no_connection/imaginemecontroller.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';

class ExitDialogWidget extends StatelessWidget {
  final ImagineeMeController controller;
  
  const ExitDialogWidget({
    super.key,
    required this.controller, 
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        child: Center(
          child: GestureDetector(
            onTap: () {}, // Prevents closing when tapping dialog
            child: Container(
              height: 197,
              margin: const EdgeInsets.symmetric(horizontal: 24),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start, 
                children: [
                   Text(
                    AppText.exitTitle,
                    textAlign: TextAlign.start, // <--- start
                    style:AppTextStyles.medium.copyWith(
                       fontSize: 18,
                       color: Color(0xFF2C2C2C),
                        decoration: TextDecoration.none,
                    ),
                   
                  ),

                  const SizedBox(height: 12),

                   Text(
                    AppText.exitDescription,
                    textAlign: TextAlign.start, // <--- Left aligned
                    style:AppTextStyles.medium.copyWith(
                       fontSize: 13,
                       color: Color(0xFF888888),
                        decoration: TextDecoration.none,
                    ),
                    
                  ),

                  const SizedBox(height: 24),

                  Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                          child: Container(
                            height: 56,
                            padding: const EdgeInsets.symmetric(vertical: 12,horizontal: 20),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: const Color(0xFFBDBDBD),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                AppText.cancelButton,
                                style:AppTextStyles.medium.copyWith(
                                  color: Color(0xFF2C2C2C),
                                    fontSize: 16,
                                     decoration: TextDecoration.none,
                                ),
                                
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                     Expanded(
  child: GestureDetector(
    onTap: () {
      // controller.exitApp();
    },
    child: Container(
      height: 56,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0xFFFF5D60),
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Text(
  AppText.exitButton,
  style: TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600, // ← Semi Bold
    color: Colors.white,
    decoration: TextDecoration.none,
  ),
),

    ),
  ),
),

                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
