import 'package:evently/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class AppLanguageProvider extends ChangeNotifier{

 String language='en';


 void changeLanguage(String newLanguage){

   if(newLanguage==language){

     return;
   }

   language=newLanguage;

   notifyListeners();



 }



}