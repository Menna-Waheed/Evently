import 'package:evently/utils/app_asset.dart';
import 'package:evently/utils/app_color.dart';
import 'package:evently/utils/app_style.dart';
import 'package:flutter/material.dart';

class AppTheme{

    static final  ThemeData  lightTheme=ThemeData(
      primaryColor: AppColor.primaryColorLight,
      scaffoldBackgroundColor:AppColor.bgLight,
      focusColor: AppColor.whiteColor,
      dividerColor: AppColor.whiteColor,
      cardColor: AppColor.grey,
      canvasColor: AppColor.grey,
        hoverColor:AppColor.black ,

      textTheme: TextTheme(
        titleMedium: AppStyle.mediam14white,
        titleLarge: AppStyle.bold14black,
        headlineLarge:AppStyle.bold20black,
            headlineMedium: AppStyle.mediam16black,
          titleSmall: AppStyle.mediam16primary,
          headlineSmall: AppStyle.mediam16black,
        labelMedium: AppStyle.bold16white,
        labelSmall: AppStyle.mediam16gray

      ),



         bottomNavigationBarTheme: BottomNavigationBarThemeData(
           selectedItemColor: AppColor.whiteColor,
           unselectedItemColor: AppColor.whiteColor
         ),

      appBarTheme: AppBarTheme(
        backgroundColor:Colors.transparent,
       titleTextStyle: AppStyle.bold16primary,
       centerTitle: true,
       iconTheme: IconThemeData(
         color: AppColor.primaryColorLight,
       )
      )


    ) ;



    static final  ThemeData  darkTheme=ThemeData(
      primaryColor: AppColor.primaryColorDark,
      scaffoldBackgroundColor:AppColor.primaryColorDark,
        focusColor: AppColor.primaryColorLight,
        dividerColor: AppColor.primaryColorDark,
        cardColor: AppColor.primaryColorLight,
        canvasColor: AppColor.whiteColor,
        hoverColor:AppColor.whiteColor ,
        appBarTheme: AppBarTheme(
            backgroundColor:Colors.transparent,
            titleTextStyle: AppStyle.bold20PrimaryLight,
            centerTitle: true,
            iconTheme: IconThemeData(
              color: AppColor.primaryColorLight,
            )
        ),

        textTheme: TextTheme(
            headlineLarge:AppStyle.bold20white,
            headlineMedium: AppStyle.mediam16white,
          titleSmall: AppStyle.mediam16white,
          titleLarge: AppStyle.bold14white,
          headlineSmall: AppStyle.mediam16white,
          labelMedium: AppStyle.bold16black,
            labelSmall: AppStyle.mediam16white
        ),


        bottomNavigationBarTheme: BottomNavigationBarThemeData(
            selectedItemColor: AppColor.whiteColor,
            unselectedItemColor: AppColor.whiteColor
        )

    ) ;
}