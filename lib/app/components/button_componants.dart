import 'package:flutter/material.dart';
import 'package:mikia_shop_mobile/utile/colors.dart';

class ButtonComponants extends StatelessWidget {
  final String text;

  String txtButton;
  Color ButtonColor;

  ButtonComponants({
    required this.txtButton, required this.text, required this.ButtonColor,});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of( context).size.width,
      height: 55,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: ButtonColor
      ),
     // margin: EdgeInsets.symmetric(horizontal: MediaQuery.of( context).size.width,),
      child: Center(
   
        child: Text(txtButton,
        style:TextStyle(
          color: Colors.white,
          fontWeight:FontWeight.bold,
          fontSize: 17),),
        ),
        );
  }
}