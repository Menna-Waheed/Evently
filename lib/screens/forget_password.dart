import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/utils/app_asset.dart';
import 'package:evently/widget/custom_eleveted_bottom.dart';
import 'package:flutter/material.dart';

import '../widget/custome_text_form_field.dart';

class ForgetPassword extends StatelessWidget {
   ForgetPassword({super.key});
  TextEditingController emailControllerForgetPassword=TextEditingController();
  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Scaffold(


        appBar:AppBar(
          title: Text(AppLocalizations.of(context)!.forget_password),
        ),
         body: Padding(
           padding:  EdgeInsets.symmetric(
             horizontal: width*0.06
           ),
           child: Column(
             crossAxisAlignment: CrossAxisAlignment.stretch,
             children: [
               Image.asset(AppAsset.forget_password_image),
               SizedBox(height: height*0.02,),
               CustomeTextFormField(
                    boarderSideColor: Theme.of(context).cardColor,
                 hintText: AppLocalizations.of(context)!.email,
                 controller: emailControllerForgetPassword,
                 keyboardType: TextInputType.emailAddress,
                 prefixIcon:Image.asset(AppAsset.email_Icon) ,
                 validator: (text) {
                   if (text==null || text.trim().isEmpty){
                     return 'please enter your email';
                   }
                   final bool emailValid =
                   RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+")
                       .hasMatch(text);
                   if (!emailValid){
                     return 'please enter valid email';
                   }
                   return null;
                 },

               ),
               SizedBox(height: height*0.06,),

               CustomElevetedBottom(
                   onPressed: (){},
                   text:AppLocalizations.of(context)!.reset_password)

             ],
           ),
         ),
    );
  }
}
