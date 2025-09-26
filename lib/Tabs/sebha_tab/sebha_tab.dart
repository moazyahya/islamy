import 'package:flutter/material.dart';
import 'package:islamy/common/consts.dart';
import 'package:islamy/widgets/bg_detils.dart';

class SebhaTab extends StatefulWidget {
  SebhaTab({super.key});

  @override
  State<SebhaTab> createState() => _SebhaTabState();
}

int text = 0;
int i = 0;
List<String> sebhaAzkar = [
  'سبحان الله',
  'الحمد لله',
  'لا اله الا الله ',
  'الله اكبر',
];

class _SebhaTabState extends State<SebhaTab> {
  @override
  @override
  Widget build(BuildContext context) {
    return BgDetils(
      imagePath: AppConsts.sebhaTabBg,
      child: Column(
        children: [
          SizedBox(height: 16),
          Text(
            'سَبِّحِ اسْمَ رَبِّكَ الأعلى',
            style: TextStyle(
              color: Colors.white,
              fontSize: 36,
              fontWeight: FontWeight.bold,
              fontFamily: AppConsts.jannaFont,
            ),
          ),
          SizedBox(height: 16),
          Stack(
            alignment: AlignmentDirectional.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: Image.asset(AppConsts.sebha),
              ),
              Column(
                children: [
                  SizedBox(height: 100),
                  Text(
                    sebhaAzkar[i],
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  InkWell(
                    onTap: () {
                      setState(() {
                        text++;
                        text > 33 ? {text = 0, i++} : null;

                        if (i >= sebhaAzkar.length) {
                          i = 0;
                        }
                      });
                    },
                    child: Text(
                      text.toString(),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
