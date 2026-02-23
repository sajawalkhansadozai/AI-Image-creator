import 'package:flutter/material.dart';
import 'package:imagine_me/ui/screens/IAP%20Screen/iap_screen.dart';

import 'package:imagine_me/ui/screens/Gallery%20Screen/empty_gallery_screen.dart';
import 'package:imagine_me/ui/screens/Gallery%20Screen/gallery_screen.dart';
import 'package:imagine_me/ui/screens/HomeScreen/home_screen.dart';
import 'package:imagine_me/ui/screens/Rate_Screen/rate_us_screen.dart';
import 'package:imagine_me/ui/screens/exit_no_connection/exit_screen.dart';
import 'package:imagine_me/ui/screens/exit_no_connection/no_connection_screen.dart';
import 'package:imagine_me/ui/screens/onboarding%20screens/onboarding_screen1.dart';
import 'package:imagine_me/ui/screens/onboarding%20screens/onboarding_screen2.dart';
import 'package:imagine_me/ui/screens/onboarding%20screens/onboarding_screen3.dart';
import 'package:imagine_me/ui/screens/onboarding%20screens/onboarding_welcome.dart';
import 'package:imagine_me/ui/screens/splash_screen.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String onboardingwelcomescreen = '/OnboardingWelcomeScreen';
  static const String onboardingscreen1 = '/onboardingscreen1';
  static const String onboardinscreen2 = '/OnboardingScreen2';
  static const String onboardingscreen3 = '/OnboardingScreen3';
  static const String onboardingPageView = '/onboardingPageView';

  static const String homeScreen = '/homeScreen';
  static const String emptyGalleryScreen = '/emptyGalleryScreen';
  static const String galleryScreen = '/galleryScreen';

  static const String iapScreen = '/iapScreen';
  static const String rateusscreen = '/RateusScreen';
  static const String exitscreen  = '/ExitScreen';
  static const String noconnectionscreen = '/NoConnectionScreen';
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return _buildSlideRoute(SplashScreen());
      case onboardingwelcomescreen:
        return _buildSlideRoute(OnboardingWelcomeScreen());
      case onboardingscreen1:
        return _buildSlideRoute(OnboardingScreen1());  
      case onboardinscreen2:
       return _buildSlideRoute(OnboardingScreen2()) ;  
      case onboardingscreen3: 
       return _buildSlideRoute(OnboardingScreen3()); 
      //  case onboardingPageView:
      //  return _buildSlideRoute(OnboardingPageView());
      case iapScreen:
          return _buildSlideRoute(IapScreen());
      case rateusscreen:
          return _buildSlideRoute(RateusScreen()); 
      case exitscreen:
          return _buildSlideRoute(ExitScreen());    
      case noconnectionscreen:
          return _buildSlideRoute(NoConnectionScreen()) ;  
      case homeScreen:
        return _buildSlideRoute(HomeScreen());
      case emptyGalleryScreen:
        return _buildSlideRoute(EmptyGalleryScreen());
      case galleryScreen:
        return _buildSlideRoute(GalleryScreen());
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text("No route found"))),
        );
    }
  }

  // Created a private reusable method for the slide transition
  // ignore: unused_element
  static PageRouteBuilder _buildSlideRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;
        var tween = Tween(
          begin: begin,
          end: end,
        ).chain(CurveTween(curve: curve));
        var offsetAnimation = animation.drive(tween);

        return SlideTransition(position: offsetAnimation, child: child);
      },
    );
  }
}
