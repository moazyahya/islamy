import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:islamy/common/consts.dart';
import 'package:islamy/theme/app_colors.dart';

import 'package:islamy/widgets/azkar_card.dart';
import 'package:islamy/widgets/bg_detils.dart';

class TimeTab extends StatefulWidget {
  TimeTab({super.key});

  @override
  State<TimeTab> createState() => _TimeTabState();
}

final List<String> azkarNames = [
  'Evening Azkar',
  'Morning Azkar',
  'Waking Azkar',
  'Sleeping Azkar',
];
final List<String> azkarImages = [
  AppConsts.eveningAzkar,
  AppConsts.morningAzkar,
  AppConsts.eveningAzkar,
  AppConsts.morningAzkar,
];

final List<String> salahNames = [
  'Fagr',
  'Sunrise',
  'Dhuhr',
  'ASR',
  'Maghrib',
  'Isha',
];
final List<String> salahTimes = [
  '04.17',
  '06:46',
  '01:01',
  '04:38',
  '07:57',
  '09:57',
];
final List<String> Times = ['Am', 'Am', 'Pm', 'Pm', 'Pm', 'Pm'];

class _TimeTabState extends State<TimeTab> {
  PageController controller = PageController();
  int currentCard = 0;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.addListener(() {
      setState(() {
        currentCard = (controller.page ?? 0).toInt();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return BgDetils(
      imagePath: AppConsts.timeTabBg,
      child: Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    Container(
                      margin: EdgeInsets.only(bottom: 20),
                      width: double.infinity,
                      height: 301,
                      decoration: BoxDecoration(
                        color: Color(0xff856B3F),
                        borderRadius: BorderRadius.circular(40),
                      ),
                    ),
                    Image.asset(
                      'assets/images/container_image.png',
                      fit: BoxFit.fill,
                      height: 301,
                    ),
                    Column(
                      children: [
                        SizedBox(height: 14),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Row(
                            children: [
                              Text(
                                textAlign: TextAlign.start,
                                '16 Jul,\n 2024',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width: 55),
                              Column(
                                children: [
                                  Text(
                                    'Pray Time',
                                    style: TextStyle(
                                      color: AppColors.mainColor.withValues(
                                        alpha: 0.7,
                                      ),

                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    'Tuesday',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(width: 50),
                              Text(
                                textAlign: TextAlign.end,
                                '09 Muh,\n 1446',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 30),
                        SizedBox(
                          height: 128,
                          child: ListView.builder(
                            itemBuilder: (context, index) {
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                ),
                                child: Container(
                                  padding: EdgeInsets.only(),
                                  width: 104,
                                  height: 128,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(20),
                                    color: AppColors.mainColor,
                                    gradient: LinearGradient(
                                      colors: [
                                        AppColors.mainColor,
                                        AppColors.goldColor,
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                  ),
                                  child: Column(
                                    children: [
                                      SizedBox(height: 15),
                                      Text(
                                        salahNames[0],
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        salahTimes[0],
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 32,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        Times[0],
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                            itemCount: 5,
                            scrollDirection: Axis.horizontal,
                            controller: controller,
                          ),
                        ),
                        SizedBox(height: 25),
                        Row(
                          children: [
                            SizedBox(width: 120),
                            Text(
                              'Next Pray - ${salahTimes[0]}',
                              style: TextStyle(
                                color: AppColors.mainColor.withValues(
                                  alpha: 0.7,
                                ),

                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 50),
                            Icon(Icons.volume_off, color: AppColors.mainColor),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                Text(
                  'Azkar',

                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 20),
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 20,
                    mainAxisExtent: 206,
                  ),
                  itemCount: azkarNames.length,
                  itemBuilder: (context, index) {
                    return AzkarCard(
                      imagePath: azkarImages[index],
                      text: azkarNames[index],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
