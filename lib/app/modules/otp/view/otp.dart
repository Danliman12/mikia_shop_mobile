import 'package:flutter/material.dart';
import 'package:mikia_shop_mobile/app/components/button_componants.dart';
import 'package:mikia_shop_mobile/app/components/space.dart';
import 'package:mikia_shop_mobile/app/components/text.compoants.dart';
import 'package:mikia_shop_mobile/app/modules/changerPasswword/view/change_password.dart';
import 'package:mikia_shop_mobile/utile/colors.dart';

class OTP extends StatefulWidget {
  const OTP({super.key});

  @override
  State<OTP> createState() => _OTPState();
}

class _OTPState extends State<OTP> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
    backgroundColor: Colors.white,
    appBar: AppBar(backgroundColor: Colors.transparent ,),
    body: Container(
      height: MediaQuery.of(context).size.height,
      width: MediaQuery.of(context).size.width,
      child: Column(
        children: [
          TextCompoants(txt: "Entrez le code OTP", txtSize: 25, fw: FontWeight.bold, family: "Bold"),
        h(15),
        TextCompoants(txt: "Veuillez entrer le code OTP que vous avez reçu par email ou par SMS pour vérifier votre identité", txtSize: 15, color: Colors.black38, textAlign: TextAlign.center,),
        h(20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children:List.generate(4, (index) => Container(
            height: 60,
            width: 60,
            child: TextField(
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                counterText: "",
              ),
              maxLength: 1,
          onChanged: (value) {
            if (value.length == 1 && index < 5) {
              FocusScope.of(context).nextFocus();
            }
            else if (value.isEmpty && index > 0) {
              FocusScope.of(context).previousFocus();
            }
          },
            ),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.black38),
              borderRadius: BorderRadius.circular(10)
            ),
          ))


        ),
        h(20),
        TextCompoants(txt: "le code expire dans 00:59", txtSize: 15, color: Colors.black38, textAlign: TextAlign.center,),
         h(20),
      
        InkWell(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => ChangePassword())),
          child: Container(
            margin: EdgeInsets.only(left: 20, right : 20),
            child: ButtonComponants(txtButton: "Vérifier", ButtonColor: mainColor, text: '',),
          ) 
          ),
          h(15),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextCompoants(txt:"Vous n'avez pas reçu le code OTP ?", txtSize: 15, color: Colors.black38, textAlign: TextAlign.center,),
            w(5),
              InkWell(
                onTap: () => null,
                child: TextCompoants(txt: "Renvoyer ", txtSize: 15, color: mainColor, textAlign: TextAlign.center,)),
            ]
          ),
            ],
      )
    ),
    );
  }
}