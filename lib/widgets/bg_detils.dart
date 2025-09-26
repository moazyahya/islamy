import 'package:flutter/material.dart';
import 'package:islamy/common/consts.dart';
import 'package:islamy/theme/app_colors.dart';

class BgDetils extends StatelessWidget {
  const BgDetils({required this.imagePath,required this.child,super.key});
  final String imagePath ;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        
        image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
      ),
      child: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.mainColor.withValues(alpha: 0.7),
              AppColors.mainColor,
            ],begin: Alignment.topCenter,
            end: Alignment.bottomCenter
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              Image.asset(AppConsts.headerImage, width: 299, height: 141),
              child,
            ],
          ),
        ),
      ),
    );
  }
}