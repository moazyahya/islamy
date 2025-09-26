import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:islamy/Tabs/quran_tab/views/suras_details.dart';
import 'package:islamy/models/suras_model.dart';

class SurasList extends StatelessWidget {
  const SurasList({super.key});

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20,top: 10,bottom: 10),
          child: Text(
            'Suras List',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        ListView.separated(
          
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
          SurasModel currentSura = SurasModel.surasMapper[index];
           return ListTile(
            onTap: () {
              Navigator.of(context).pushNamed(SurasDetails.routeName ,arguments: currentSura);
            },
              leading: Stack(
                alignment: Alignment.center,
                children: [
                  Text(currentSura.index.toString(),style: TextStyle(color: Colors.white , fontSize: 13),),
                  Icon(Icons.brightness_5 , color: Colors.white,size: 50,),
                ],
              ),
              title: Text(currentSura.enName,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),),
              subtitle: Text('${currentSura.versesCount} Verses',
          style: TextStyle(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),),
              trailing: Text(currentSura.arName,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),),
            );
           
          },
          separatorBuilder: (context, index) {
            return Divider(
              thickness: 1,
              endIndent: 64,
              indent: 64,
              color: Colors.white,
            );
          },
          itemCount: SurasModel.surasMapper.length,
        ),
      ],
    );
  }
}
