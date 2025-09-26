import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:islamy/common/consts.dart';
import 'package:islamy/theme/app_colors.dart';

class RadioCard extends StatelessWidget {
  const RadioCard({required this.index,required this.text, super.key});
  final String text;
  final int index ;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 20, right: 20, top: index==0?18: 9, bottom: 9),
      width: 390,
      height: 133,
      decoration: BoxDecoration(
        color: AppColors.goldColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        alignment: AlignmentDirectional.bottomEnd,
        children: [
          Image.asset( 
           AppConsts.radioCardBg,
            fit: BoxFit.fill,
            height: 97,
          ),

          Column(
            children: [
              SizedBox(height:8 ,),
              Text(
                text,
                style: TextStyle(
                  color: AppColors.mainColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 30,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(width: 40,),
                  Icon(Icons.play_arrow , size: 50,),
                  SizedBox(width: 10,),
                  Icon(Icons.volume_off,size: 30,)
                ],
              )
            ],
          ),

        ],
      ),
    );
  }
}
