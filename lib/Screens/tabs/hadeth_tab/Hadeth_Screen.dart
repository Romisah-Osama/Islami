import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:route/Screens/tabs/hadeth_tab/Hadeeth_Details/Hadeeth_Details.dart';
import '../../../core/Widget/Logo.dart';
import '../../../core/models/Hadeeth_Class.dart';
import 'Hadeeth_Card.dart';

class Hadeth_Screen extends StatefulWidget {
  const Hadeth_Screen({super.key});

  @override
  State<Hadeth_Screen> createState() => _Hadeth_ScreenState();
}

class _Hadeth_ScreenState extends State<Hadeth_Screen> {
  List<Hadeeth> hadeethList =[];
  List<String> hadeethContent =[];

  void readHadeeth() async{
    for(int i =1; i<=50;i++){
      String hadeth = await rootBundle.loadString('assets/Hadeeth/h$i.txt');
      hadeethContent = hadeth.trim().split('\n');
      hadeethList.add(Hadeeth(title: hadeethContent[0], body: hadeethContent[1], hadeethNum: i.toString()));
    }
    setState(() {
    });
  }
  @override
  Widget build(BuildContext context) {
    if(hadeethContent.isEmpty){
      readHadeeth();
    }
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage('assets/images/Hadeth Screen.png'),fit: BoxFit.fill)
      ),
      child: SafeArea(child: Column(
        children: [
          Logo(),
          Expanded(
            child: CarouselSlider(
              items: hadeethList.map((val) => InkWell(
                  onTap: (){
                    Navigator.pushNamed(context, HadeethDetails.route,arguments:val);
                  },
                  child: HadeethCard(hadeeth: val))).toList(),
              options: CarouselOptions(
                height: double.infinity,
                enlargeCenterPage: true
              ),),
          ),

          SizedBox(height: 20,)
        ],
      )),
    );
  }
}