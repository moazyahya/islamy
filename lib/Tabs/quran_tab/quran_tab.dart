import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islamy/Tabs/quran_tab/views/most_recently.dart';
import 'package:islamy/Tabs/quran_tab/views/suras_list.dart';
import 'package:islamy/common/consts.dart';
import 'package:islamy/theme/app_colors.dart';
import 'package:islamy/widgets/bg_detils.dart';
import 'package:islamy/widgets/custom_textfilled.dart';

class QuranTab extends StatelessWidget {
  const QuranTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BgDetils(
      imagePath: AppConsts.quranTabBg,
      child:  Expanded(
        child: Column(
              spacing: 20,
              children: [
              
                CustomTextfilled(
                  hinttext: 'Sura Name',
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(14.0),
                    child: SvgPicture.asset(
                      AppConsts.quranIcon,
                      colorFilter: ColorFilter.mode(
                        AppColors.goldColor,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        MostRecently(),
                        SurasList(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
      ));
  }
}
