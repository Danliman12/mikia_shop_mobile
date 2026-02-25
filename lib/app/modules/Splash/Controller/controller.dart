import 'package:flutter/material.dart';
import 'package:mikia_shop_mobile/app/modules/home/view/home.dart';

time(BuildContext context) {
  Future.delayed(Duration(seconds:5),(){
   // print("Welcome to Mikia Shop");
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => home(),));
  });
}