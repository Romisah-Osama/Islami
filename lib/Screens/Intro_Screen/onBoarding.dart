import 'package:flutter/material.dart';
import 'package:route/Screens/Home/Home.dart';
import 'package:route/core/Extension/Extension.dart';
import 'package:route/core/InitApp.dart';
import 'package:route/core/Theme/AppColors.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import 'PageData.dart';

class onBoarding extends StatefulWidget {
  static String route = 'onBoarding';
  const onBoarding({super.key});

  @override
  State<onBoarding> createState() => _onBoardingState();
}

class _onBoardingState extends State<onBoarding> {
  @override
  final controller = PageController();
  bool isLastPage = false;
  bool isFirstPage = true;
  Widget build(BuildContext context) {
    return Scaffold(
        body: Container(
          padding: EdgeInsets.only(bottom: 50),
          child: PageView(
            controller: controller,
            onPageChanged: (index) {
             index == 0 ? isFirstPage = true : isFirstPage = false;
             index == 4 ? isLastPage = true : isLastPage = false;
              setState(() {});
            },
            children: [
              Pagedata(
                imagePath: 'assets/images/img_2.png',
                title: 'Welcome To Islmi App',
                subtitle: '',
              ),
              Pagedata(
                imagePath: 'assets/images/img_3.png',
                title: 'Welcome To Islami',
                subtitle: 'We Are Very Excited To Have You In Our Community',
              ),
              Pagedata(
                imagePath: 'assets/images/img_4.png',
                title: 'Reading the Quran',
                subtitle: 'Read, and your Lord is the Most Generous',
              ),
              Pagedata(
                imagePath: 'assets/images/img_5.png',
                title: 'Bearish',
                subtitle: 'Praise the name of your Lord, the Most High',
              ),
              Pagedata(
                imagePath: 'assets/images/img_6.png',
                title: 'Holy Quran Radio',
                subtitle: 'You can listen to the Holy Quran Radio through the application for free and easily',
              ),
            ],
          ),
        ),
        bottomSheet:
        Container(
          margin: EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: AppColors.black,
                ),
                height: 70,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    isFirstPage ? SizedBox(width: 90,) :
                    TextButton(
                      style: TextButton.styleFrom(
                          overlayColor: AppColors.gray
                      ),
                        onPressed: () => controller.previousPage(
                          duration: Duration(milliseconds: 100),
                          curve: Curves.easeInOut
                        ),
                        child: Text('Back',style: context.appTextTheme.bodySmall),),
                    Center(
                      child: SmoothPageIndicator(
                        controller: controller,
                        count: 5,
                        effect: ExpandingDotsEffect(
                            activeDotColor: AppColors.gold,
                            dotColor: AppColors.gray,
                            dotHeight:7 ,
                            dotWidth: 7,
                        ),
                        onDotClicked: (index) => controller.animateToPage(index,
                            duration: Duration(milliseconds: 200),
                            curve: Curves.bounceInOut),
                      ),
                    ),
                    TextButton(
                      style: TextButton.styleFrom(
                        overlayColor: AppColors.gray
                      ),
                        onPressed: () {

                          if(isLastPage){
                            InitApp.setOnboardingSeen();
                            Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => Home()));
                        } else{
                          controller.nextPage(
                          duration: Duration(milliseconds: 100),
                          curve: Curves.easeInOut);
                          }
                          } ,
                        child: Text('Next',style: context.appTextTheme.bodySmall)),
                  ],
                ),
              ));
  }
}
