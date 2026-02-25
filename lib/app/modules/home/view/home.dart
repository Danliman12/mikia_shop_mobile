import 'package:flutter/material.dart';
import 'package:mikia_shop_mobile/app/components/button_componants.dart';
import 'package:mikia_shop_mobile/app/components/space.dart';
import 'package:mikia_shop_mobile/app/components/text.compoants.dart';
import 'package:mikia_shop_mobile/app/modules/connexion/view/login.dart';
import 'package:mikia_shop_mobile/app/modules/inscription/view/inscription.dart';
import 'package:mikia_shop_mobile/utile/colors.dart';

class home extends StatelessWidget {
  const home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: homeBg),
      body: Container(
        padding: EdgeInsets.only(left: 20, right: 20),
        color: homeBg,
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        child: Column(
          children: [
            TextCompoants(
              txt: "Bienvenue à Mikia Shop",
              txtSize: 25,
              fw: FontWeight.bold,
              family: "Bold",
            ),
            //   TextCompoants(txt: "Bienvenue ", txtSize: 30, fw: FontWeight.bold,),
            //   TextCompoants(txt: "Chez Mikia Shop", txtSize: 20, ),
            TextCompoants(
              txt: "Achetez la qualité depuis chez vous",
              txtSize: 15,
            ),
            h(40),
            Image.asset("assets/images/file.png", scale: 3.0),
            h(40),
            InkWell(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => Inscription())),
              child: ButtonComponants(
                txtButton: "S'inscrire",
              
                text: '',
                ButtonColor: mainColor,
              ),
            ),
            h(20),
            InkWell(
               onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) =>  Login()));
                },
              child: ButtonComponants(
                txtButton: "Se Connecter",
               
                text: '',
                ButtonColor: loginButtonColor,
              ),
            ),
            h(20),
            TextCompoants(txt: "Not Thanks", txtSize: 15),
          ],
        ),
      ),
    );
  }
}
