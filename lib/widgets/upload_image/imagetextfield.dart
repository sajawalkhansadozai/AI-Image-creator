import 'dart:io';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:imagine_me/controllers/chatinput_contoller/chat_controller.dart';
import 'package:imagine_me/controllers/explore/generationcardcontroller.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/widgets/upload_image/mediasourcesheet.dart';

class MessageInputCard extends StatefulWidget {
  const MessageInputCard({super.key});

  @override
  State<MessageInputCard> createState() => _MessageInputCardState();
}

class _MessageInputCardState extends State<MessageInputCard> {
  final MessageController controller = Get.put(MessageController());
  final GenerationCardController generationController =
      Get.find<GenerationCardController>();
  final ImagePicker picker = ImagePicker();

  final RxList<String> styles = <String>[].obs;
  final selectedStyle = ''.obs;

  String? sessionId;
  String? jobId;
  final resultUrl = ''.obs;
  final isLoading = false.obs;

  final String baseUrl =
      "https://imagine-ai-dot-chatbotai-477115.el.r.appspot.com";

  @override
  void initState() {
    super.initState();
    fetchStyles();
  }

  // ----------------- Fetch Styles -----------------
  Future<void> fetchStyles() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/styles'));
      if (response.statusCode == 200) {
        final List data = jsonDecode(response.body);
        final List<String> styleList =
            data.map<String>((e) => e.toString()).toList();
        styles.assignAll(styleList);
        selectedStyle.value = styleList.isNotEmpty ? styleList[0] : '';
        print("Available styles: ${styles.join(', ')}");
      } else {
        Get.snackbar("Error", "Failed to fetch styles: ${response.body}");
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch styles: $e");
    }
  }

  // ----------------- Pick Images -----------------
  Future<void> pickImagesFromGallery() async {
    final picked = await picker.pickMultiImage();
    if (picked != null) {
      controller.images.addAll(picked.map((e) => File(e.path)));
    }
  }

  Future<void> pickImagesFromCamera() async {
    final picked = await picker.pickImage(source: ImageSource.camera);
    if (picked != null) {
      controller.images.add(File(picked.path));
    }
  }

  // ----------------- Upload Images -----------------
  Future<void> uploadImages() async {
    if (controller.images.isEmpty) return;

    try {
      final request = http.MultipartRequest(
        'POST',
        Uri.parse('$baseUrl/upload/images'),
      );

      for (var img in controller.images) {
        request.files.add(await http.MultipartFile.fromPath('files', img.path));
      }

      final streamed = await request.send();
      final response = await http.Response.fromStream(streamed);

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        sessionId = data['session_id']?.toString();
        if (sessionId == null || sessionId!.isEmpty) {
          throw Exception("Invalid session_id returned");
        }
        controller.images.clear();
      } else {
        throw Exception('Image upload failed: ${response.body}');
      }
    } catch (e) {
      Get.snackbar("Upload Error", "Failed to upload image: $e");
      throw Exception('Image upload exception: $e');
    }
  }

  // ----------------- Generate Image -----------------
  Future<void> generateImage() async {
    if (selectedStyle.value.isEmpty &&
        controller.textController.text.isEmpty &&
        controller.images.isEmpty) {
      Get.snackbar(
          "Error", "Enter prompt, select style, or upload an image first");
      return;
    }

    isLoading.value = true;
    resultUrl.value = '';

    try {
      // Upload images first if any
      if (controller.images.isNotEmpty) {
        await uploadImages();
      }

      // For prompt-only generation, sessionId might be null
      final body = {
        'session_id': sessionId ?? '',
        'style_id': selectedStyle.value,
        'user_prompt': controller.textController.text,
      };

      print("Request Body: $body");

      final response = await http.post(
        Uri.parse('$baseUrl/generate/request'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(body),
      );

      print("Generate API Response: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        print("Failed Generate API Response JSON: ${jsonEncode(data)}");
        jobId = data['job_id']?.toString();

        if (jobId == null || jobId!.isEmpty) {
          Get.snackbar("Error", "Job ID missing from API response");
          return;
        }

        print("Job ID: $jobId");

        // Poll result until ready
        await _pollResult(jobId!);
      } else {
        final data = jsonDecode(response.body);
        if (data['detail'] != null) {
          final errors = (data['detail'] as List)
              .map((e) => e['msg'].toString())
              .join(', ');
          Get.snackbar("Error", errors);
        } else {
          Get.snackbar("Error", response.body);
        }
      }
    } catch (e) {
      Get.snackbar("Error", "Exception: $e");
    } finally {
      isLoading.value = false;
    }
  }

  // ----------------- Poll Result -----------------
  Future<void> _pollResult(String jobId,
      {int maxAttempts = 60, int delaySeconds = 2}) async {
    int attempt = 0;

    while (attempt < maxAttempts) {
      attempt++;
      try {
        final response =
            await http.get(Uri.parse('$baseUrl/generate/result/$jobId'));

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          final status = data['status']?.toString() ?? '';
          final url = data['result_url']?.toString();

          print("Polling attempt #$attempt - status: $status, url: $url");

          if (status == 'completed' && url != null && url.isNotEmpty) {
            resultUrl.value = url;
            return;
          } else if (status == 'failed') {
            Get.snackbar("Error", "Image generation failed");
            return;
          }
        } else {
          print(
              "Polling attempt #$attempt failed: ${response.statusCode} ${response.body}");
        }
      } catch (e) {
        print("Polling attempt #$attempt exception: $e");
      }

      await Future.delayed(Duration(seconds: delaySeconds));
    }

    Get.snackbar("Error", "Image generation timed out. Try again.");
  }

  Future<void> handleCreate() async {
    await generateImage();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Stack(
        children: [
          Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image previews
                  if (controller.images.isNotEmpty)
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children:
                            List.generate(controller.images.length, (index) {
                          return Stack(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.file(
                                  controller.images[index],
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              Positioned(
                                top: 4,
                                right: 4,
                                child: GestureDetector(
                                  onTap: () => controller.removeImage(index),
                                  child: Image.asset(AppImages.crossimage),
                                ),
                              ),
                            ],
                          );
                        }),
                      ),
                    ),
                  const SizedBox(height: 12),

                  // Text field
                  TextField(
                    controller: controller.textController,
                    maxLines: null,
                    decoration: InputDecoration(
                      hintText: AppText.nextlook,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Style dropdown
                  Obx(() {
                    if (styles.isEmpty) return const SizedBox();
                    return DropdownButton<String>(
                      value: selectedStyle.value.isNotEmpty
                          ? selectedStyle.value
                          : null,
                      hint: const Text("Select Style"),
                      items: styles
                          .map((style) =>
                              DropdownMenuItem(value: style, child: Text(style)))
                          .toList(),
                      onChanged: (value) {
                        if (value != null) selectedStyle.value = value;
                      },
                    );
                  }),
                  const SizedBox(height: 12),

                  // Action row
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => _showMediaSourceSheet(context),
                        child: const CircleAvatar(
                          radius: 16,
                          backgroundColor: Color(0xFFDCDCDC),
                          child: Image(image: AssetImage(AppImages.add)),
                        ),
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: handleCreate,
                        child: Obx(() {
                          return Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            decoration: BoxDecoration(
                                color: const Color(0xFF7D2DFE),
                                borderRadius: BorderRadius.circular(20)),
                            child: isLoading.value
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Text(
                                    AppText.createText,
                                    style: TextStyle(color: Colors.white),
                                  ),
                          );
                        }),
                      )
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Result image
                  Obx(() {
                    if (resultUrl.value.isNotEmpty) {
                      return Image.network(resultUrl.value,
                          height: 250, fit: BoxFit.cover);
                    }
                    return const SizedBox();
                  }),
                ],
              ),
            ),
          ),

          // Loading overlay
          if (isLoading.value)
            Positioned.fill(
              child: Container(
                color: Colors.black.withOpacity(0.3),
                child: const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                ),
              ),
            ),
        ],
      );
    });
  }

  void _showMediaSourceSheet(BuildContext context) {
    Get.bottomSheet(
      MediaSourceSheet(
        onCameraTap: () async {
          await pickImagesFromCamera();
          Get.back();
        },
        onGalleryTap: () async {
          await pickImagesFromGallery();
          Get.back();
        },
      ),
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
    );
  }
}
