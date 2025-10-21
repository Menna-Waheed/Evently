import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/screens/tap/home/home_tap.dart';
import 'package:evently/screens/tap/love/love_tap.dart';
import 'package:evently/screens/tap/map/map_tap.dart';
import 'package:evently/screens/tap/profile/profile_tap.dart';
import 'package:evently/utils/app_asset.dart';
import 'package:evently/utils/app_color.dart';
import 'package:evently/utils/app_route.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
   HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
     int selectedIndex=0;

     List<Widget> Tabs=[
       HomeTap(),
       MapTap(),
       LoveTap(),
       ProfileTap(),

     ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
          bottomNavigationBar:BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: Theme.of(context).primaryColor,
                 currentIndex:selectedIndex ,

              onTap: (index) {

              selectedIndex=index;
              setState(() {

              });
              },

              items: [

                buildBottomNavegationBar(iconNameSelected:
                AppAsset.homeSelected,
                    label:AppLocalizations.of(context)!.home,
                    iconNameUnselected: AppAsset.homeUnSelected,
                    index: 0,

                ),

                buildBottomNavegationBar(iconNameSelected:
                AppAsset.mapSelected,
                    label:AppLocalizations.of(context)!.map,
                    iconNameUnselected: AppAsset.mapUnSelected,
                    index: 1),

                buildBottomNavegationBar(iconNameSelected:
                AppAsset.heartSelected,
                    label:AppLocalizations.of(context)!.favorite,
                    iconNameUnselected: AppAsset.heartUnSelected,
                    index: 2),

                buildBottomNavegationBar(iconNameSelected:
                AppAsset.prpfileSelected,
                    label:AppLocalizations.of(context)!.profile,
                    iconNameUnselected: AppAsset.profileUnSelected,
                    index: 3),





              ]

          ) ,

      floatingActionButton: FloatingActionButton(
        onPressed: (){
          // todo add new event
          Navigator.of(context).pushNamed(AppRoute.addEventdScreen);
        },
      child: Icon(Icons.add,color: AppColor.whiteColor,size: 30,),
        backgroundColor: Theme.of(context).primaryColor,
           shape: StadiumBorder(side: BorderSide(width: 6,color: AppColor.whiteColor)),

      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
       body: Tabs[selectedIndex],




      // ProfileTap(),

    );
  }

  BottomNavigationBarItem buildBottomNavegationBar({
    required iconNameSelected ,
    required String label,
  required String iconNameUnselected,
    required int index

  }){

    return BottomNavigationBarItem(
        icon:index==selectedIndex


            ?ImageIcon(AssetImage(iconNameSelected)):ImageIcon(AssetImage(iconNameUnselected)),label:label,


    );

  }
}


// appBar: AppBar(
//   backgroundColor: AppColor.primaryColorLight,
//   title: Text(AppLocalizations.of(context)!.language),
// ),