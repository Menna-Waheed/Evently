import 'package:flutter/material.dart';

import '../../../../l10n/app_localizations.dart';
import '../../../../utils/app_asset.dart';
import '../../../../utils/app_style.dart';

class DateOrTime extends StatelessWidget {
   DateOrTime({
     super.key,
     required this.iconImage,
     required this.text,
     required this.textBottom,
     required this.onChooseTimeOrDate,

   });
   String iconImage;
   String text;
   String textBottom;

   final VoidCallback onChooseTimeOrDate;
  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 12,
      children: [
        Image.asset(iconImage,color: Theme.of(context).hoverColor,),
        Text(text,style:Theme.of(context).textTheme.headlineMedium ,),
        Spacer(),

        TextButton(

          onPressed:onChooseTimeOrDate,
          child: Text(textBottom,style:AppStyle.mediam16primary ,),),


      ],
    );
  }
}
