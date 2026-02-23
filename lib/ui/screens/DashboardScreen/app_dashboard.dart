import 'package:flutter/material.dart';
import 'package:imagine_me/ui/screens/Gallery%20Screen/gallery_screen.dart';
import 'package:imagine_me/ui/screens/HomeScreen/home_screen.dart';
import 'package:imagine_me/ui/screens/explore_screens/explore_screen.dart';
import 'package:imagine_me/ui/screens/upload_image/upload_image_screen.dart';
import 'package:imagine_me/utils/app_images.dart';
import 'package:imagine_me/widgets/onboarding_widgets/gradient_createbutton.dart';

class AppDashboard extends StatefulWidget {
  const AppDashboard({super.key});

  @override
  State<AppDashboard> createState() => _AppDashboardState();
}

class _AppDashboardState extends State<AppDashboard> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    ExploreScreen(),
    UpLoadImageScreen(),
    GalleryScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      ///  IndexedStack keeps all pages alive
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),

      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
        child: Container(
          height: 88,
          decoration: BoxDecoration(
            color: const Color(0xFFDCDCDC),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) {
              if (index == 1) return; 

              setState(() {
                _currentIndex = index;
              });
            },
            type: BottomNavigationBarType.fixed,
            backgroundColor: const Color(0xFFEFEFEF),
            elevation: 0,
            selectedItemColor: Colors.deepPurple,
            unselectedItemColor: Colors.grey,
            selectedFontSize: 0,
            unselectedFontSize: 0,
            items: [
              /// Explore Tab
              BottomNavigationBarItem(
                icon: Padding(
                  padding: const EdgeInsets.only(bottom: 0,top: 10),
                  child: Image.asset(
                    
                    _currentIndex == 0
                        ? AppImages.blackicon
                        : AppImages.geryicon,
                    height: _currentIndex == 0 ? 40 : 32,
                    width: _currentIndex == 0 ? 40 : 32,
                  ),
                ),
                label: '',
              ),

              /// Middle Gradient Create Button (NOT a nav tab)
              BottomNavigationBarItem(
                icon: Padding(
                  padding: const EdgeInsets.only(bottom: 0,top: 6),
                  child: Center(
                    child: GradientCreateButton(
                      onPressed: () {
                        setState(() {
                          _currentIndex = 1; // Home tab
                        });
                      },
                    ),
                  ),
                ),
                label: '',
              ),

              /// Gallery Tab
              BottomNavigationBarItem(
                icon: Padding(
                  padding: const EdgeInsets.only(bottom: 0,top: 10),
                  child: Image.asset(
                    _currentIndex == 2
                        ? AppImages.blackgalleryicon
                        : AppImages.gerygalleryicon,
                    height: _currentIndex == 2 ? 40 : 32,
                    width: _currentIndex == 2 ? 40 : 32,
                  ),
                ),
                label: '',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
