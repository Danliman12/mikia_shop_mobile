import 'package:flutter/material.dart';
import 'package:mikia_shop_mobile/app/components/button_componants.dart';
import 'package:mikia_shop_mobile/app/components/form_componants.dart';
import 'package:mikia_shop_mobile/app/components/space.dart';
import 'package:mikia_shop_mobile/app/components/text.compoants.dart';
import 'package:mikia_shop_mobile/utile/colors.dart';
import 'package:mikia_shop_mobile/app/modules/motDePassOublie/view/motdepass_oublie.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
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
                  txt: "Se connecter",
                  txtSize: 25,
                  fw: FontWeight.bold,
                  family: "Bold",
                ),
              ),
              h(40),
              TextCompoants(
                txt: "Numero de telephone ou adresse email",
                txtSize: 17,
              ),
              h(10),
              FormComponants(textInputType: TextInputType.emailAddress),
              h(20),
              TextCompoants(txt: "Mot de passe", txtSize: 17),
              h(10),
              FormComponants(
                hide: true,
                textInputType: TextInputType.visiblePassword,
              ),
              h(20),
              Row(
                children: [
                  TextCompoants(
                    txt: "Se souvenir de moi",
                    txtSize: 15,
                    color: Colors.black38,
                  ),
                  Spacer(),
                  InkWell(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) =>  MotdepassOublie())),
                    child: TextCompoants(
                      txt: "Mot de passe oublié?",
                      txtSize: 15,
                      color: mainColor,
                      fw: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              h(20),
              ButtonComponants(
                txtButton: "Se Connecter",
                text: "",
                ButtonColor: mainColor,
              ),
              h(60),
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
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextCompoants(
                    txt: "Vous n'avez pas de compte?",
                    txtSize: 15,
                    color: Colors.black38,
                  ),
                  w(10),
                  TextCompoants(
                    txt: "S'inscrire",
                    txtSize: 15,
                    color: mainColor,
                    fw: FontWeight.bold,
                  ),
                ],
                )
            ],
          ),
        ),
      ),
    );
  }
}
