import 'package:flutter/material.dart';
import 'package:islamy/common/consts.dart';
import 'package:islamy/screens/onboarding_screen/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
static const String routeName = '/SplashScreen' ;
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.delayed(Duration(seconds: 5)).then((value) {
      Navigator.of(context).push(MaterialPageRoute(builder: (context) => OnboardingScreen(),));
    },);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
           Image.asset(AppConsts.splashScreenBg),
          Column(
            children: [
               SizedBox(height: 50,),
                      Image.asset(AppConsts.splashScreenlogos),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height:340 ,),
             Image.asset(AppConsts.islamyLogo,width: 173,height: 232,),
             SizedBox(height:180 ,),
             Image.asset(AppConsts.routeLogo,width: 180,height: 76,)
            ],
          )
        ],
      ),
    );
  }
}