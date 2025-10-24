import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/provider/firebase_provider.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:evently/screens/tap/home/widget/event_item.dart';
import 'package:evently/screens/tap/home/widget/event_name_item.dart';
import 'package:evently/utils/app_asset.dart';
import 'package:evently/utils/app_color.dart';
import 'package:evently/utils/app_route.dart';
import 'package:evently/utils/app_style.dart';
import 'package:evently/utils/firebase_utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../model/event_model.dart';
import '../../../provider/app_language_provider.dart';
import '../../../provider/app_theme_provider.dart';

class HomeTap extends StatefulWidget {
   HomeTap({super.key,});

  @override
  State<HomeTap> createState() => _HomeTapState();
}

class _HomeTapState extends State<HomeTap> {


  @override
  Widget build(BuildContext context) {
      // Event event=Event(title: event.title, description: description, eventName: eventName, eventImage: eventImage, eventDateTime: eventDateTime, eventTime: eventTime);
    var hight=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    var firebaseProvider=Provider.of<FirebaseProvider>(context);
    var userProvider=Provider.of<UserProvider>(context);
     var appThemeProvider=Provider.of<AppThemeProvider>(context);
     var appLanguageProvider=Provider.of<AppLanguageProvider>(context);
       Event? event;

    firebaseProvider.getEventNameList(context);

      if(firebaseProvider.eventList.isEmpty){
        firebaseProvider.getAllEvent(userProvider.currentUser!.id);
      }




    return Scaffold(


      appBar: AppBar(
        toolbarHeight: hight*0.1,
           automaticallyImplyLeading: false,
        backgroundColor: Theme.of(context).primaryColor,
        title: Padding(
          padding:  EdgeInsets.symmetric(
            horizontal:width*0.02,
          ),
          child: Row(

            children: [

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,


                children: [
                  SizedBox(height: hight*0.01,),
                  Text(AppLocalizations.of(context)!.welcome,style: AppStyle.mediam14white,),
                  Text(userProvider.currentUser!.name,style: AppStyle.bold24white,),


                ],
              ),

              Spacer(),



                   InkWell(
                     onTap: () {
                       appThemeProvider.appTheme==ThemeMode.light?
                       appThemeProvider.changeAppTheme(ThemeMode.dark):appThemeProvider.changeAppTheme(ThemeMode.light);
                       setState(() {

                       });
                     },
                     child: appThemeProvider.appTheme==ThemeMode.light?
                     Image.asset(
                      AppAsset.sun,color: AppColor.whiteColor,): Image.asset(
                       AppAsset.moon,color: AppColor.whiteColor,),
                   ),


              SizedBox(width: width*0.02,),
              InkWell(
                onTap: () {
                  appLanguageProvider.language=='en'?appLanguageProvider.changeLanguage('ar'):
                      appLanguageProvider.changeLanguage('en');
                  setState(() {

                  });
                },
                child: Container(
                  margin: EdgeInsets.only(

                    left: width*0.02
                  ),
                 padding: EdgeInsets.symmetric(
                   vertical: hight*0.01,
                   horizontal: width*0.02
                 ),
                  decoration: BoxDecoration(
                      color: AppColor.whiteColor,
                      borderRadius: BorderRadiusGeometry.circular(8)

                  ),
                  child:Text(appLanguageProvider.language,style: AppStyle.bold14PrimaryLight,),
                ),
              )





            ],
          ),
        )




      ),

      body: Column(

        children: [
          Container(
            height: hight*0.12,
            padding: EdgeInsets.symmetric(
              horizontal: width*0.04
            ),
            decoration:BoxDecoration(
              color: Theme.of(context).primaryColor,
              borderRadius: BorderRadiusGeometry.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30)
              ),

            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Image.asset(AppAsset.mapUnSelected,color: AppColor.whiteColor,),
                    SizedBox(width: width*0.02,),
                    Text('Cairo , Egypt',style: AppStyle.mediam14white,)
                  ],
                ),

                DefaultTabController(
                    length: firebaseProvider.eventNameList.length,
                    child: TabBar(
                      onTap: (index){
                       firebaseProvider.ChangeSelectedIndex(index,userProvider.currentUser!.id);
                      } ,
                      isScrollable: true,
                        labelPadding: EdgeInsets.zero,
                       dividerColor: Colors.transparent,
                      tabAlignment:TabAlignment.start ,
                        indicatorColor:Colors.transparent ,
                        tabs:firebaseProvider. eventNameList.map(
                           (eventName) =>EventNameItem(
                             borderColor: Theme.of(context).focusColor,
                             eventName: eventName,
                             isSelectedStyle: Theme.of(context).textTheme.titleSmall!,
                             isUnSelectedStyle:AppStyle.mediam16white ,
                             isSelectedColor: Theme.of(context).focusColor,
                             isSelected:firebaseProvider.selectedIndex==firebaseProvider.eventNameList.indexOf(eventName) ,) ,
                     ).toList(),
                    ),)
              ],
            )

          ),

          Expanded(
              child:firebaseProvider.filterEventList.isEmpty?
                  Center(
                    child: Text(
                      AppLocalizations.of(context)!.no_event_found,
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                  )
                  :
              
              ListView.separated(
                padding: EdgeInsets.only(
                  top: hight*0.02
                ),
                  itemBuilder: (context, index) {

                   return Padding(
                     padding: const EdgeInsets.symmetric(
                       horizontal: 15
                     ),
                     child: InkWell(
                       onTap: () {
                         Navigator.pushNamed(context, AppRoute.editEventdScreen,arguments:  event!.id);
                       },
                       child: EventItem(
                         event: firebaseProvider.filterEventList[index],
                       ),
                     ),
                   );
                  },
                  separatorBuilder:(context, index) =>  SizedBox(height: hight*0.01,),
                  itemCount: firebaseProvider.filterEventList.length)

          ),



        ],
      ),


    );

  }

  // getWidgetSelected(context,{required theme}){
  //
  //   return  Row(
  //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //     children: [
  //       Text(theme,
  //         style: AppStyle.bold20PrimaryLight,),
  //       Icon(Icons.check,color: AppColor.primaryColorLight,)
  //     ],
  //   );
  // }
  //
  // getWidgetUnSelected(context,{required theme}){
  //
  //   return   Text(theme, style: AppStyle.bold20black,);
  //
  // }
}
