import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamy/common/consts.dart';
import 'package:islamy/models/suras_model.dart';
import 'package:islamy/theme/app_colors.dart';

class SurasDetails extends StatefulWidget {
  const SurasDetails({super.key});
  static const String routeName = '/SurasDetails';

  @override
  State<SurasDetails> createState() => _SurasDetailsState();
}

class _SurasDetailsState extends State<SurasDetails> {
  String suraDetails = '';
  @override
  Widget build(BuildContext context) {
    SurasModel surasModel =
        ModalRoute.of(context)!.settings.arguments as SurasModel;
    if (suraDetails.isEmpty) 
      
    
    {getSurasDetails(surasModel.index);}

    return Scaffold(
      appBar: AppBar(title: Text(surasModel.enName)),
      backgroundColor: AppColors.mainColor,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(AppConsts.suraDetails),
          SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Column(
              children: [
                SizedBox(height: 17),
                Text(
                  surasModel.arName,
                  style: TextStyle(
                    color: AppColors.goldColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  suraDetails,
                  style: TextStyle(
                    color: AppColors.goldColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> getSurasDetails(int index) async {
    String res = await rootBundle.loadString('assets/Suras/${index}.txt');
    
    setState(() {
      suraDetails = res;
    });
  }
}
