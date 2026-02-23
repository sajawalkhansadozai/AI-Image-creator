import 'dart:convert';
import 'dart:io';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:imagine_me/api_services/api_endpoints.dart';
import 'package:imagine_me/api_services/style_api_service.dart';
import 'package:imagine_me/models/api_models/generate_response.dart';
import 'package:imagine_me/models/api_models/job_result.dart';
import 'package:imagine_me/models/api_models/upload_response_model.dart';

class GenerateController extends GetxController {
  RxBool isLoading = false.obs;

  Rx<UploadResponse?> uploadResponse = Rx<UploadResponse?>(null);
  Rx<GenerateResponse?> generateResponse = Rx<GenerateResponse?>(null);
  Rx<JobResult?> jobResult = Rx<JobResult?>(null);
  
 Future<List<String>> fetchStyles() async {
    final styles = await StyleApiService.fetchStyles();
    return styles.map((e) => e.name).toList();
  }
  /// 1 Upload Images
  Future<void> uploadImages(List<File> images) async {
    try {
      isLoading.value = true;

      final request = http.MultipartRequest(
        'POST',
        Uri.parse(Apiendpoints.uploadImages),
      );

      for (final image in images) {
        request.files.add(
          await http.MultipartFile.fromPath(
            'files',
            image.path,
          ),
        );
      }

      final response = await request.send();
      final body = await response.stream.bytesToString();

      if (response.statusCode == 200) {
        uploadResponse.value =
            UploadResponse.fromJson(jsonDecode(body));
      } else {
        throw body;
      }
    } catch (e) {
      Get.snackbar("Upload Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  /// 2 Generate Request
  Future<void> generateImage({
    required String styleId,
    required String userPrompt,
  }) async {
    try {
      isLoading.value = true;

      final response = await http.post(
        Uri.parse(Apiendpoints.generateRequest),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "session_id": uploadResponse.value!.sessionId,
          "style_id": styleId,
          "user_prompt": userPrompt,
        }),
      );

      if (response.statusCode == 200) {
        generateResponse.value =
            GenerateResponse.fromJson(jsonDecode(response.body));
      } else {
        throw response.body;
      }
    } catch (e) {
      Get.snackbar("Generate Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  /// 3 Get Result
  Future<void> getResult() async {
    try {
      isLoading.value = true;

      final response = await http.get(
        Uri.parse(
          "${Apiendpoints.generateResult}/${generateResponse.value!.jobId}",
        ),
      );

      if (response.statusCode == 200) {
        jobResult.value =
            JobResult.fromJson(jsonDecode(response.body));
      } else {
        throw response.body;
      }
    } catch (e) {
      Get.snackbar("Result Error", e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
