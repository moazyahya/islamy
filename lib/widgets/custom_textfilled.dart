import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:islamy/theme/app_colors.dart';

class CustomTextfilled extends StatelessWidget {
  CustomTextfilled({
    this.prefixIcon,
    this.hinttext,
    this.padding,
    required this.controller,
    super.key,
  });
  final String? hinttext;
  final EdgeInsetsGeometry? padding;
  final Widget? prefixIcon;
  TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding ?? EdgeInsets.symmetric(horizontal: 20),
      child: TextField(
        controller: controller,
        cursorColor: AppColors.goldColor,
        style: TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
        decoration: InputDecoration(
          prefixIcon: prefixIcon,
          hintText: hinttext,
          hintStyle: TextStyle(
            color: AppColors.grayColor,
            fontSize: 16,
            fontWeight: FontWeight.normal,
          ),
          filled: true,
          fillColor: AppColors.grayColor.withValues(alpha: 0.5),
          border: textFilledBorderDecoration(),
          enabledBorder: textFilledBorderDecoration(),
          focusedBorder: textFilledBorderDecoration().copyWith(
            borderSide: BorderSide(color: AppColors.goldColor),
          ),
        ),
      ),
    );
  }

  OutlineInputBorder textFilledBorderDecoration() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: BorderSide(color: AppColors.grayColor),
    );
  }
}
