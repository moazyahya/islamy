import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islamy/common/consts.dart';
import 'package:islamy/models/hadeeth_model.dart';
import 'package:islamy/theme/app_colors.dart';
import 'package:islamy/widgets/bg_detils.dart';

class HadeethTab extends StatefulWidget {
  const HadeethTab({super.key});

  @override
  State<HadeethTab> createState() => _HadeethTabState();
}

class _HadeethTabState extends State<HadeethTab> {
  PageController _controller = PageController(
    viewportFraction: 0.8,
    initialPage: 0,
  );
  int currentPage = 0;
  List<HadeethModel> dataList = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller.addListener(() {
      setState(() {
        currentPage = (_controller.page ?? 0).toInt();
      });
    });
    loadAhadeeth();
  }

  @override
  Widget build(BuildContext context) {
    return BgDetils(
      imagePath: AppConsts.hadeethTabBg,
      child: Expanded(
        child: PageView.builder(
          controller: _controller,
          itemCount: dataList.length,
          itemBuilder: (context, index) {
            HadeethModel hadeeth = dataList[index];
            return Padding(
              padding: EdgeInsets.symmetric(
                vertical: currentPage != index ? 40 : 20,
              ),
              child: Container(
                padding: EdgeInsets.only(top: 12),
                margin: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.goldColor,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(AppConsts.hadeethCardBg, fit: BoxFit.fill),
                    Column(
                      children: [
                        SizedBox(height: 42),
                        Text(
                          hadeeth.title,
                          style: TextStyle(
                            color: AppColors.mainColor,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 10),
                        Expanded(
                          child: SingleChildScrollView(
                            padding: EdgeInsets.symmetric(horizontal: 20),
                            child: Text(
                              hadeeth.contant,
                              style: TextStyle(
                                color: AppColors.mainColor,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                              textDirection: TextDirection.rtl,
                              textAlign: TextAlign.justify,
                            ),
                          ),
                        ),
                        SizedBox(height: 70),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  loadAhadeeth() async {
    List<HadeethModel> ahadeethList = [];
    for (var i = 1; i < 51; i++) {
      String result = await rootBundle.loadString('assets/Hadeeth/h$i.txt');
      String title = result.split('\n').first;
      String contant = result.substring(title.length);
      HadeethModel hadeethModel = HadeethModel(
        contant: contant,
        index: i,
        title: title,
      );
      ahadeethList.add(hadeethModel);
    }
    setState(() {
      dataList = ahadeethList;
    });
  }
}
