import 'package:flutter/material.dart';
import 'package:islamy/Tabs/quran_tab/views/suras_details.dart';
import 'package:islamy/screens/main_layer.dart';
import 'package:islamy/screens/onboarding_screen/onboarding_screen.dart';
import 'package:islamy/screens/splash_scrren/splash_screen.dart';
import 'package:islamy/theme/app_theme.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: AppTheme.apptheme,
      debugShowCheckedModeBanner: false,
      routes: {
        MainLayer.routeName : (_) => MainLayer(),
         OnboardingScreen.routeName :(_) => OnboardingScreen(),
         SplashScreen.routeName : (_) => SplashScreen(),
       SurasDetails.routeName : (_) => SurasDetails(),
      },
      initialRoute: SplashScreen.routeName,
    );
  }
}
