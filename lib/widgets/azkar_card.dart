import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:islamy/theme/app_colors.dart';

class AzkarCard extends StatelessWidget {
  AzkarCard({required this.imagePath, required this.text, super.key});
  final String imagePath;
  final String text;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        width: 185,
      
        decoration: BoxDecoration(
          color: AppColors.mainColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.goldColor),
        ),
        child: Column(
          children: [
            SizedBox(height: 20),
            Expanded(child: Image.asset(imagePath, fit: BoxFit.contain)),
             SizedBox(height: 10),
            Text(
              text,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
