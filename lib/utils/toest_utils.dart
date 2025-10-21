import 'dart:ui';

import 'package:fluttertoast/fluttertoast.dart';

class ToestUtils{


 static Future<bool?> showToestMessage({required  String message,required Color backgrond,required Color textColor}){

   return Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.CENTER,
        timeInSecForIosWeb: 1,
        backgroundColor:backgrond ,
        textColor:textColor,
        fontSize: 16.0
    );



  }


}