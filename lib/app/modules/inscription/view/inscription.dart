import 'package:flutter/material.dart';
import 'package:mikia_shop_mobile/app/components/button_componants.dart';
import 'package:mikia_shop_mobile/app/components/form_componants.dart';
import 'package:mikia_shop_mobile/app/components/space.dart';
import 'package:mikia_shop_mobile/app/components/text.compoants.dart';
import 'package:mikia_shop_mobile/utile/colors.dart';


class Inscription extends StatefulWidget {
  const Inscription({super.key});

  @override
  State<Inscription> createState() => _InscriptionState();
}

class _InscriptionState extends State<Inscription> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.transparent),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.only(left: 20, right: 20),
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: TextCompoants(
                  txt: "S'inscrire",
                  txtSize: 25,
                  fw: FontWeight.bold,
                  family: "Bold",
                ),
              ),
              h(20),
              TextCompoants(
                txt: "Nom & Prénom",
                txtSize: 15,
              ),
              h(5),
              FormComponants(textInputType: TextInputType.name,hintText: "Entrer votre nom et prénom",),
              
              h(10),
               TextCompoants(
                txt: "Adresse email",
                txtSize: 15,
              ),
              h(5),
              FormComponants(textInputType: TextInputType.emailAddress, hintText: "Entrer votre adresse email"),
              h(10),
                 TextCompoants(
                txt: "Numero de telephone",
                txtSize: 15,
              ),
              h(5),
              FormComponants(textInputType: TextInputType.phone, hintText: "Entrer votre numero de telephone"),
              h(10),
              TextCompoants(txt: "Mot de passe", txtSize: 15),
              h(5),
              FormComponants(
                hide: true,
                textInputType: TextInputType.visiblePassword,
              ),
               h(10),
              TextCompoants(txt: "Confirmer le mot de passe", txtSize: 15),
              h(5),
              FormComponants(
                hide: true,
                textInputType: TextInputType.visiblePassword,
                hintText: "Confirmer votre mot de passe",
              ),
            
              h(20),
              ButtonComponants(
                txtButton: "S'inscrire",
                text: "",
                ButtonColor: mainColor,
              ),
              h(20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Expanded(
                    child: Container(
                      height: 1,
                      width: 100,
                      color: Colors.black38,
                    ),
                  ),
                  w(10),
                  TextCompoants(
                    txt: "Ou continuer avec",
                    txtSize: 15,
                    color: Colors.black38,
                  ),
                  w(10),
                  Expanded(
                    child: Container(
                      height: 1,
                      width: 100,
                      color: Colors.black38,
                    ),
                  ),
                ],
              ),
              h(10),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      child: Center(child: TextCompoants(txt: "google")),
                      height: 60,
                      decoration: BoxDecoration(
                        border: Border.all(color: mainColor),
                        borderRadius: BorderRadius.circular(10),
                      ),
              
                    ),
                  ),
                  w(20),
                  Expanded(
                    child: Container(
                      child: Center(child: TextCompoants(txt: "facebook")),
                      height: 60,
                      decoration: BoxDecoration(
                        border: Border.all(color: mainColor),
                        borderRadius: BorderRadius.circular(10),
                      ),
                  
                  )),
                ],
              ),
              h(40),
            ],
          ),
        ),
      ),);
  }
}