import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:islamy/common/consts.dart';
import 'package:islamy/models/suras_model.dart';
import 'package:islamy/theme/app_colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MostRecently extends StatefulWidget {
  const MostRecently({super.key});

  @override
  State<MostRecently> createState() => _MostRecentlyState();
}

class _MostRecentlyState extends State<MostRecently> {
  List<SurasModel> mostRecent = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadMostRecent();
  }

  @override
  void didUpdateWidget(covariant MostRecently oldWidget) {
    // TODO: implement didUpdateWidget
    super.didUpdateWidget(oldWidget);
    loadMostRecent();
  }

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
              SurasModel sura = mostRecent[index];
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
                              sura.enName,
                              style: TextStyle(
                                color: AppColors.mainColor,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              sura.arName,
                              style: TextStyle(
                                color: AppColors.mainColor,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${sura.versesCount} Verses',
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
            itemCount: mostRecent.length,
            scrollDirection: Axis.horizontal,
          ),
        ),
      ],
    );
  }

  loadMostRecent() async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    List<String> data = pref.getStringList(AppConsts.mostRecentKey) ?? [];
    List<SurasModel> suras = data
        .map((e) => SurasModel.getSurasList[int.parse(e) - 1])
        .toList();
    setState(() {
      mostRecent = suras.reversed.toList();
    });
  }
}
