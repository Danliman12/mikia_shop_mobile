import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:mikia_shop_mobile/app/components/space.dart';
import 'package:mikia_shop_mobile/app/components/text.compoants.dart';
import 'package:mikia_shop_mobile/utile/colors.dart';

bool isTous = true;
bool isVetement = false;
bool isChaussure = false;
bool isAccessoire = false;  

CategoryBox(String produitPage){
  return Container(
    padding: EdgeInsets.only(right: 20),
    child: Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: greyColor,
        ),
        h(15)
      ,
      TextCompoants(txt: produitPage, txtSize: 14, color: Colors.black87, fw: FontWeight.bold)
    ],
  )
  );
}



ProduitBox(){
  return Card(
    color: Colors.white,
    child: Container(
      height: 300,
      child: Column(
        children: [
          Container(
            height: 180,
            decoration: BoxDecoration(
              color: greyColor,
              borderRadius: BorderRadius.only(topLeft: Radius.circular(20),topRight: Radius.circular(20))
            ),
          )
        ],

      ),
      ),
    );
  
}