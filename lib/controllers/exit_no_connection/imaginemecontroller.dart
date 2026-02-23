import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:share_plus/share_plus.dart';

class ImagineeMeController extends GetxController {
  final RxBool isLoading = false.obs;
  final RxString imagePath = AppImages.screenimage.obs;
  final RxString promptText = 
    'Create a cinematic portrait of me as a detective, capturing features from all three angles. Create a cinematic portrait of me as a detective, capturing features from all three angle.'.obs;

  /// -----------------------
  /// Safe Snackbar with post-frame execution
  /// -----------------------
  void showSnackbar(String message, {Color backgroundColor = Colors.green}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (Get.overlayContext == null) {
        debugPrint("Cannot show snackbar: overlay not ready");
        return;
      }

      Get.rawSnackbar(
        message: message,
        backgroundColor: backgroundColor,
        duration: const Duration(seconds: 2),
      );
    });
  }

  /// -----------------------
  /// Copy text
  /// -----------------------
  void copyText(String text) {
    Clipboard.setData(ClipboardData(text: text));
    showSnackbar(AppText.copied, backgroundColor: const Color(0xFF4CAF50));
  }

  /// -----------------------
  /// Edit text using dialog
  /// -----------------------
  void editText(BuildContext context, RxString textValue) {
    final TextEditingController textController =
        TextEditingController(text: textValue.value);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (Get.overlayContext == null) {
        debugPrint("Cannot show dialog: overlay not ready");
        return;
      }

      Get.dialog(
        AlertDialog(
          title: Text(AppText.edittext),
          content: TextField(
            controller: textController,
            maxLines: 5,
            decoration: const InputDecoration(
              border: OutlineInputBorder(),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: Text(AppText.cancelButton),
            ),
            TextButton(
              onPressed: () {
                textValue.value = textController.text;
                Get.back();
                showSnackbar(AppText.textupdated, backgroundColor: Colors.green);
              },
              child: Text(AppText.save),
            ),
          ],
        ),
      );
    });
  }

  /// -----------------------
  /// Download image
  /// -----------------------
  Future<void> downloadImage() async {
    try {
      isLoading.value = true;

      if (Platform.isAndroid) {
        var status = await Permission.storage.request();
        if (!status.isGranted) {
          showSnackbar("Storage permission denied", backgroundColor: Colors.red);
          return;
        }
      }

      Directory directory = Platform.isAndroid
          ? (await getExternalStorageDirectory())!
          : await getApplicationDocumentsDirectory();

      final filePath = "${directory.path}/downloaded_image_${DateTime.now().millisecondsSinceEpoch}.png";

      final byteData = await rootBundle.load(imagePath.value);
      final file = File(filePath);
      await file.writeAsBytes(byteData.buffer.asUint8List());

      showSnackbar("Image saved to $filePath", backgroundColor: Colors.green);

    } catch (e) {
      showSnackbar("Failed to save image: $e", backgroundColor: Colors.red);
    } finally {
      isLoading.value = false;
    }
  }

  /// -----------------------
  /// Share image
  /// -----------------------
  Future<void> shareImage() async {
    try {
      isLoading.value = true;

      final byteData = await rootBundle.load(imagePath.value);
      final tempDir = await getTemporaryDirectory();
      final file = File('${tempDir.path}/shared_image.png');
      await file.writeAsBytes(byteData.buffer.asUint8List());

      await Share.shareXFiles([XFile(file.path)], text: AppText.checkthisimage);

    } catch (e) {
      showSnackbar("Failed to share image: $e", backgroundColor: Colors.red);
    } finally {
      isLoading.value = false;
    }
  }

  /// -----------------------
  /// Add image to gallery
  /// -----------------------
  Future<void> addToGallery() async {
    try {
      isLoading.value = true;

      if (Platform.isAndroid) {
        var status = await Permission.storage.request();
        if (!status.isGranted) {
          showSnackbar("Storage permission denied", backgroundColor: Colors.red);
          return;
        }
      }

      Directory directory = Platform.isAndroid
          ? (await getExternalStorageDirectory())!
          : await getApplicationDocumentsDirectory();

      final filePath = "${directory.path}/gallery_image_${DateTime.now().millisecondsSinceEpoch}.png";

      final byteData = await rootBundle.load(imagePath.value);
      final file = File(filePath);
      await file.writeAsBytes(byteData.buffer.asUint8List());

      showSnackbar("Added to gallery: $filePath", backgroundColor: Colors.green);

    } catch (e) {
      showSnackbar("Failed to add to gallery: $e", backgroundColor: Colors.red);
    } finally {
      isLoading.value = false;
    }
  }

  /// -----------------------
  /// Recreate portrait
  /// -----------------------
  void recreatePortrait() {
    isLoading.value = true;
    Future.delayed(const Duration(seconds: 2), () {
      isLoading.value = false;
      showSnackbar("Starting new portrait generation...", backgroundColor: Colors.blue);
    });
  }
}
