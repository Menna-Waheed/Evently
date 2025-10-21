import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/provider/app_language_provider.dart';
import 'package:evently/utils/app_color.dart';
import 'package:evently/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LanguageBottomSheet extends StatelessWidget {
  const LanguageBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    var hight=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    var AppLanguage=Provider.of<AppLanguageProvider>(context);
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
              //todo change language to english
              AppLanguage.changeLanguage('en');
            },
            child:AppLanguage.language=='en'?getWidgetSelected(context, language: AppLocalizations.of(context)!.english)
             :getWidgetUnSelected(context, language:AppLocalizations.of(context)!.english)
          ),
          SizedBox(
            height: hight*0.02,
          ),
          InkWell(
            onTap: () {
              //todo change language to arabic
              AppLanguage.changeLanguage('ar');
            },
            child:AppLanguage.language=='ar'?getWidgetSelected(context, language: AppLocalizations.of(context)!.arabic)
        :getWidgetUnSelected(context, language:AppLocalizations.of(context)!.arabic)

          ) ],
      ),
    );

  }

   getWidgetSelected(context,{required language}){

    return  Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(language,
          style: AppStyle.bold20PrimaryLight,),
        Icon(Icons.check,color: AppColor.primaryColorLight,)
      ],
    );
  }

  getWidgetUnSelected(context,{required language}){

    return   Text(language, style: AppStyle.bold20black,);

  }
}
