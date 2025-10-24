import 'package:evently/l10n/app_localizations.dart';
import 'package:evently/provider/firebase_provider.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:evently/utils/app_asset.dart';
import 'package:evently/utils/app_color.dart';
import 'package:evently/utils/app_route.dart';
import 'package:evently/utils/app_style.dart';
import 'package:evently/utils/dialog_utils.dart';
import 'package:evently/utils/firebase_utils.dart';
import 'package:evently/widget/custom_eleveted_bottom.dart';
import 'package:evently/widget/custome_text_form_field.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:toggle_switch/toggle_switch.dart';

import '../provider/app_language_provider.dart';

class Login extends StatefulWidget {
   Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final formKey=GlobalKey<FormState>();
  TextEditingController emailController=TextEditingController(text: 'menna@gmail.com');
  TextEditingController passwordController=TextEditingController(text: '123456');
  int? selectedIcon=0;
  int? selectedTheme=0;
  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    var  languageProvider=Provider.of<AppLanguageProvider>(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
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
                      SizedBox(height: height*0.01,),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(

                            onPressed: (){
                              //todo navegate to forget password

                               Navigator.of(context).pushNamed(AppRoute.forgetPasswordScreen);
                            },
                            child:Text(
                              '${AppLocalizations.of(context)!.forget_password}?',
                            style: AppStyle.bold16primary.copyWith(
                              decoration: TextDecoration.underline,
                              color: AppColor.primaryColorLight
                            )

                            )


                        ),
                      ),
                      SizedBox(height: height*0.02,),
                     CustomElevetedBottom(
                         onPressed: login,
                         text:AppLocalizations.of(context)!.log_in),
                      SizedBox(height: height*0.02,),
                      Row(

                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('${AppLocalizations.of(context)!.do_not_have_account}?',
                            style: Theme.of(context).textTheme.headlineSmall),

                          TextButton(

                              onPressed: (){
                                //todo navegate to register
                                Navigator.of(context).pushNamed(AppRoute.registerScreen);
                              },
                              child:Text(
                                  AppLocalizations.of(context)!.create_account,
                                  style: AppStyle.bold16primary.copyWith(
                                      decoration: TextDecoration.underline,
                                      color: AppColor.primaryColorLight
                                  )

                              )


                          ),

                        ],
                      ),
                      SizedBox(height: height*0.02,),
                      Row(
                        children: [
                          Expanded(
                              child: Divider(
                                color: AppColor.primaryColorLight,
                                thickness: 2,
                                indent: width*0.02,
                                endIndent: width*0.02,
                              )
                          ),
                          Text(AppLocalizations.of(context)!.or,style: AppStyle.mediam16primary,),
                          Expanded(
                              child: Divider(
                                color: AppColor.primaryColorLight,
                                thickness: 2,
                                indent: width*0.02,
                                endIndent: width*0.02,
                              )
                          ),
                        ],
                      ),
                      SizedBox(height: height*0.02,),
                      CustomElevetedBottom(
                          onPressed: (){
                            //todo login with google

                          },

                        backgroundColor: Colors.transparent,

                        borderSideColor: AppColor.primaryColorLight,
                        hasIcon: true,


                        chiledIconWeddgit: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                      Image.asset(AppAsset.google_Icon),
                            Text(
                              AppLocalizations.of(context)!.log_in_with_google,
                            style:AppStyle.mediam20primary,
                            )


                          ],
                        ),


                      ),
                      SizedBox(height: height*0.02,),




                        ],
                      )






                ),


                SizedBox(height: height*0.04,),
                ToggleSwitch(



                  minWidth: 70.0,
                  cornerRadius: 35,
                  activeBgColor: [AppColor.primaryColorLight],
                  inactiveBgColor: AppColor.bgLight,
                  activeFgColor: AppColor.primaryColorLight,
                  inactiveFgColor:AppColor.bgLight,
                  borderColor: [AppColor.primaryColorLight,AppColor.primaryColorLight],
                  borderWidth: 2,
                  radiusStyle: true,

                  initialLabelIndex:selectedIcon ,
                  totalSwitches: 2,

                  customWidgets: [
                    Image.asset(AppAsset.lrIcon),
                    Image.asset(AppAsset.egIcon),


                  ],

                  onToggle: (index) {



                    if(index==0){

                      languageProvider.changeLanguage('en');



                    }
                    if(index==1){


                      languageProvider.changeLanguage('ar');





                    }
                    setState(() {
                      selectedIcon=index;
                    });
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void login()async{
    if(formKey.currentState?.validate()==true){
      DialogUtils.showLoading(context: context, message: 'Loading......');
      try {
        final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
            email: emailController.text,
            password: passwordController.text
        );
      var user=  await FirebaseUtils.readuserFromFirebase(credential.user?.uid??'');
        if(user==null){
          return;
        }

        var userProvider=Provider.of<UserProvider>(context,listen: false);
        userProvider.updateUser(user);
        var userEventProvider=Provider.of<FirebaseProvider>(context,listen: false);
        userEventProvider.ChangeSelectedIndex(0, userProvider.currentUser!.id);
        userEventProvider.getfavioritEevnt(userProvider.currentUser!.id);
        DialogUtils.hidenLoading(context);

        DialogUtils.showMessage(context: context,
            message: 'login successfully',title: 'Successfully',posActionName: 'ok',
            posAction: (){
              Navigator.of(context).pushReplacementNamed(AppRoute.homeScreen);
            }
        );
      } on FirebaseAuthException catch (e) {
        if (e.code == 'user-not-found') {
          DialogUtils.hidenLoading(context);

          DialogUtils.showMessage(context: context,
              message: 'No user found for that email.',title: 'Error',posActionName: 'ok',

          );
        }
      }catch(e){
        DialogUtils.hidenLoading(context);

        DialogUtils.showMessage(context: context,
            message: e.toString(),title: 'Error',posActionName: 'ok',

        );
      }

    }
  }
}
