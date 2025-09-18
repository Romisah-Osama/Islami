import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:route/Screens/tabs/hadeth_tab/Hadeth_Screen.dart';
import 'package:route/Screens/tabs/quran_tab/Quran_Screen.dart';
import 'package:route/Screens/tabs/sebha_tab/Sebha_Screen.dart';
import 'package:route/core/Theme/AppColors.dart';

import '../tabs/radio_tab/Radio_Screen.dart';
import '../tabs/time_tab/Time_Screen.dart';
import 'ActiveIcon.dart';

class Home extends StatefulWidget {
  static String route = 'Home';
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int currentIndex =0;
  List<Widget> tabs = [
    Quran_Screen(),
    Hadeth_Screen(),
    Sebha_Screen(),
    Radio_Screen(),
    Time_Screen(),
  ];
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      bottomNavigationBar:BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index){
          currentIndex = index;
          setState(() {});
        },
        type:BottomNavigationBarType.fixed,
          backgroundColor: AppColors.gold,
          selectedItemColor: AppColors.white,
          items: [
        BottomNavigationBarItem(
          icon: SvgPicture.asset('assets/icons/ic_quran.svg',width: 27,height: 27,),label: 'Quran',
            activeIcon: Activeicon(Imagepath: 'assets/icons/ic_quran.svg',)
        ),
        BottomNavigationBarItem(icon: SvgPicture.asset('assets/icons/ic_hadeth.svg'),label: 'Hadeth',
          activeIcon: Activeicon(Imagepath: 'assets/icons/ic_hadeth.svg',)
        ),
        BottomNavigationBarItem(icon: SvgPicture.asset('assets/icons/ic_sebha.svg'),label: 'Sebha',
          activeIcon: Activeicon(Imagepath: 'assets/icons/ic_sebha.svg',)
        ),
        BottomNavigationBarItem(icon: SvgPicture.asset('assets/icons/ic_radio.svg'),label: 'Radio',
          activeIcon: Activeicon(Imagepath: 'assets/icons/ic_radio.svg',)
        ),
        BottomNavigationBarItem(icon: SvgPicture.asset('assets/icons/ic_time.svg'),label: 'Time',
          activeIcon: Activeicon(Imagepath: 'assets/icons/ic_time.svg',)
        ),

      ]) ,
      body: tabs[currentIndex],
    );
  }
}
