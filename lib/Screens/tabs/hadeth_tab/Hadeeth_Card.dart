import 'package:flutter/material.dart';
import 'package:route/Screens/tabs/hadeth_tab/Hadeeth_Details/Hadeeth_Details.dart';
import 'package:route/core/Extension/Extension.dart';
import 'package:route/core/models/Hadeeth_Class.dart';

import '../../../core/Theme/AppColors.dart';

class HadeethCard extends StatelessWidget {
  final Hadeeth hadeeth;
  const HadeethCard({super.key, required this.hadeeth});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:  EdgeInsets.symmetric(horizontal: 5, vertical: 12),
      decoration: BoxDecoration(
          color: AppColors.gold,
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
              image: AssetImage('assets/images/img_14.png'), fit: BoxFit.fill)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            textDirection: TextDirection.ltr,
            children: [
              Image.asset(
                'assets/images/img_10.png',
                color: AppColors.black,
              ),
              Expanded(
                  child: Text(
                hadeeth.title,
                style: context.appTextTheme.titleMedium!.copyWith(
                  fontSize: 24,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.center,
              )),
              Image.asset(
                'assets/images/img_11.png',
                color: AppColors.black,
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Text(
              hadeeth.body,
              style: context.appTextTheme.titleMedium!.copyWith(fontSize: 18),
              textDirection: TextDirection.rtl,
            ),
          )
        ],
      ),
    );
  }
}
