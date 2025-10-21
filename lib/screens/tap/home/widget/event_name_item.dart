import 'package:evently/utils/app_asset.dart';
import 'package:evently/utils/app_color.dart';
import 'package:evently/utils/app_style.dart';
import 'package:flutter/material.dart';

class EventNameItem extends StatelessWidget {
  String eventName;
  bool isSelected;
  Color isSelectedColor;
  TextStyle isSelectedStyle;
  TextStyle isUnSelectedStyle;
  Color borderColor;

   EventNameItem({
     super.key,
     required this.eventName,
     required this.isSelected,
     required this.isSelectedColor,
     required this.isSelectedStyle,
      required this.isUnSelectedStyle,
     required this.borderColor
   });

  @override
  Widget build(BuildContext context) {
    var hight=MediaQuery.of(context).size.height;
    var width=MediaQuery.of(context).size.width;
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: width*0.04,
        vertical: hight*0.005
      ),
      margin: EdgeInsets.symmetric(
        vertical: hight*0.01,
        horizontal: width*0.01
      ),
      decoration: BoxDecoration(
        color: isSelected?isSelectedColor:Colors.transparent,
        borderRadius: BorderRadius.circular(46),
        border: Border.all(
          width: 2,
          color:borderColor
        )
      ),
      child: Row(
        children: [

          Text(eventName,style: isSelected ?isSelectedStyle:isUnSelectedStyle,)
        ],
      ),
    );
  }
}
