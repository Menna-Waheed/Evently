import 'package:flutter/material.dart';

import '../utils/app_color.dart';
import '../utils/app_style.dart';

class CustomElevetedBottom extends StatelessWidget {
   CustomElevetedBottom(
       {
         super.key,
         required this.onPressed,
          this.text='',
         this.textStyle=AppStyle.mediam20white,
         this.backgroundColor=AppColor.primaryColorLight,
         this.hasIcon=false,
         this.iconEleveted,
         this.borderSideColor=Colors.transparent,
         this.mainAxisAlignment,


         this.chiledIconWeddgit,

       });
  void Function()? onPressed;
  String ?text;
  TextStyle textStyle;
  Color backgroundColor;
  bool hasIcon;
  Widget?iconEleveted;

   Widget?chiledIconWeddgit;

  Color borderSideColor;
   MainAxisAlignment?mainAxisAlignment;
  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return ElevatedButton(

      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(16),
          side: BorderSide(
             width: 2,
            color: borderSideColor
          )



        ),
        padding:  EdgeInsets.symmetric(
            vertical: height*0.02
        ),
      ),
        onPressed: onPressed,
        child:hasIcon?
        chiledIconWeddgit
            :
        Text(text!,style: textStyle,));




  }
}




/*

 */