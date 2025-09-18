import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:route/core/Extension/Extension.dart';

import '../../../core/Theme/AppColors.dart';

class SuraSearchField extends StatefulWidget {
  final TextEditingController controller;
  const SuraSearchField({super.key, required this.controller});

  @override
  State<SuraSearchField> createState() => _SuraSearchFieldState();
}

class _SuraSearchFieldState extends State<SuraSearchField> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      style: context.appTextTheme.bodyMedium!.copyWith(color: AppColors.off_white),
      controller: widget.controller,
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.black.withOpacity(.7),

        prefixIcon:Padding(padding: EdgeInsets.all(6)
          , child:SvgPicture.asset('assets/icons/ic_quran.svg',colorFilter: ColorFilter.mode(AppColors.gold,BlendMode.srcIn),),
        ) ,
        hintStyle: context.appTextTheme.bodySmall?.copyWith(color: AppColors.off_white),
        hintText: 'Sura Name',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8),borderSide: BorderSide(color: AppColors.gold,width: 1.5)),
        disabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8),borderSide: BorderSide(color: AppColors.gold,width: 1.5)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8),borderSide: BorderSide(color: AppColors.gold,width: 1.5)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8),borderSide: BorderSide(color: AppColors.gold,width: 1.5)),
      ),
    );
  }
}
