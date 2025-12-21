import 'package:flutter/material.dart';

class TitleWidget extends StatelessWidget{
  String title;
  TitleWidget(this.title);
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
          alignment: Alignment.center,
          padding: EdgeInsets.symmetric(
              vertical: 16
          ),
          decoration: BoxDecoration(
              color: Color(0xff024383),
              borderRadius: BorderRadius.circular(16)
          ),
          child: Text(title,style: TextStyle(
              color: Color(0xffffffff),
              fontWeight: FontWeight.w700,
              fontSize: 16
          ),)),
    );
  }


}