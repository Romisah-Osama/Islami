import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:route/core/Extension/Extension.dart';
import 'package:route/core/Theme/AppColors.dart';

import '../../../../core/models/Suras_Class.dart';

class SuraDetailsScreen extends StatefulWidget {
  static String route = 'SuraDetails';
  const SuraDetailsScreen({super.key});

  @override
  State<SuraDetailsScreen> createState() => _SuraDetailsScreenState();
}

class _SuraDetailsScreenState extends State<SuraDetailsScreen> {
  Sura? sura;
  String readSura = '';
  List<String> ayat = [];
  void ReadSura(int id) async {
    readSura = await rootBundle.loadString('assets/Suras/${id}.txt') as String;
    ayat = readSura.trim().split('\n');
    readSura = '';
    for (int i = 0; i < ayat.length; i++) {
      readSura += ayat[i] + '[${i + 1}] ';
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    sura ??= ModalRoute.of(context)!.settings.arguments as Sura;
    if (readSura.isEmpty) {
      ReadSura(sura!.id);
    }
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(top: 16),
          child: Text(sura!.englishQuranSuras),
        ),
        leading: Padding(
          padding: const EdgeInsets.only(left: 16, top: 16),
          child: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back)),
        ),
      ),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 34),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Image.asset('assets/images/img_10.png'),
                      Text(
                        sura!.arabicQuranSuras,
                        style: context.appTextTheme.bodyLarge,
                      ),
                      Image.asset('assets/images/img_11.png'),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Text.rich(
                      textDirection: TextDirection.rtl,
                      textAlign: TextAlign.center,
                      TextSpan(
                      style: context.appTextTheme.bodyMedium!.copyWith(height: 2),
                    children: ayat.map((aya){
                      int index = ayat.indexOf(aya);
                      return TextSpan(text: aya, children: [
                        TextSpan(
                          text: '[${index+1}]   ',
                          style: context.appTextTheme.bodyMedium!.copyWith(color: AppColors.off_white)
                        )
                      ]);
                    }).toList()
                  )),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              height: 112,
              decoration: BoxDecoration(
                  color: Colors.transparent,
                  image: DecorationImage(
                      image: AssetImage('assets/images/img_12.png'),
                      fit: BoxFit.cover)),
            ),
          )
        ],
      ),
    );
  }
}
