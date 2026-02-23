import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:imagine_me/controllers/exit_no_connection/imaginemecontroller.dart';
import 'package:imagine_me/ui/screens/exit_no_connection/exit_screen.dart';
import 'package:imagine_me/ui/screens/exit_no_connection/no_connection_screen.dart';
import 'package:imagine_me/utils/app_routes.dart';
import 'package:imagine_me/utils/app_text.dart';
import 'package:imagine_me/utils/app_text_style.dart';
import 'package:imagine_me/widgets/exit_no_connection/actionbuttonswidget.dart';
import 'package:imagine_me/widgets/exit_no_connection/customtopappbar.dart';
import 'package:imagine_me/widgets/exit_no_connection/recreationcardwidget.dart';
import 'package:imagine_me/widgets/onboarding_widgets/rate_us_feedback.dart';


class RateusScreen extends GetView<ImagineeMeController> {
  const RateusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFFFF),
     appBar: CustomTopAppBar(
      // backgroundColor: const Color(0xFFFFFFFF),

    onBackTap: () {
     
    },
    rightText:AppText.two,
  ),

      body: Column(
        children: [
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF7C3AED).withOpacity(0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: Obx(
                () => GestureDetector(                 
                    onTap: () {
               showDialog(
               context: context,
               builder: (context) {
               return FeedbackPromptWidget(             
                          );
    },
  );

                  },
                  child: Image.asset(
                    controller.imagePath.value,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
      
         
          // Action buttons
       Padding(
         padding: const EdgeInsets.only(left: 20.0,right: 20,),
         child: Container(
           height: 135,
           width: 400,
           decoration: BoxDecoration(
             color: Colors.white, 
             borderRadius: BorderRadius.circular(23), 
             border: Border.all(
               color: Color(0xFFDCDCDC), 
               width: 1, 
             ),
           ),
           child: Padding(
             padding: const EdgeInsets.only(left: 0.0,top: 12),
             child: Column(
              children: [
              Padding(
                padding: const EdgeInsets.only(left: 20.0),
                child: Row(
                 mainAxisAlignment: MainAxisAlignment.start, 
                 children: [
                   GestureDetector(
                    onTap: () {
                      Get.to(NoConnectionScreen());
                    },
                     child: Text(
                       AppText.saveandshare,
                       style: AppTextStyles.medium.copyWith(
                        fontSize: 18,
                       ),
                     
                     ),
                   ),
                 ],
                               ),
              ),
              SizedBox(height: 12,),
              Padding(
                padding: const EdgeInsets.only(left: 8.0,right: 8),
                child: Container(
                  height:76,
                            //  width:384,
                             decoration: BoxDecoration(
                               color: Color(0xFFF8F8F8), // background color of container
                               borderRadius: BorderRadius.circular(16), 
                               border: Border.all(
                             color: Color(0xFFDCDCDC), // border color
                             width: 1, // border thickness
                               ),
                             ),
                             child:Column(
                              children: [
                              Padding(
                                padding: const EdgeInsets.only(top:10.0,),
                                child: ActionButtonsWidget(),
                              )
                             ],) ,
                ),
              ),
              ],
             ),
           ),
         ),
       ),
      
          const SizedBox(height: 20),
      
          // Recreation card
           GestureDetector(
            onTap: (){
                 Get.toNamed(AppRoutes.exitscreen);
            },
            child: RecreationCardWidget()),
        ],
      ),
    );
  }
}
