import 'package:flutter/material.dart';
import 'package:route/core/Extension/Extension.dart';

class Pagedata extends StatelessWidget {
  final String imagePath;
  final String title;
  final String subtitle;

  const Pagedata({super.key, required this.imagePath, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Image.asset('assets/images/img_7.png',width:280 ,),
              Image.asset(imagePath,height: 415,),
              Text(title,style: context.appTextTheme.bodyLarge,),
              Text(subtitle,style: context.appTextTheme.bodyMedium,textAlign:TextAlign.center ,)
            ],
        ),
      ),
    );
  }
}
