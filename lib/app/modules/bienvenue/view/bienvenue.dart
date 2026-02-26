import 'package:flutter/material.dart';
import 'package:mikia_shop_mobile/app/components/button_componants.dart';
import 'package:mikia_shop_mobile/app/components/space.dart';
import 'package:mikia_shop_mobile/app/components/text.compoants.dart';
import 'package:mikia_shop_mobile/app/modules/PageProduits/view/page_produit.dart';
import 'package:mikia_shop_mobile/utile/colors.dart';

class Accueil extends StatefulWidget {
  const Accueil({super.key});

  @override
  State<Accueil> createState() => _AccueilState();
}

class _AccueilState extends State<Accueil> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.white,
      appBar: AppBar(
       
      ),
      body:Container(
        padding: EdgeInsets.all(15),
  height: MediaQuery.of(context).size.height,
  width: MediaQuery.of(context).size.width,
  child: Column(
  //  mainAxisAlignment: MainAxisAlignment.center,
    children: [
     TextCompoants(txt: "C'est parti pour le shopping !!", txtSize: 28, fw: FontWeight.bold, color: Colors.black, textAlign: TextAlign.center,),
   h(20),
      TextCompoants(txt: "Découvrez nos produits et profitez de vos achats", txtSize: 18, color: Colors.black38,fw: FontWeight.bold, textAlign: TextAlign.center,),
     h(30),
     Container(
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(15),
    boxShadow: [
      BoxShadow(
        color: Colors.black26,
        blurRadius: 10,
        offset: Offset(0, 5),
      ),
    ],
  ),
  child: ClipRRect(
    borderRadius: BorderRadius.circular(20),
    child: Image.asset(
      "assets/images/bienvenue1.png",
      fit: BoxFit.cover,
    ),
  ),
),

   //Image.asset("assets/images/bienvenue1.png",borderRadius: BorderRadius.circular(15), scale: 6.5),
     h(40),
     InkWell(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => PageProduit())),
      child: ButtonComponants(txtButton: "Commencer vos achats", text: "", ButtonColor: mainColor))

    ],
  ),
      ),
    );
  }
}