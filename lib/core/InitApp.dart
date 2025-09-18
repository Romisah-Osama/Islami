import 'package:route/core/caching/Chaching_Keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class InitApp{
  static late SharedPreferences sharedPreferences;
  static Future<void> initApp() async{
    sharedPreferences = await SharedPreferences.getInstance();
  }
  static bool getOnboardingSeen(){
    return sharedPreferences.getBool(ChachingKeys.onboardingSeen)?? false;
  }
  static Future<void> setOnboardingSeen()async{
   await sharedPreferences.setBool(ChachingKeys.onboardingSeen, true);
  }
}