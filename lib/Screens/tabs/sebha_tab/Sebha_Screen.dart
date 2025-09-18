import 'dart:math';
import 'package:flutter/material.dart';
import 'package:route/core/Const/Tasbeeh_List.dart';
import 'package:route/core/Extension/Extension.dart';
import 'package:route/core/Widget/Logo.dart';

class Sebha_Screen extends StatefulWidget {
  const Sebha_Screen({super.key});

  @override
  State<Sebha_Screen> createState() => _Sebha_ScreenState();
}

class _Sebha_ScreenState extends State<Sebha_Screen> {
  int counter = 0;
  int zekrIndex = 0;
  double rotationAngle = 0;

  void incrementTasbeeh() {
    setState(() {
      counter++;
      rotationAngle += pi / 12;
      if (counter > 33) {
        counter = 1;
        zekrIndex = (zekrIndex + 1) % tasbeehList.length;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/img_15.png'),
            fit: BoxFit.fill,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 25),
          child: Column(
            children: [
              const Logo(),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Text(
                  'سَبِّحِ اسْمَ رَبِّكَ الأعلى',
                  textDirection: TextDirection.rtl,
                  style: context.appTextTheme.titleLarge,
                ),
              ),
              Expanded(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Transform.translate(
                      offset: Offset(0, -20),
                      child: AnimatedRotation(
                        turns: rotationAngle / (2 * pi),
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        alignment: const Alignment(0, 0.2),
                        child: Image.asset(
                          'assets/images/img_17.png',
                          width: 379,
                          height: 460,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(height: 50),
                        SizedBox(
                          width: 230,
                          child: Text(
                            maxLines: 5,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.center,
                            tasbeehList[zekrIndex].zekr,
                            textDirection: TextDirection.rtl,
                            style: context.appTextTheme.titleLarge,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          '$counter',
                          style: context.appTextTheme.titleLarge,
                        ),
                      ],
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: InkWell(
                        onTap: incrementTasbeeh,
                        borderRadius: BorderRadius.circular(360),
                        child: Container(
                          width: 379,
                          height: 379,
                          color: Colors.transparent,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
