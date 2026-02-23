import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class MessageController extends GetxController {
  RxList<File> images = <File>[].obs;
  RxList<bool> invalidImages = <bool>[].obs;
  RxString message = "".obs;
   TextEditingController textController = TextEditingController();
  FocusNode textFocusNode = FocusNode();

  final ImagePicker picker = ImagePicker();

  // LIMITS
  final int maxImages = 10;
  final int minImages = 2;

  // PROMPT VALIDATION
  var isInvalidPrompt = false.obs;

  // ----------------------------------------------------
  // EDIT MODE TOGGLE
  // ----------------------------------------------------
  var isEditing = false.obs;

   @override
  void onClose() {
    textController.dispose();
    textFocusNode.dispose();
    super.onClose();
  }

  void toggleEditing() {
    isEditing.value = !isEditing.value;
  }

  // ----------------------------------------------------
  // MESSAGE HANDLING
  // ----------------------------------------------------
  void setMessage(String value) {
    message.value = value;
    checkPromptValidity(value);
  }

  void checkPromptValidity(String text) {
    List<String> forbiddenWords = [
      'sufyan',
      'university',
      'violence',
      'drugs',
      'abuse',
      'gambling',
      'hate',
      'racist',
      'terror',
      'offensive',
      'explicit'
    ];

    isInvalidPrompt.value = forbiddenWords.any(
      (word) => text.toLowerCase().contains(word),
    );
  }

  // ----------------------------------------------------
  // SEND MESSAGE
  // ----------------------------------------------------
  void sendMessage() {
    if (isInvalidPrompt.value) {
      Get.snackbar("Error", "Inappropriate prompt detected!");
      return;
    }

    if (images.length < minImages) {
      Get.snackbar(
        "Error",
        "Please upload at least $minImages images",
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red.shade700,
        colorText: Colors.white,
        margin: const EdgeInsets.all(16),
        borderRadius: 12,
        icon: const Icon(Icons.error_outline, color: Colors.white),
        duration: const Duration(seconds: 3),
      );
      return;
    }

    print("TEXT: ${message.value}");
    print("IMAGES: ${images.length}");
  }

  // ----------------------------------------------------
  // ADD IMAGE
  // ----------------------------------------------------
  Future<void> addImage(File image) async {
    if (images.length >= maxImages) {
      Get.snackbar("Limit Reached", "You can upload only $maxImages images");
      return;
    }

    images.add(image);
    invalidImages.add(false);
  }

  // ----------------------------------------------------
  // PICKERS
  // ----------------------------------------------------
  Future<void> pickFromGallery() async {
    final XFile? img = await picker.pickImage(source: ImageSource.gallery);
    if (img != null) await addImage(File(img.path));
  }

  Future<void> pickFromCamera() async {
    final XFile? img = await picker.pickImage(source: ImageSource.camera);
    if (img != null) await addImage(File(img.path));
  }

  // ----------------------------------------------------
  // REMOVE IMAGE
  // ----------------------------------------------------
  void removeImage(int index) {
    images.removeAt(index);
    invalidImages.removeAt(index);
  }
}
