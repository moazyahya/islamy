import 'package:flutter/material.dart';
import 'package:islamy/common/consts.dart';
import 'package:islamy/theme/app_colors.dart';

class PageDetails extends StatelessWidget {
  final String imagePath;
  double? h1;
  double? h2;
  double? h3;
  double? h4;

  String? text1;
  String? text2;
  PageDetails({
    super.key,
    this.h2,
    this.h1,
    this.h3,
    this.h4,

    required this.imagePath,
    this.text1,
    this.text2,
  });
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 16),
          Image.asset(AppConsts.headerImage, width: 291, height: 151),
          SizedBox(height: h1),
          Image.asset(imagePath, fit: BoxFit.fill),
          SizedBox(height: h2),
          Text(
            text1 ?? '',
            style: TextStyle(
              color: AppColors.goldColor,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: h3),
          Text(
            text2 ?? '',
            style: TextStyle(
              color: AppColors.goldColor,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: h4),
        ],
      ),
    );
  }
}
