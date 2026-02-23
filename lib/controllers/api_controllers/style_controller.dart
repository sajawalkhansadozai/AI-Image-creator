import 'package:get/get.dart';
import 'package:imagine_me/api_services/style_api_service.dart';
import 'package:imagine_me/models/api_models/style_model.dart';

class StyleController extends GetxController {
  var isLoading = false.obs;
  var styles = <StyleModel>[].obs;

  @override
  void onInit() {
    fetchStyles();
    super.onInit();
  }

  void fetchStyles() async {
    try {
      isLoading(true);
      styles.value = await StyleApiService.fetchStyles();
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading(false);
    }
  }
}
