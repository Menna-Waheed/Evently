import 'package:evently/model/event_model.dart';
import 'package:evently/provider/firebase_provider.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:evently/utils/app_asset.dart';
import 'package:evently/utils/app_color.dart';
import 'package:evently/utils/app_style.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class EventItem extends StatelessWidget {
  EventItem({super.key,required this.event});
   Event event;
  @override
  Widget build(BuildContext context) {
    var hight=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    var faveroiteProvider=Provider.of<FirebaseProvider>(context);
    var userProvider=Provider.of<UserProvider>(context);
    return Container(
      height: hight*0.25,

      decoration: BoxDecoration(
        borderRadius: BorderRadiusGeometry.circular(16),
        border: Border.all(
          width: 2,
          color: AppColor.primaryColorLight
        ),
         image: DecorationImage(image: AssetImage(event.eventImage),fit: BoxFit.fill,)
      ),
         child: Padding(
           padding:  EdgeInsets.symmetric(
             horizontal: width*0.02,
             vertical: hight*0.01
           ),
           child: Column(
             mainAxisAlignment: MainAxisAlignment.spaceBetween,
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               Container(
                 padding: EdgeInsets.symmetric(
                   horizontal: width*0.02,

                 ),
                 decoration: BoxDecoration(
                   borderRadius: BorderRadiusGeometry.circular(8),
                   color: Theme.of(context).dividerColor
                 ),

                 child: Column(

                   children: [
                     Text(event.eventDateTime.day.toString(),style: AppStyle.bold20PrimaryLight,),
                     Text(DateFormat('MMM').format(event.eventDateTime),style: AppStyle.bold14PrimaryLight,),
                   ],
                 ),
               ),

               Container(
                 padding: EdgeInsets.symmetric(
                   horizontal: width*0.02,
                   vertical: hight*0.01

                 ),
                 decoration: BoxDecoration(
                     borderRadius: BorderRadiusGeometry.circular(8),
                     color: Theme.of(context).dividerColor
                 ),

                 child: Row(
                    //crossAxisAlignment: CrossAxisAlignment.stretch,
                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                   children: [
                     Expanded(child: Text(event.title,style:Theme.of(context).textTheme.titleLarge,)),

                     InkWell(
                       onTap: () {
                         faveroiteProvider.updateFaveroiteTab(event,userProvider.currentUser!.id);
                       },

                         child:event.eventFavorite==true?
                         ImageIcon(AssetImage(AppAsset.heartSelected),
                           color: AppColor.primaryColorLight,
                         )
                         :
                         ImageIcon(AssetImage(AppAsset.heartUnSelected),
                           color: AppColor.primaryColorLight,
                         ))
                   ],
                 ),
               ),


             ],
           ),
         ),
    );
  }
}
