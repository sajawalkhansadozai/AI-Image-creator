import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagine_me/controllers/exit_no_connection/imaginemecontroller.dart';
import 'package:imagine_me/ui/screens/exit_no_connection/no_connection_screen.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';
import 'package:imagine_me/widgets/exit_no_connection/actionbuttonswidget.dart';
import 'package:imagine_me/widgets/exit_no_connection/customtopappbar.dart';
import 'package:imagine_me/widgets/upload_image/message_Inputcard_result_screen.dart';

class UploadImageWithOutStyles extends GetView<ImagineeMeController> {
const UploadImageWithOutStyles({super.key});

@override
Widget build(BuildContext context) {
double bottomInset = MediaQuery.of(context).viewInsets.bottom;


return Scaffold(
  backgroundColor: Colors.white,
  resizeToAvoidBottomInset: false,
  appBar: CustomTopAppBar(
    onBackTap: () => Get.back(),
    rightText: AppText.two,
  ),
  body: Stack(
    children: [
      // ----------------------------------------------------
      // MAIN CONTENT (Top Image + Buttons)
      // ----------------------------------------------------
      Positioned.fill(
        child: Column(
          children: [
            const SizedBox(height: 20),
        
            // ---------------- Top Image ----------------
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF7C3AED).withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Obx(() {
                  // Only Obx where Rx variable is used
                  return GestureDetector(
                    onTap: () {
                    
                    },
                    child: Image.asset(
                      controller.imagePath.value,
                      fit: BoxFit.cover,
                    ),
                  );
                }),
              ),
            ),
        
            const SizedBox(height: 20),
        
            // ---------------- Buttons Card ----------------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Container(
                height: 135,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(23),
                  border: Border.all(
                    color: const Color(0xFFDCDCDC),
                    width: 1,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 20.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            GestureDetector(
                              onTap: () => Get.to(NoConnectionScreen()),
                              child: Text(
                                AppText.saveandshare,
                                style: AppTextStyles.medium.copyWith(
                                  fontSize: 18,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        child: Container(
                          height: 76,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF8F8F8),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: const Color(0xFFDCDCDC),
                              width: 1,
                            ),
                          ),
                          child: const Padding(
                            padding: EdgeInsets.only(top: 10),
                            child: ActionButtonsWidget(),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        
            const SizedBox(height: 40),
          ],
        ),
      ),

      // ----------------------------------------------------
      // BOTTOM MESSAGE INPUT CARD (Perfect Keyboard Behavior)
      // ----------------------------------------------------
      Positioned(
        left: 0,
        right: 0,
        bottom: -40, // stays exactly above keyboard
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: MessageInputCardResultScreen(),
          ),
        )
      ),
    ],
  ),
);


}
}
