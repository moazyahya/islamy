import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:islamy/Tabs/quran_tab/views/suras_details.dart';
import 'package:islamy/common/consts.dart';
import 'package:islamy/models/suras_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SurasList extends StatelessWidget {
  const SurasList({required this.onNav, required this.searchText, super.key});
  final String searchText;
  final void Function() onNav;
  @override
  Widget build(BuildContext context) {
    List<SurasModel> suras = SurasModel.getSurasList
        .where(
          (element) =>
              element.arName.contains(searchText) ||
              element.enName.toLowerCase().contains(searchText.toLowerCase()),
        )
        .toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 20, top: 10, bottom: 10),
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
            SurasModel currentSura = suras[index];
            return ListTile(
              onTap: () {
                cashSuraToList(currentSura.index).then((value) {
                  onNav();
                });

                Navigator.of(
                  context,
                ).pushNamed(SurasDetails.routeName, arguments: currentSura);
              },
              leading: Stack(
                alignment: Alignment.center,
                children: [
                  Text(
                    currentSura.index.toString(),
                    style: TextStyle(color: Colors.white, fontSize: 13),
                  ),
                  Icon(Icons.brightness_5, color: Colors.white, size: 50),
                ],
              ),
              title: Text(
                currentSura.enName,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(
                '${currentSura.versesCount} Verses',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              trailing: Text(
                currentSura.arName,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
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
          itemCount: suras.length,
        ),
      ],
    );
  }

  Future cashSuraToList(int index) async {
    SharedPreferences pref = await SharedPreferences.getInstance();
    List<String> data = pref.getStringList(AppConsts.mostRecentKey) ?? [];
    Set<String> temp = data.toSet();
    data = temp.toList();
    data.remove(index.toString());
    data.add(index.toString());
    pref.setStringList(AppConsts.mostRecentKey, data);
  }
}
