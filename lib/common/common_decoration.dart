import 'package:flutter/widgets.dart';
import 'package:islamy/theme/app_colors.dart';

class CommonDecoration {
 
 static BoxDecoration selectedItemDecorations = BoxDecoration(
          color: AppColors.mainColor.withValues(alpha: 0.6),
          borderRadius: const BorderRadius.all( Radius.circular(66)),
        );
 }
  

