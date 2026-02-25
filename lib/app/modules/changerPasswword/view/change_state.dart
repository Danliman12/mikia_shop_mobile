import 'package:flutter/material.dart';
import 'package:mikia_shop_mobile/app/components/button_componants.dart';
import 'package:mikia_shop_mobile/app/components/form_componants.dart';
import 'package:mikia_shop_mobile/app/components/space.dart';
import 'package:mikia_shop_mobile/app/components/text.compoants.dart';
import 'package:mikia_shop_mobile/app/modules/bienvenue/view/bienvenue.dart';
import 'package:mikia_shop_mobile/utile/colors.dart';

class ChangeState extends StatefulWidget {
  const ChangeState({super.key});

  @override
  State<ChangeState> createState() => _ChangeStateState();
}

class _ChangeStateState extends State<ChangeState> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      
      ),
      body: Center(
        child: Container(
      padding: EdgeInsets.all(15),
        height: MediaQuery.of(context).size.height/2,
        width: MediaQuery.of(context).size.width,
        child: Column(
          children: [
          
            Icon(Icons.check_circle, size: 150, color: Colors.green,),
            h(20),
            TextCompoants(txt: "Succès !!", txtSize: 25, fw: FontWeight.bold, color: Colors.black, textAlign: TextAlign.center,),
            h(20),
            TextCompoants(txt:"Votre mot de passe a été modifié avec succès", txtSize: 20, color: Colors.black38,fw: FontWeight.bold, textAlign: TextAlign.center,),
            h(30),
          
           InkWell(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => Accueil()),),
            child: ButtonComponants(txtButton: "Continuer vos achats", text: "", ButtonColor: mainColor)),
          ],
        ),
      ),
          ));
  }
}