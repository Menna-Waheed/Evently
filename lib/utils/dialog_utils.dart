

import 'package:evently/utils/app_color.dart';
import 'package:evently/utils/app_style.dart';
import 'package:flutter/material.dart';

class DialogUtils{

  //todo show loading
  static void showLoading({required BuildContext context,required String message}){
    showDialog(context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          content: Row(
            children: [
              CircularProgressIndicator(color: AppColor.primaryColorLight,),
              SizedBox(width: 10,),
              Text(message ,style: AppStyle.mediam16black,),
            ],
          ),
        ),);

  }

  //todo hiden loading
  static void hidenLoading(BuildContext context){
    Navigator.pop(context);

  }


  //todo show message

static void showMessage({
  required BuildContext context,
  required String message,
  String?title ,
   String?posActionName,
  String?negActionName,
  Function ?posAction,
  Function ?negAction,

}){
  List<Widget>?action=[];
  if(posActionName !=null){

    action.add(TextButton(onPressed:(){

      Navigator.pop(context);
          posAction?.call();
    }, child: Text(posActionName,style: AppStyle.mediam20primary,)));
  }

  if(negActionName !=null){
    action.add(TextButton(onPressed: (){
      Navigator.pop(context);
      negAction?.call();
    },child: Text(negActionName,style: AppStyle.mediam20primary,)));
  }
    showDialog(context: context, builder:(context) =>  AlertDialog(
      content: Text(message,style: AppStyle.mediam16black,),
      title: Text(title??'',style: AppStyle.mediam16black,),
      actions: action
    ));

}

}