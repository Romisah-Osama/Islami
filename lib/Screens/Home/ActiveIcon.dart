import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../core/Theme/AppColors.dart';

class Activeicon extends StatelessWidget {
  final String Imagepath;
  const Activeicon({super.key, required this.Imagepath});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20,vertical: 6),
      // width: 60,
      // height: 35,
      decoration: BoxDecoration(
        color: AppColors.black.withOpacity(.6),
        borderRadius: BorderRadius.circular(66),
      ),child:SvgPicture.asset(Imagepath,colorFilter:ColorFilter.mode(AppColors.white, BlendMode.srcIn),width: 32,height: 32,) ,
    );
  }
}
