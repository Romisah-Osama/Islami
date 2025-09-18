import 'package:flutter/material.dart';
import 'package:route/core/Extension/Extension.dart';

import '../../../core/models/Suras_Class.dart';
import '../../../core/Const/Suras_List.dart';
import '../../../core/Theme/AppColors.dart';

class Suralist extends StatelessWidget {
  final Sura sura;
  const Suralist({super.key, required this.sura});

  @override
  Widget build(BuildContext context) {
    return Row(
          children: [
            Container(
              height: 60,
              width: 60,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage('assets/images/img_9.png'),fit: BoxFit.fill)
              ),
              child: FittedBox(child: Text(sura.id.toString(),style: context.appTextTheme.bodySmall?.copyWith(color: AppColors.white),)),
            ),
            SizedBox(width: 24,),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(sura.englishQuranSuras,style: context.appTextTheme.bodyMedium?.copyWith(color: AppColors.white),),
                Text(sura.AyaNumber,style: context.appTextTheme.bodyMedium?.copyWith(color: AppColors.white,fontSize: 14)),
              ],),
            Spacer(),
            Text(sura.arabicQuranSuras,style: context.appTextTheme.bodyMedium?.copyWith(color: AppColors.white),),
          ],
    );
  }
}
