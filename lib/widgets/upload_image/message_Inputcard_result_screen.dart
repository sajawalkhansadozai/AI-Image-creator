import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagine_me/controllers/chatinput_contoller/chat_controller.dart';
import 'package:imagine_me/controllers/explore/generationcardcontroller.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';

class MessageInputCardResultScreen extends StatelessWidget {
MessageInputCardResultScreen({super.key});

final MessageController controller = Get.put(MessageController());
final GenerationCardController generationController =
Get.find<GenerationCardController>();

@override
Widget build(BuildContext context) {
return Obx(() {
final isTapped = generationController.buttonTapped.value;


  return Padding(
    padding: EdgeInsets.only(
      left: 16,
      right: 16,
      bottom: MediaQuery.of(context).viewInsets.bottom + 10,
    ),
    child: Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFDCDCDC),
          width: 2,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 14),

            // ---------------- Text Field ----------------
            TextField(
              controller: controller.textController,
              enabled: controller.isEditing.value,
              maxLines: null,
              decoration: InputDecoration(
                border: InputBorder.none,
              ),
              onChanged: controller.setMessage,
            ),

            const SizedBox(height: 12),

            // ---------------- Button Row ----------------
            Row(
              children: [
                // Edit toggle button
                GestureDetector(
                  onTap: () {
                    controller.toggleEditing(); // 
                  },
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: controller.isEditing.value
                          ? const Color(0xFFB699FF)
                          : const Color(0xFFDCDCDC),
                      shape: BoxShape.circle,
                    ),
                    child: Image.asset(AppImages.pen),
                  ),
                ),

                const SizedBox(width: 12),

                // Copy button
                Container(
                  width: 32,
                  height: 32,
                  decoration: const BoxDecoration(
                    color: Color(0xFFDCDCDC),
                    shape: BoxShape.circle,
                  ),
                  child: Image.asset(AppImages.copyimage),
                ),

                const Spacer(),

                // Recreate button with glow
                GestureDetector(
                  onTap: () async {
                    generationController.buttonTapped.value = true;
                    // Reset glow after short delay
                    Future.delayed(const Duration(milliseconds: 300), () {
                      generationController.buttonTapped.value = false;
                    });
                  },
                  child: Stack(
                    children: [
                      // Base purple button
                      Container(
                        // width: 113,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                        decoration: BoxDecoration(
                          color: const Color(0xFF7D2DFE),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children:  [
                            Image(image: AssetImage(AppImages.whitesprakle)),
                            SizedBox(width: 6),
                            Text(
                              AppText.recreate,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Glow overlay
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
});


}
}
