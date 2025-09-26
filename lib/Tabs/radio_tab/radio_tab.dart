import 'package:flutter/material.dart';
import 'package:islamy/common/consts.dart';
import 'package:islamy/theme/app_colors.dart';
import 'package:islamy/widgets/bg_detils.dart';
import 'package:islamy/widgets/radio_card.dart';

class RadioTab extends StatefulWidget {
   RadioTab({super.key});
  
  @override
  State<RadioTab> createState() => _RadioTabState();
}
final List<String> radioCardsText =[
  'Radio Ibrahim Al-Akdar',
  'Radio Al-Qaria Yassen',
  'Radio Ahmed Al-trabulsi',
  'Radio Addokali Mohammad Alalim',
];
final List<String> recitersCardsText =[
  'Ibrahim Al-Akdar',
  'Akram Alalaqmi',
  'Majed Al-Enezi',
  'Malik shaibat Alhamed',
];

class _RadioTabState extends State<RadioTab> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: BgDetils(
        imagePath: AppConsts.radioTabBg,
        child: Expanded(
          child: Column(
            children: [
              SizedBox(height: 27),
              Container(
                margin: EdgeInsets.symmetric(horizontal: 20),
                width: 390,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.mainColor,
                  gradient: LinearGradient(
                    colors: [
                      AppColors.mainColor.withValues(alpha: 0.7),
                      AppColors.mainColor,
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: TabBar(
                  dividerColor: Colors.transparent,
                  indicator: BoxDecoration(
                    color: AppColors.goldColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  labelColor: Colors.black,
                  unselectedLabelColor: Colors.white,
                  labelStyle: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                  tabs: [
                    Tab(text: "Radio"),
                    Tab(text: "Reciters"),
                  ],
                ),
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    ListView.builder(
                      itemBuilder: (context, index) 
                      
                      {
                        return RadioCard(text:radioCardsText[index],index: index,);
                      },
                      itemCount: radioCardsText.length,
                    ),
                    ListView.builder(
                      itemBuilder: (context, index) 
                      
                      {
                        return RadioCard(text: recitersCardsText[index],index: index,);
                      },
                      itemCount: recitersCardsText.length,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
