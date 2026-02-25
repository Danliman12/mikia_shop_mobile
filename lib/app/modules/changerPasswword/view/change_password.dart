import 'package:flutter/material.dart';
import 'package:mikia_shop_mobile/app/components/button_componants.dart';
import 'package:mikia_shop_mobile/app/components/form_componants.dart';
import 'package:mikia_shop_mobile/app/components/space.dart';
import 'package:mikia_shop_mobile/app/components/text.compoants.dart';
import 'package:mikia_shop_mobile/app/modules/changerPasswword/view/change_state.dart';
import 'package:mikia_shop_mobile/utile/colors.dart';

class ChangePassword extends StatefulWidget {
  const ChangePassword({super.key});

  @override
  State<ChangePassword> createState() => _ChangePasswordState();
}

class _ChangePasswordState extends State<ChangePassword> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Container(
          padding: EdgeInsets.all(15),
          height: MediaQuery.of(context).size.height / 1.5,
          width: MediaQuery.of(context).size.width,
          child: Column(
            children: [
              TextCompoants(
                txt: "Nouveau mot de passe",
                txtSize: 25,
                fw: FontWeight.bold,
                color: Colors.black,
                textAlign: TextAlign.center,
              ),
              h(15),
              TextCompoants(
                txt:
                    "Votre  nouveau mot de passe sera différent\nde vos anciens mots de passe",
                txtSize: 15,
                color: Colors.black38,
                textAlign: TextAlign.center,
              ),
              h(30),
              Column(
               //  mainAxisAlignment: MainAxisAlignment.start,
                 crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextCompoants(
                    txt: "Mot de passe",
                    txtSize: 15,
                    color: Colors.black38,
                    fw: FontWeight.bold,
                    textAlign: TextAlign.start,
                  ),
                  h(5),
                  FormComponants(
                    textInputType: TextInputType.visiblePassword,
                    hintText: "Entrer votre mot de passe",
                    hide: true,
                  ),
                  h(5),
                  TextCompoants(
                    txt: "Doit comporter au moins huit caractères",
                    txtSize: 15,
                    color: Colors.black38,
                    textAlign: TextAlign.center,
                  ),
                  h(20),
                  TextCompoants(
                    txt: "Confirmer le mot de passe",
                    txtSize: 15,
                    color: Colors.black38,
                    fw: FontWeight.bold,
                  ),
                  h(10),
                  FormComponants(
                    textInputType: TextInputType.visiblePassword,
                    hintText: "Confirmer votre mot de passe",
                    hide: true,
                  ),
                  h(5),
                  TextCompoants(
                    txt: "le mot de passe doit être identique au précédent",
                    txtSize: 15,
                    color: Colors.black38,
                  ),
                ],
              ),
              h(50),
              InkWell(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => ChangeState()),
                ),
                child: ButtonComponants(
                  txtButton: "Enregistrer",
                  text: "",
                  ButtonColor: mainColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
