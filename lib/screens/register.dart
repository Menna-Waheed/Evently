import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/model/user_model.dart';
import 'package:evently/utils/app_color.dart';
import 'package:evently/utils/app_route.dart';
import 'package:evently/utils/dialog_utils.dart';
import 'package:evently/utils/firebase_utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/user_provider.dart';
import '../utils/app_asset.dart';
import '../utils/app_style.dart';
import '../widget/custom_eleveted_bottom.dart';
import '../widget/custome_text_form_field.dart';

class Register extends StatefulWidget {
   Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final formKey=GlobalKey<FormState>();

  TextEditingController emailController=TextEditingController(text: 'menna@gmail.com');

  TextEditingController passwordController=TextEditingController(text: '123456');

   TextEditingController nameController=TextEditingController(text: 'menna');

   TextEditingController RepasswordController=TextEditingController(text: '123456');

  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Scaffold(
     appBar: AppBar(
       backgroundColor:Colors.transparent,
       title: Text(AppLocalizations.of(context)!.register,style: AppStyle.bold20PrimaryLight,),
       centerTitle: true,
       leading:Icon(Icons.arrow_back,color: AppColor.primaryColorLight,),
     ),
      body:Padding(
          padding:  EdgeInsets.symmetric(
              horizontal: width*0.05,
              vertical: height*0.03

          ),
          child: SingleChildScrollView(
            child: Column(

                children: [
                Image.asset(AppAsset.logo_login),
            SizedBox(height: height*0.04,),
            Form(
              key:formKey ,
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
              CustomeTextFormField(
                  boarderSideColor: Theme.of(context).cardColor,
              hintText: AppLocalizations.of(context)!.name,
              controller:  nameController,
              prefixIcon:Image.asset(AppAsset.name_Icon) ,
                validator: (text) {
                  if (text == null || text.trim().isEmpty) {
                    return 'please enter your name';
                  }

                  return null;
                }

            ),
            SizedBox(height: height*0.02,),

            CustomeTextFormField(
              boarderSideColor: Theme.of(context).cardColor,
              hintText: AppLocalizations.of(context)!.email,
              controller: emailController,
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
            SizedBox(height: height*0.02,),
            CustomeTextFormField(
              boarderSideColor: Theme.of(context).cardColor,
                      controller: passwordController,
                      hintText: AppLocalizations.of(context)!.password,
                      prefixIcon:Image.asset(AppAsset.password_Icon) ,
                      suffixIcon:Icon(Icons.visibility_off) ,
                      obscureText: true,
                      validator: (text){
                        if(text==null || text.isEmpty){

                          return 'please enter your password';
                        }
                        if(text.length<6){
                          return 'password should AtLeast 6 character ';
                        }
                        return null;
                      } ,

                    ),
            SizedBox(height: height*0.02,),
            CustomeTextFormField(
              boarderSideColor: Theme.of(context).cardColor,
              controller:RepasswordController,
              hintText: AppLocalizations.of(context)!.re_password,
              prefixIcon:Image.asset(AppAsset.password_Icon) ,
              suffixIcon:Icon(Icons.visibility_off) ,
              obscureText: true,
              validator: (text){
                if(text==null || text.isEmpty ){

                  return 'please enter your Re-Password';
                }
                if(text!=passwordController.text){
                  return 'Re-password does\'nt match Password ';
                }
                return null;
              } ,

            ),


            SizedBox(height: height*0.02,),
            CustomElevetedBottom(
                onPressed:createAccount,
                text:AppLocalizations.of(context)!.create_account),
            SizedBox(height: height*0.02,),
            Row(

              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('${AppLocalizations.of(context)!.already_have_account}?',
                  style:Theme.of(context).textTheme.headlineSmall),

                TextButton(

                    onPressed: (){
                      //todo navegate to login
                      Navigator.pop(context);
                    },
                    child:Text(
                        AppLocalizations.of(context)!.log_in,
                        style: AppStyle.bold16primary.copyWith(
                            decoration: TextDecoration.underline,
                            color: AppColor.primaryColorLight
                        )

                    )


                ),

              ],
            ),
         ] ),
      ),
    ]),
    ),
    ),

          );
  }

  void createAccount()async {
    if(formKey.currentState?.validate()==true){
      DialogUtils.showLoading(context: context, message: 'Waiting.......');
      try {
        final credential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: emailController.text,
          password: passwordController.text,
        );
        MyUser myUser= MyUser(id: credential.user?.uid??'', name:nameController.text , email: emailController.text);
        await FirebaseUtils.addUserToFirebase(myUser);

        var userProvider=Provider.of<UserProvider>(context,listen: false);
        userProvider.updateUser(myUser);

        DialogUtils.hidenLoading(context);

        DialogUtils.showMessage(context: context,
          message: 'Register successfully',title: 'Successfully',posActionName: 'ok',
            posAction: (){
             Navigator.of(context).pushNamedAndRemoveUntil(AppRoute.homeScreen, (route)=>false,);
            }
        );
      } on FirebaseAuthException catch (e) {
        if (e.code == 'weak-password') {
          DialogUtils.hidenLoading(context);

          DialogUtils.showMessage(context: context,
              message: 'The password provided is too weak.',title: 'Error',posActionName: 'ok',

          );

        } else if (e.code == 'email-already-in-use') {
          DialogUtils.hidenLoading(context);

          DialogUtils.showMessage(context: context,
              message: 'The account already exists for that email.',title: 'Error',posActionName: 'ok',

          );

        }
      } catch (e) {
        DialogUtils.hidenLoading(context);

        DialogUtils.showMessage(context: context,
            message: e.toString(),title: 'Error',posActionName: 'ok',

        );
      }


    }

  }
}

