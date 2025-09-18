import 'package:flutter/material.dart';
import 'package:route/Screens/tabs/quran_tab/Sura_Details/Sura_Details_Screen.dart';
import 'package:route/core/models/Suras_Class.dart';
import 'package:route/core/Extension/Extension.dart';
import 'package:route/core/InitApp.dart';
import 'package:route/core/Theme/AppColors.dart';
import '../../../core/Const/Suras_List.dart';
import '../../../core/Widget/Logo.dart';
import '../../../core/caching/Chaching_Keys.dart';
import 'MostRecently/MostRecentlySuraCard.dart';
import 'SuraList.dart';
import 'SuraSearchField.dart';

class Quran_Screen extends StatefulWidget {
  Quran_Screen({super.key});

  @override
  State<Quran_Screen> createState() => _Quran_ScreenState();
}

class _Quran_ScreenState extends State<Quran_Screen> {
  TextEditingController search = TextEditingController();
  List<Sura> Quran = [];
  List<Sura> Searched = [];
  List<int> mostResentlySura = [];
  @override
  void initState() {
    super.initState();
    ReadQuran();
    Searched = Quran;
    search.addListener((){
      if(search.text.isEmpty){
        Searched = Quran;
      }
      else{
        Searched = Quran.where(
                (sura) =>
            sura.arabicQuranSuras.trim().toLowerCase().contains(
              search.text.trim().toLowerCase(),
            ) || sura.englishQuranSuras.trim().toLowerCase().contains(
              search.text.trim().toLowerCase(),
            )
        ).toList();
      }
      setState(() {

      });
    });
    getRecent();

  }
  @override
  void dispose() {
    super.dispose();
    search.dispose();
  }
  void ReadQuran(){
    for(int i = 0;i<arabicQuranSuras.length;i++){
      Quran.add(Sura(id: i+1, arabicQuranSuras: arabicQuranSuras[i], englishQuranSuras: englishQuranSuras[i], AyaNumber: AyaNumber[i]));
    }
  }
  getRecent(){
    mostResentlySura = InitApp.sharedPreferences.getStringList(ChachingKeys.getRecent)?.map((index) => int.parse(index)).toList() ?? [];
  }
  @override
  Widget build(BuildContext context) {
    return  Container(
        padding: EdgeInsets.symmetric(horizontal: 20),
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage('assets/images/img_8.png'),fit: BoxFit.fill),
        ),
        child: SafeArea(
          child: Form(
            child: Column(
              children: [
                Logo(),
                SuraSearchField(controller: search,),
                SizedBox(height: 20,),
                if(mostResentlySura.isNotEmpty)...[
                  Align(
                      alignment: Alignment.bottomLeft,
                      child: Text('Most Recently',style:context.appTextTheme.bodySmall?.copyWith(color: AppColors.off_white),)),
                  SizedBox(
                    height: 150,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (context,index) => InkWell(
                          onTap: (){
                            Navigator.pushNamed(context, SuraDetailsScreen.route,arguments: Quran[mostResentlySura[index]]);
                          },
                          child: Mostrecentlysuracard(sura: Quran[mostResentlySura[index]],)),
                      separatorBuilder: (context,index) => SizedBox(width: 10,) ,
                      itemCount:mostResentlySura.length,
                    ),
                  ),
                  SizedBox(height: 10,),
                ],
                Align(
                    alignment: Alignment.bottomLeft,
                    child: Text('Suras List',style:context.appTextTheme.bodySmall?.copyWith(color: AppColors.off_white),)),
                SizedBox(height: 10,),
                Expanded(
                  child: ListView.separated(
                      separatorBuilder: (context, index) => Divider(indent: 24,endIndent: 24,height: 20,),
                      itemCount: Searched.length,

                      itemBuilder: (context, index) => InkWell(
                          onTap: () async{
                            await Navigator.pushNamed(context, SuraDetailsScreen.route,arguments: Searched[index] );
                            if(!mostResentlySura.contains(index)){
                              mostResentlySura.add(index);
                              var StringIndex = mostResentlySura.map((index) => index.toString()).toList();
                              InitApp.sharedPreferences.setStringList(ChachingKeys.getRecent,StringIndex);
                            }
                            setState(() {

                            });
                          },
                          child: Suralist(sura: Searched[index],))
                  ),
                ),
              ],
            ),
          ),
        ),
    );

  }
}
