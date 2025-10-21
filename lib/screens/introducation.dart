
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/utils/app_asset.dart';

import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import '../utils/app_color.dart';

import 'login.dart';


class IntroducationScreen extends StatelessWidget {
  const IntroducationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Expanded(
           flex: 2,
              child: Container(
                  color: Theme.of(context).scaffoldBackgroundColor,
                  child: Image.asset(AppAsset.mainTitle,)),
            ),
        Expanded(
          flex: 8,
          child: IntroductionScreen(
          
            globalBackgroundColor:Theme.of(context).scaffoldBackgroundColor ,
          
            pages: [
          
              PageViewModel(
          
                //backgroundImage:'assets/images/main_title.png',
                title: AppLocalizations.of(context)!.fir,
                body: AppLocalizations.of(context)!.sec,
                image: Image.asset(AppAsset.intro1L),
                decoration:  PageDecoration(
                  titleTextStyle: TextStyle(color:AppColor.primaryColorLight, fontSize: 20, fontWeight: FontWeight.bold),
                  bodyTextStyle: Theme.of(context).textTheme.headlineMedium!
                ),
          
              ),
              PageViewModel(
                title: AppLocalizations.of(context)!.third,
                body: AppLocalizations.of(context)!.fourth,
                image: Image.asset(AppAsset.intro2L),
                decoration:  PageDecoration(
                  titleTextStyle: TextStyle(color:AppColor.primaryColorLight, fontSize: 20, fontWeight: FontWeight.bold,),
                  bodyTextStyle: Theme.of(context).textTheme.headlineMedium!
                ),
              ),
              PageViewModel(
                title: AppLocalizations.of(context)!.fifth,
                body: AppLocalizations.of(context)!.sixth,
                image: Image.asset(AppAsset.intro3L),
                decoration:  PageDecoration(
                  titleTextStyle: TextStyle(color: AppColor.primaryColorLight, fontSize: 20, fontWeight: FontWeight.bold),
                  bodyTextStyle:Theme.of(context).textTheme.headlineMedium!
                ),
              ),
            ],
            onDone: () {
          
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => Login()),
              );
            },
            showSkipButton: false,
              showBackButton: true,
            showDoneButton: true,
            showNextButton: true,
          
            skip: const Text("Skip", style: TextStyle(color: Colors.amber)),
            next:  Container(
              
              decoration: BoxDecoration(
                borderRadius: BorderRadiusGeometry.circular(35),
                border: Border.all(color: AppColor.primaryColorLight,width: 2)
              ),
                child: Icon(Icons.arrow_forward, color: AppColor.primaryColorLight,size: 25,)),
            back: Container(


    decoration: BoxDecoration(
    borderRadius: BorderRadiusGeometry.circular(35),
    border: Border.all(color: AppColor.primaryColorLight,width: 2)
    ),
                child: Icon(Icons.arrow_back, color:AppColor.primaryColorLight,size: 25,)),
            done: Container(



            decoration: BoxDecoration(
    borderRadius: BorderRadiusGeometry.circular(35),
    border: Border.all(color: AppColor.primaryColorLight,width: 2)
    ),

                child: Icon(Icons.arrow_forward, color: AppColor.primaryColorLight,size: 25,)),
            dotsDecorator:  DotsDecorator(
              size: Size(10, 10),
              color: Colors.black,
              activeSize: Size(22, 10),
              activeColor: AppColor.primaryColorLight,
              activeShape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(25.0)),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

