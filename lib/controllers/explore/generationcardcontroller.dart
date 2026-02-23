// lib/controllers/generation_card_controller.dart
import 'package:get/get.dart';

class GenerationCardController extends GetxController {
  final Rx<GenerationModel?> generation = Rx<GenerationModel?>(null);
  final RxBool isLoading = false.obs;
  final RxBool isExpanded = false.obs;
  RxInt selectedIndex = (-1).obs;
  var currentIndex = 0.obs;
  
    

  // Add this reactive variable for button effect
  RxBool buttonTapped = false.obs;
   
// Add this function inside MessageController


  void setIndex(int index) {
    currentIndex.value = index;
  }
  void setGeneration(GenerationModel model) {
    generation.value = model;
  }

  void toggleExpanded() {
    isExpanded.toggle();
  }

  void dismissCard() {
    Get.back();
  }

  void onTryOut() {
    if (generation.value != null) {
      // Navigate to editing screen or perform action
      Get.snackbar(
        'Starting Edit',
        'Editing ${generation.value!.label}',
        snackPosition: SnackPosition.BOTTOM,
        duration: const Duration(seconds: 2),
      );
    }
  }

  @override
  void onInit() {
    super.onInit();
    // Initialize with sample data
    setGeneration(
      GenerationModel(
        id: '1',
        imageUrl:
            'https://hebbkx1anhila5yf.public.blob.vercel-storage.com/make.PNG-6UZX6rBQXsXpYtZt1S2bMPcUXX69PT.png',
        label: 'After',
        prompt:
            'Imagine me as a cinematic AI portrait, mugshot-style framing, sharp facial focus, no glare, and a polished, dramatic look.',
        createdAt: DateTime.now(),
      ),
    );
  }
}
// lib/models/generation_model.dart
class GenerationModel {
  final String id;
  final String imageUrl;
  final String label;
  final String prompt;
  final DateTime createdAt;

  GenerationModel({
    required this.id,
    required this.imageUrl,
    required this.label,
    required this.prompt,
    required this.createdAt,
  });

  factory GenerationModel.fromJson(Map<String, dynamic> json) {
    return GenerationModel(
      id: json['id'] as String,
      imageUrl: json['imageUrl'] as String,
      label: json['label'] as String,
      prompt: json['prompt'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'imageUrl': imageUrl,
        'label': label,
        'prompt': prompt,
        'createdAt': createdAt.toIso8601String(),
      };
}