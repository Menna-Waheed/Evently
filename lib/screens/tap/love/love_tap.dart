import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/model/event_model.dart';
import 'package:evently/provider/firebase_provider.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:evently/utils/app_asset.dart';
import 'package:evently/utils/app_color.dart';
import 'package:evently/utils/app_style.dart';
import 'package:evently/widget/custome_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../home/widget/event_item.dart';

class LoveTap extends StatefulWidget {
   LoveTap({super.key});

  @override
  State<LoveTap> createState() => _LoveTapState();
}

class _LoveTapState extends State<LoveTap> {
  TextEditingController searchController=TextEditingController();

   late FirebaseProvider firebaseProvider;
    late UserProvider userProvider;
   @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) {
        firebaseProvider.getfavioritEevnt(userProvider.currentUser!.id);
      },
    );



  }
  @override
  Widget build(BuildContext context) {
    var hight=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    firebaseProvider=Provider.of<FirebaseProvider>(context);
    userProvider=Provider.of<UserProvider>(context);
    return SafeArea(
      child: Padding(
        padding:  EdgeInsets.symmetric(
          horizontal: width*0.04,
          vertical: hight*0.02
        ),
        child: Column(

          children: [

           CustomeTextFormField(
             controller: searchController,
             boarderSideColor:AppColor.primaryColorLight,
             hintText:AppLocalizations.of(context)!.search_for_event,
             hintStyle:AppStyle.bold14PrimaryLight,
             prefixIcon: Image.asset(AppAsset.search_Icon,),
           ),
            Expanded(
                child:firebaseProvider.faverioteEventList.isEmpty?
                    Center(child: Text(AppLocalizations.of(context)!.no_event_found,style: Theme.of(context).textTheme.headlineLarge,),)
                    :

                ListView.separated(
                    padding: EdgeInsets.only(
                        top: hight*0.02
                    ),
                    itemBuilder: (context, index) {

                      return EventItem(event: firebaseProvider.faverioteEventList[index]);
                    },
                    separatorBuilder:(context, index) =>  SizedBox(height: hight*0.01,),
                    itemCount: firebaseProvider.faverioteEventList.length)

            ),
          ],
        ),
      ),
    );
  }
}
