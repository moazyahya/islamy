import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:islamy/common/consts.dart';
import 'package:islamy/theme/app_colors.dart';

class MostRecently extends StatelessWidget {
  const MostRecently({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            'Most Recently',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(
          height: 150,

          child: ListView.builder(
            itemBuilder: (context, index) {
              return SizedBox(
                width: 290,
                height: 150,
                child: Card(
                  margin: EdgeInsets.only(left: index == 0 ? 20 : 10),
                  color: AppColors.goldColor,
                  child: Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 17,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 5,
                          children: [
                            Text(
                              'Al-Anbiya',
                              style: TextStyle(
                                color: AppColors.mainColor,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              'الأنبياء',
                              style: TextStyle(
                                color: AppColors.mainColor,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '112 Verses',
                              style: TextStyle(
                                color: AppColors.mainColor,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Image.asset(
                          AppConsts.suraImage,
                          height: 135,
                          width: 150,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
            itemCount: 10,
            scrollDirection: Axis.horizontal,
          ),
        ),
      ],
    );
  }
}
