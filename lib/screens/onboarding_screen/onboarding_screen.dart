import 'package:flutter/material.dart';
import 'package:islamy/common/consts.dart';
import 'package:islamy/screens/main_layer.dart';
import 'package:islamy/screens/onboarding_screen/page_details.dart';
import 'package:islamy/theme/app_colors.dart';

class OnboardingScreen extends StatefulWidget {
  OnboardingScreen({super.key});
static const String routeName = '/OnboardingScreen' ;
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  PageController controller = PageController();
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.mainColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                controller: controller,
                onPageChanged: (value) {
                  setState(() {
                    currentIndex = value;
                  });
                },
                children: [
                  PageDetails(
                    imagePath: AppConsts.image1,
                    text1: 'Welcome To Islmi App',
                    h1: 40,
                    h2: 40,
                    h3: 40,
                    h4: 64,
                  ),
                  PageDetails(
                    imagePath: AppConsts.image2,
                    text1: 'Welcome To Islmi',
                    text2: 'We Are Very Excited To Have You In Our\n Community',
                    h1: 39,
                    h2: 39,
                    h3: 39,
                    h4: 40,
                  ),
                  PageDetails(
                    imagePath: AppConsts.image3,
                    text1: 'Reading the Quran',
                    text2: 'Read, and your Lord is the Most Generous',
                    h1: 45,
                    h2: 45,
                    h3: 45,
                    h4: 48,
                  ),
                  PageDetails(
                    imagePath: AppConsts.image4,
                    text1: 'Bearish',
                    text2: 'Praise the name of your Lord, the Most\n High',
                    h1: 40,
                    h2: 40,
                    h3: 40,
                    h4: 38,
                  ),
                  PageDetails(
                    imagePath: AppConsts.image5,
                    text1: 'Holy Quran Radio',
                    text2:
                        'You can listen to the Holy Quran Radio\n through the application for free and easily',
                    h1: 40,
                    h2: 40,
                    h3: 40,
                    h4: 38,
                  ),
                ],
              ),
            ),

          
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  currentIndex > 0
                      ? InkWell(
                          onTap: () {
                            controller.previousPage(
                              duration: Duration(milliseconds: 300),
                              curve: Curves.easeInOut,
                            );
                          },
                          child: Text(
                            'Back',
                            style: TextStyle(
                              color: AppColors.goldColor,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        )
                      : SizedBox(width: 40),

                  
                  Row(
                    children: [
                      for (int i = 0; i < 5; i++)
                        AnimatedContainer(
                          duration: Duration(milliseconds: 300),
                          margin: EdgeInsets.symmetric(horizontal: 11),
                          width: i == currentIndex ? 18 : 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: i == currentIndex
                                ? AppColors.goldColor
                                : AppColors.grayColor,
                            borderRadius: BorderRadius.circular( i == currentIndex ? 50 : 100),
                          ),
                        ),
                    ],
                  ),

                  
                  InkWell(
                    onTap: () {
                      if (currentIndex < 4) {
                        controller.nextPage(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      } else {
                       
                        Navigator.of(context).push(MaterialPageRoute(builder: (context) => MainLayer()),);                      }
                    },
                    child: Text(
                      currentIndex < 4 ? 'Next' : 'Finish',
                      style: TextStyle(
                        color: AppColors.goldColor,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
