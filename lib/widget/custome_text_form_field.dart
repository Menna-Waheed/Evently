import 'package:evently/utils/app_color.dart';
import 'package:flutter/material.dart';

import '../utils/app_style.dart';

typedef onvalidetor=String? Function(String?)?;

class CustomeTextFormField extends StatelessWidget {

   CustomeTextFormField({super.key,
     required this.hintText,
     this.hintStyle=AppStyle.mediam16gray,
     this.suffixIcon,
     this.prefixIcon,
     this.boarderSideColor=AppColor.grey,
     this.validator,
     this.obscureText=false,
     required this.controller,
     this.keyboardType=TextInputType.text,
     this.maxLines=1,


   });

   String hintText;
   Color boarderSideColor;
   TextStyle hintStyle;
   Widget ?suffixIcon;
   Widget ?prefixIcon;
   onvalidetor?validator;
    bool obscureText;
     TextEditingController controller;
   TextInputType?keyboardType;
   int?maxLines;


  @override
  Widget build(BuildContext context) {
    var height=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return TextFormField(
      style:Theme.of(context).textTheme.headlineMedium,
      validator: validator,
      obscureText: obscureText,
      controller: controller,
      keyboardType:keyboardType ,
      maxLines: maxLines,
      decoration: InputDecoration(
        enabledBorder:builtDecorationBoarder(colorborder:boarderSideColor),
        focusedBorder: builtDecorationBoarder(colorborder:boarderSideColor),
        errorBorder:builtDecorationBoarder(colorborder: AppColor.red) ,
        focusedErrorBorder: builtDecorationBoarder(colorborder: AppColor.red),
        hintText:hintText ,
        hintStyle: hintStyle,
       prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,


      ),

    );
  }

  OutlineInputBorder builtDecorationBoarder({required Color colorborder}){

    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(
        color: colorborder,
        width: 1,

      ),

    ) ;
  }
}
