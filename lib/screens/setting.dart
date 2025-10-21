import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/provider/app_language_provider.dart';
import 'package:evently/provider/app_theme_provider.dart';
import 'package:evently/utils/app_asset.dart';
import 'package:evently/utils/app_color.dart';
import 'package:evently/utils/app_route.dart';
import 'package:evently/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:toggle_switch/toggle_switch.dart';

class SettingScreen extends StatefulWidget {
   SettingScreen({super.key,});

  @override
  State<SettingScreen> createState() => _SettingScreenState();

}
int? selectedIcon=0;
int? selectedTheme=0;

class _SettingScreenState extends State<SettingScreen> {
  @override
  Widget build(BuildContext context) {

    var hight=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    var languageProvider=Provider.of<AppLanguageProvider>(context);
    var themeProvider=Provider.of<AppThemeProvider>(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: hight*0.04,
            horizontal: width*0.05
          ),
          child: Column(
               crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisAlignment: MainAxisAlignment.center,


            children: [
              Image.asset(AppAsset.mainTitle,),

              Image.asset(AppAsset.settingImage,),

              Text(AppLocalizations.of(context)!.personalize,style: AppStyle.bold20PrimaryLight,),
              Text(AppLocalizations.of(context)!.choose,style: TextTheme.of(context).headlineMedium,),

              SizedBox(height: hight*0.02,),
              Row(

                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Text(AppLocalizations.of(context)!.language,style: AppStyle.bold20PrimaryLight,),
                  ToggleSwitch(



                    minWidth: 70.0,
                    cornerRadius: 35,
                    activeBgColor: [AppColor.primaryColorLight],
                    inactiveBgColor: AppColor.bgLight,
                    activeFgColor: AppColor.primaryColorLight,
                    inactiveFgColor:AppColor.bgLight,
                    borderColor: [AppColor.primaryColorLight,AppColor.primaryColorLight],
                    borderWidth: 2,
                    radiusStyle: true,

                    initialLabelIndex:selectedIcon ,
                    totalSwitches: 2,

                    customWidgets: [
                      Image.asset(AppAsset.lrIcon),
                      Image.asset(AppAsset.egIcon),


                    ],

                    onToggle: (index) {



                      if(index==0){

                        languageProvider.changeLanguage('en');



                      }
                      if(index==1){


                        languageProvider.changeLanguage('ar');





                      }
                     setState(() {
                       selectedIcon=index;
                     });
                    },
                  ),
                ],
              ),

              SizedBox(height: hight*0.02,),
              Row(

                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Text(AppLocalizations.of(context)!.theme,style: AppStyle.bold20PrimaryLight,),
                  ToggleSwitch(



                    minWidth: 70.0,
                    cornerRadius: 35,
                    activeBgColor: [AppColor.primaryColorLight],
                    inactiveBgColor: AppColor.bgLight,
                    activeFgColor: AppColor.primaryColorLight,
                    inactiveFgColor:AppColor.bgLight,
                    borderColor: [AppColor.primaryColorLight,AppColor.primaryColorLight],
                    borderWidth: 2,
                    radiusStyle: true,

                    initialLabelIndex:selectedTheme ,
                    totalSwitches: 2,
                    customWidgets: [
                      Image.asset(AppAsset.sun),
                      Image.asset(AppAsset.moon),


                    ],

                    onToggle: (index) {
                      // print('switched to: $index');
                      if(index==0){
                       themeProvider.changeAppTheme(ThemeMode.light);

                      }
                      if(index==1){
                        themeProvider.changeAppTheme(ThemeMode.dark);

                      }

                      setState(() {
                        selectedTheme=index;
                      });
                    },
                  ),
                ],
              ),
               Spacer(),
              ElevatedButton(
                  onPressed: (){
                    //todo Navegait to onboardingScrren
                    Navigator.of(context).pushNamed(AppRoute.introducationScreen);
                  },
                  child: Text(AppLocalizations.of(context)!.lets,style: AppStyle.Nomal20white,),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primaryColorLight,
                  padding: EdgeInsets.symmetric(
                    horizontal: width*0.02,
                    vertical: hight*0.02

                  ),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16))

                ),

              )

            ],
          ),
        ),
      ),

    );
  }
}
