import 'package:course_app_ui/modules/landing/landing_view.dart';
import 'package:course_app_ui/utils/colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../utils/assets.dart';
import 'onboarding_logic.dart';

class OnBoardingView extends StatelessWidget {
  const OnBoardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<OnBoardingLogic>(
      init: OnBoardingLogic(),
      builder: (logic) {
        return Scaffold(
          backgroundColor: Clr.colorHomeText2,
          body: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Positioned(
                    child:
                    Image.asset(Images.onBoardingImage,
                      width: double.infinity,
                      fit: BoxFit.fitWidth,
                    ),
                ),
                SizedBox(width: 5),
                Padding(
                  padding: EdgeInsets.all(40),
                  child: Column(
                    children: [
                      Text('Easily Control Your Home',style: TextStyle(fontSize: 40,color: Clr.colorCardOnColor,)),
                      SizedBox(height: 10),
                      Text('Manage your home from anywhere, anytime',style: TextStyle(fontSize: 16,color: Clr.colorOnBoardingSubTitle,)),
                      SizedBox(width: 50,),
                    ],
                  ),
                ),
                Container(
                  child: Column(
                    children: [
                      SizedBox(height: 14),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(style: ElevatedButton.styleFrom(backgroundColor: Clr.colorOnBoarding,foregroundColor: Clr.colorHomeText,
                        ), onPressed:(){
                          Get.to(LandingView());
                        }, child: Column(
                          children: [
                            SizedBox(height: 14),
                            Text('Place your finger to open',style: TextStyle(fontSize: 14,color: Clr.colorOnBoardingTitle3)),
                            Image.asset(Images.onBoardingImage2,
                              width: 300,
                              height: 150,
                            ),
                          ],
                        )),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
        );
      },
    );
  }

}
