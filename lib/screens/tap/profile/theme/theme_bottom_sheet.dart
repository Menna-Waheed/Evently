import 'package:evently/provider/app_theme_provider.dart';
import 'package:evently/utils/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../provider/app_language_provider.dart';
import '../../../../utils/app_color.dart';
import '../../../../utils/app_style.dart';

class ThemeBottomSheet extends StatelessWidget {
  const ThemeBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    var hight=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    var ThemeProvider=Provider.of<AppThemeProvider>(context);
    return Padding(
      padding:  EdgeInsets.symmetric(
          vertical:hight*0.02,
          horizontal: width*0.04


      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
              onTap: () {
                //todo change theme to dark
                ThemeProvider.changeAppTheme(ThemeMode.dark);

              },
              child:ThemeProvider.appTheme==ThemeMode.dark?getWidgetSelected(context, theme: AppLocalizations.of(context)!.dark )
                  :getWidgetUnSelected(context, theme:AppLocalizations.of(context)!.dark),
          ),
          SizedBox(
            height: hight*0.02,
          ),
          InkWell(
              onTap: () {
                //todo change theme to light
                ThemeProvider.changeAppTheme(ThemeMode.light);
              },
              child:ThemeProvider.appTheme==ThemeMode.light?getWidgetSelected(context, theme: AppLocalizations.of(context)!.light )
                  :getWidgetUnSelected(context, theme:AppLocalizations.of(context)!.light),

          ) ],
      ),
    );
  }

  getWidgetSelected(context,{required theme}){

    return  Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(theme,
          style: AppStyle.bold20PrimaryLight,),
        Icon(Icons.check,color: AppColor.primaryColorLight,)
      ],
    );
  }

  getWidgetUnSelected(context,{required theme}){

    return   Text(theme, style: AppStyle.bold20black,);

  }
}
