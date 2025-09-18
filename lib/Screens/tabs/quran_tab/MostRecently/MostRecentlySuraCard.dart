import 'package:flutter/material.dart';
import 'package:route/core/Extension/Extension.dart';

import '../../../../core/models/Suras_Class.dart';
import '../../../../core/Theme/AppColors.dart';

class Mostrecentlysuracard extends StatelessWidget {
  final Sura sura;
  const Mostrecentlysuracard({super.key, required this.sura});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.gold,
          borderRadius: BorderRadius.circular(20),
        ),child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 17,top: 12),
            child: Column(children: [
              Text(sura.englishQuranSuras,style: context.appTextTheme.titleMedium!.copyWith(fontSize: 24),),
              Text(sura.arabicQuranSuras,style: context.appTextTheme.titleMedium!.copyWith(fontSize: 24),),
              Text('${sura.AyaNumber} Verses',style: context.appTextTheme.titleMedium!.copyWith(fontSize: 14),),
            ],),
          ),
          // SizedBox(width: 10,),
          Image.asset('assets/images/img_13.png'),
        ],),
      ),
    );
  }
}
