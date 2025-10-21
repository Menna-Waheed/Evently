import 'package:flutter/material.dart';

class AppThemeProvider extends ChangeNotifier{


  ThemeMode appTheme=ThemeMode.light;



  changeAppTheme(ThemeMode newAppTheme){
    if(appTheme==newAppTheme){
      return;
    }
    appTheme=newAppTheme;
    notifyListeners();

  }


}