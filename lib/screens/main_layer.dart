import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:islamy/Tabs/hadeeth_tab/hadeeth_tab.dart';
import 'package:islamy/Tabs/quran_tab/quran_tab.dart';
import 'package:islamy/Tabs/radio_tab/radio_tab.dart';
import 'package:islamy/Tabs/sebha_tab/sebha_tab.dart';
import 'package:islamy/Tabs/time_tab/time_tab.dart';
import 'package:islamy/common/common_decoration.dart';
import 'package:islamy/common/consts.dart';

class MainLayer extends StatefulWidget {
  MainLayer({super.key});
  static const String routeName = '/MainLayer';
  @override
  State<MainLayer> createState() => _MainLayerState();
}

class _MainLayerState extends State<MainLayer> {
  int currentIndex = 0;
  List<Widget> tabs = [
    QuranTab(),
    HadeethTab(),
    SebhaTab(),
    RadioTab(),
    TimeTab(),
  ];
  void initState() {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: tabs[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (value) {
          setState(() {
            currentIndex = value;
          });
        },
        items: [
          bottomNavigationBarItem(
            label: 'Quran',
            imagePath: AppConsts.quranIcon,
            isSelected: currentIndex == 0,
          ),
          bottomNavigationBarItem(
            label: 'Hadith',
            imagePath: AppConsts.hadeethIcon,
            isSelected: currentIndex == 1,
          ),
          bottomNavigationBarItem(
            label: 'Sebha',
            imagePath: AppConsts.sebhaIcon,
            isSelected: currentIndex == 2,
          ),
          bottomNavigationBarItem(
            label: 'Radio',
            imagePath: AppConsts.radioIcon,
            isSelected: currentIndex == 3,
          ),
          bottomNavigationBarItem(
            label: 'Time',
            imagePath: AppConsts.timeIcon,
            isSelected: currentIndex == 4,
          ),
        ],
      ),
    );
  }

  BottomNavigationBarItem bottomNavigationBarItem({
    required String label,
    required String imagePath,
    required bool isSelected,
  }) {
    return BottomNavigationBarItem(
      icon: Container(
        padding: EdgeInsets.symmetric(vertical: 6, horizontal: 18),
        decoration: isSelected
            ? CommonDecoration.selectedItemDecorations
            : null,
        child: SvgPicture.asset(
          imagePath,
          colorFilter: isSelected
              ? ColorFilter.mode(Colors.white, BlendMode.srcIn)
              : null,
        ),
      ),
      label: label,
    );
  }
}
