import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/provider/app_language_provider.dart';
import 'package:evently/provider/app_theme_provider.dart';
import 'package:evently/provider/firebase_provider.dart';
import 'package:evently/provider/user_provider.dart';
import 'package:evently/screens/add_event.dart';
import 'package:evently/screens/edit_screen.dart';
import 'package:evently/screens/forget_password.dart';
import 'package:evently/screens/home.dart';
import 'package:evently/screens/introducation.dart';
import 'package:evently/screens/login.dart';
import 'package:evently/screens/register.dart';
import 'package:evently/screens/setting.dart';
import 'package:evently/utils/app_route.dart';
import 'package:evently/utils/app_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'l10n/app_localizations.dart';

void main()async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  // await FirebaseFirestore.instance.disableNetwork();
  runApp(MultiProvider(

      providers: [
        ChangeNotifierProvider(create:  (context) => AppLanguageProvider()),
        ChangeNotifierProvider(create: (context) => AppThemeProvider(),),
        ChangeNotifierProvider(create: (context) => FirebaseProvider(),),
        ChangeNotifierProvider(create: (context) => UserProvider(),)

      ],
      child: MyApp()));
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    var themeProvider=Provider.of<AppThemeProvider>(context);

    var languageProvider=Provider.of<AppLanguageProvider>(context);

    return MaterialApp(

      debugShowCheckedModeBanner: false,
      initialRoute:AppRoute.settingScreen,
      routes:{
        AppRoute.homeScreen:(context)=>HomeScreen(),
        AppRoute.settingScreen:(context)=>SettingScreen(),
        AppRoute.introducationScreen:(context)=>IntroducationScreen(),
        AppRoute.loginScreen:(context)=>Login(),
        AppRoute.registerScreen:(context)=>Register(),
        AppRoute.forgetPasswordScreen:(context)=>ForgetPassword(),
        AppRoute.addEventdScreen:(context)=>AddEvent(),
         AppRoute.editEventdScreen:(context)=>EditScreen(),


      } ,


       locale: Locale(languageProvider.language),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,

      theme:AppTheme.lightTheme ,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.appTheme,


    );
  }
}
