import 'package:flutter/material.dart';
import 'package:mikia_shop_mobile/app/components/button_componants.dart';
import 'package:mikia_shop_mobile/app/components/space.dart';
import 'package:mikia_shop_mobile/app/components/text.compoants.dart';
import 'package:mikia_shop_mobile/app/modules/connexion/view/login.dart';
import 'package:mikia_shop_mobile/app/modules/otp/view/otp.dart';
import 'package:mikia_shop_mobile/utile/colors.dart';
import 'package:mikia_shop_mobile/app/components/form_componants.dart';

class MotdepassOublie extends StatefulWidget {
  const MotdepassOublie({super.key});

  @override
  State<MotdepassOublie> createState() => _MotdepassOublieState();
}

class _MotdepassOublieState extends State<MotdepassOublie> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.transparent ,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(15),
        child: Container(   
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
          child: Column(
          // crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: 
                TextCompoants(txt: "Mot de passe oublié", txtSize: 25, fw: FontWeight.bold, family: "Bold"),
            ),    h(20),
          TextCompoants(txt: "Veuillez entrer votre adresse email ou numero de telephone pour récupérer votre mot de passe", txtSize: 15, color: Colors.black38, textAlign: TextAlign.center,),
         // h(20),
          
          Image.asset("assets/images/oublie1.png", scale: 6.5),
         h(10),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
        
              TextCompoants(txt: "Email ou numero de telephone", txtSize: 15, color: Colors.black38,fw: FontWeight.bold,),
            ],
          ),
          h(5),
          FormComponants(textInputType: TextInputType.emailAddress, hintText: "Entrer votre adresse email ou numero de telephone"),
          h(20),
          InkWell(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => OTP())),
            child: ButtonComponants(txtButton: "Envoyer", text: "", ButtonColor: mainColor)),
          h(20),
          InkWell(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) =>  Login())),
            child: TextCompoants(txt: "Retour à la page de connexion",textAlign: TextAlign.center,))
            ],
          ),
        ),
      ),
    );
  }
}