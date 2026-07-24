import 'package:flutter/material.dart';

Widget progessBar(String title, Color? colors, int value){
  return Padding(
    padding: EdgeInsetsGeometry.symmetric(vertical: 8),
    child: Column(
      spacing: 10.0,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Question 2/10 ",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w900
          ),
          ), 
          LinearProgressIndicator(
            value : value/100, 
            color: colors ?? Colors.red,
            minHeight: 10,
            backgroundColor: Colors.grey[300],
            borderRadius: BorderRadius.circular(12),

          )
      ],
    )
  );

}