import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:get/get.dart';
import 'package:imagine_me/controllers/exit_no_connection/imaginemecontroller.dart';
import 'package:imagine_me/controllers/explore/explore_controller.dart';
import 'package:imagine_me/controllers/splash/splash_contorller.dart';
import 'package:imagine_me/ui/screens/HomeScreen/home_screen.dart';
import 'package:imagine_me/ui/screens/splash_screen.dart';
import 'package:imagine_me/utils/app_routes.dart';
import 'package:imagine_me/utils/services_locator.dart';

// 1. Remove Get.put from here!
void main() {
  setupLocator();
  WidgetsFlutterBinding.ensureInitialized();
  Get.put(ImagineeMeController());
  //<--- REMOVE THIS LINE
  runApp(
    // MyApp(),
    // If you want DevicePreview, uncomment below:
    DevicePreview(enabled: !kReleaseMode, builder: (context) => MyApp()),
  );
}

class AppBindings extends Bindings {
  @override
  void dependencies() {
    // 2. The controller is now initialized via the binding
    Get.lazyPut<SplashController>(() => SplashController());
    Get.lazyPut<ImagineeMeController>(() => ImagineeMeController());
    Get.lazyPut<ExploreController>(() => ExploreController());
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // 3. Attach the binding to the application
      initialBinding: AppBindings(),
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRoutes.generateRoute,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
    );
  }
}
