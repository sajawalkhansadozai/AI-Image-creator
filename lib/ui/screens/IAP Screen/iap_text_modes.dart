import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/controller/iap_controller.dart';

import '../../Widgets/IAP widgets/text_widget.dart';

class IapTextModes extends StatefulWidget {
  const IapTextModes({super.key});

  @override
  State<IapTextModes> createState() => _IapTextModesState();
}

class _IapTextModesState extends State<IapTextModes> {
  final controller = Get.put(IapController());
  @override
  Widget build(BuildContext context) {
    return
    // texts
    Obx(() {
      if (controller.isSelected.value == 0 && controller.isSwitchMode.value) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            textWidget(
              context: context,
              icon: AppImages.noPaymentIcon,
              text: AppText.noPaymentNowText,
            ),
            textWidget(
              context: context,
              icon: AppImages.iapCancelIcon,
              text: AppText.cancelAnytimeText,
            ),
          ],
        );
      } else if (controller.isSelected.value == 1) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            textWidget(
              context: context,
              icon: AppImages.bestIcon,
              text: AppText.bestValueText,
            ),
            textWidget(
              context: context,
              icon: AppImages.iapCancelIcon,
              text: AppText.cancelAnytimeText,
            ),
          ],
        );
      } else {
        return Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: textWidget(
                context: context,
                icon: AppImages.iapCancelIcon,
                text: AppText.cancelAnytimeText,
              ),
            ),
          ],
        );
      }
    });
  }
}
