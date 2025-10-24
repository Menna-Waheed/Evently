import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:evently/screens/tap/profile/language/language_bottom_sheet.dart';
import 'package:evently/screens/tap/profile/theme/theme_bottom_sheet.dart';
import 'package:evently/utils/app_asset.dart';
import 'package:evently/utils/app_color.dart';
import 'package:evently/utils/app_route.dart';
import 'package:evently/utils/app_style.dart';
import 'package:evently/utils/app_theme.dart';
import 'package:evently/widget/custom_eleveted_bottom.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../provider/app_language_provider.dart';
import '../../../provider/app_theme_provider.dart';

class ProfileTap extends StatelessWidget {
  const ProfileTap({super.key});

  @override
  Widget build(BuildContext context) {

    var hight=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    var AppLanguage=Provider.of<AppLanguageProvider>(context);
    var themeProvider=Provider.of<AppThemeProvider>(context);
     var userProvider=Provider.of<UserProvider>(context);
    return Scaffold(

      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: hight*0.18,
        title: Row(
          children: [
            Image.asset(AppAsset.routeImage),
            SizedBox(width: width*0.04,),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(userProvider.currentUser!.name,style: AppStyle.bold24white,),
                Text(userProvider.currentUser!.email,style: AppStyle.mediam16white,
                // softWrap: true,
                // overflow: TextOverflow.visible,
                // maxLines: 2,),
                ),
              ],
            )
          ],
        ),

        backgroundColor: AppColor.primaryColorLight,
        shape: RoundedRectangleBorder(borderRadius:BorderRadiusGeometry.only(
          bottomLeft: Radius.circular(60)
        )),


      ),
      body: Padding(

        padding: EdgeInsets.symmetric(
            vertical: hight*0.04,
            horizontal: width*0.04
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(AppLocalizations.of(context)!.language,
            style: TextTheme.of(context).headlineLarge
            ),

            InkWell(
              onTap:() {
                ShowBottomSheet(context);
              },
              child: Container(
                margin: EdgeInsets.symmetric(
                  vertical: hight*0.02
                ),
                padding: EdgeInsets.symmetric(
                  vertical: hight*0.02,
                  horizontal: width*0.04
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadiusGeometry.circular(16),
                  border: Border.all(
                    color: AppColor.primaryColorLight,
                    width: 2,

                  )
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(AppLanguage.language=='en'?AppLocalizations.of(context)!.english
                      :AppLocalizations.of(context)!.arabic,
                    style: AppStyle.bold20PrimaryLight,
                    ),
                    Icon(Icons.arrow_drop_down,
                    size: 30,
                    color: AppColor.primaryColorLight,)
                  ],
                ),
              ),
            ),

            Text(AppLocalizations.of(context)!.theme,
                style: TextTheme.of(context).headlineLarge
            ),

            InkWell(
              onTap: () {
                ShowBottomSheetTheme(context);
              },
              child: Container(
                margin: EdgeInsets.symmetric(
                    vertical: hight*0.02
                ),
                padding: EdgeInsets.symmetric(
                    vertical: hight*0.02,
                    horizontal: width*0.04
                ),
                decoration: BoxDecoration(
                    borderRadius: BorderRadiusGeometry.circular(16),
                    border: Border.all(
                      color: AppColor.primaryColorLight,
                      width: 2,

                    )
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(themeProvider.appTheme==ThemeMode.dark?
                      AppLocalizations.of(context)!.dark:AppLocalizations.of(context)!.light,
                      style: AppStyle.bold20PrimaryLight,
                    ),
                    Icon(Icons.arrow_drop_down,
                      color: AppColor.primaryColorLight,
                    size: 30,)
                  ],
                ),
              ),
            ),
            Spacer(),
            CustomElevetedBottom(
                onPressed: (){
                  //todo logout
                  Navigator.of(context).pushNamedAndRemoveUntil(AppRoute.loginScreen, (route) => false,);
                },

              chiledIconWeddgit:
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsetsDirectional.only(
                      start: width*0.04
                    ),
                    child: Image.asset(AppAsset.exitIcon),
                  ),
                  SizedBox(width: width*0.02,),
                  Text(AppLocalizations.of(context)!.logout,style: AppStyle.Nomal20white,)
                ],
              ),




            hasIcon: true,
            backgroundColor: AppColor.red,
            )

          ],
        ),
      )
    );
  }

  void ShowBottomSheet(context) {

    showModalBottomSheet(
        context: context,
        builder: (context) => LanguageBottomSheet()
        );

  }

  void ShowBottomSheetTheme(context){
   showModalBottomSheet(
       context: context,
       builder: (context) => ThemeBottomSheet(),);
  }
}

