import 'package:flutter/material.dart';
import 'package:route/Screens/Intro_Screen/onBoarding.dart';
import 'package:route/core/InitApp.dart';

import 'Home/Home.dart';

class Splash extends StatefulWidget {
  static String route = 'Splash';
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 3),(){
      bool seen = InitApp.getOnboardingSeen();
      if(seen)
      Navigator.pushReplacementNamed(context, Home.route);
      else{
        Navigator.pushReplacementNamed(context, onBoarding.route);

      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Spacer(),
          SizedBox(height: 60,),
          Image.asset('assets/images/img.png'),
          Spacer(),
          Image.asset('assets/images/img_1.png',width: 244,height:108 ,),
          SizedBox(height: 32,)
        ],
      ),
    );
  }
}
