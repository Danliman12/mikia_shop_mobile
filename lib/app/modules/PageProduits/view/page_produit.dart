import 'package:flutter/material.dart';
import 'package:mikia_shop_mobile/app/components/space.dart';
import 'package:mikia_shop_mobile/app/components/text.compoants.dart';
import 'package:mikia_shop_mobile/app/modules/PageProduits/controller/controller.dart';
import 'package:mikia_shop_mobile/utile/colors.dart';

import '../controller/controller.dart';

class PageProduit extends StatefulWidget {
  const PageProduit({super.key});

  @override
  State<PageProduit> createState() => _PageProduitState();
}

class _PageProduitState extends State<PageProduit> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: Colors.transparent,
      toolbarHeight: 30,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(15),
    
        child: Column(
          children:[
          Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.only(left: 15, right: 15),
              height: 50,
              decoration: BoxDecoration(
                color: greyColor,
                borderRadius: BorderRadius.circular(100)
              ),
              width: MediaQuery.of(context).size.width/1.4,
              child: TextFormField(
                decoration: InputDecoration(
                 suffixIcon: Icon(Icons.search,size: 30,),
                  hintText: "Rechercher un produit",
                  hintStyle: TextStyle(color: greyColor, fontWeight: FontWeight.bold, fontSize: 15),
                   border: OutlineInputBorder(
                    borderSide: BorderSide.none
                  )
                ),
              ),

            ),
           // w(15),
            CircleAvatar(
             backgroundColor: greyColor,
             radius: 27,
              child: Center(
                child: Icon(Icons.shopping_bag_outlined, size: 30, color: Colors.black,),
              ),
            )
            ]
      ),
      h(30),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
     
        children: [
        Row(
          children: [
            InkWell(
              onTap: () {
                setState(() {
                  isTous = true;
                  isVetement = false;
                  isChaussure = false;
                  isAccessoire = false;
                });
              },
            child: Container(
              padding: EdgeInsets.only(left: 25, right: 25),
              height: 40,
              decoration: BoxDecoration(
                color: isTous ? mainColor : Colors.white,
                border: Border.all(color: mainColor),
                borderRadius: BorderRadius.circular(100)
              ),
              child: Center(
             child: TextCompoants(txt: "Tous", txtSize: 15, color: isTous ? Colors.white : Colors.black87, fw: FontWeight.bold, textAlign: TextAlign.center,),
              ),
        
            ),
            ),
             w(15),
             InkWell(
              onTap: () {
                setState(() {
                  isTous = false;
                  isVetement = true;
                  isChaussure = false;
                  isAccessoire = false;
                });
              },
            child: Container(
              padding: EdgeInsets.only(left: 25, right: 25),
              height: 40,
              
              decoration: BoxDecoration(
                color: isVetement ? mainColor : Colors.white,
                border: Border.all(color: mainColor),
                borderRadius: BorderRadius.circular(100)
              ),
              child: Center(
             child: TextCompoants(txt: "Vêtements", txtSize: 15, color: isVetement ? Colors.white : Colors.black87, fw: FontWeight.bold, textAlign: TextAlign.center,),
              ),
        
            ),
            )  ,
          //    w(15),
          //    InkWell(
          //     onTap: () {
          //       setState(() {
          //         isTous = false;
          //         isVetement = false;
          //         isChaussure = true;
          //         isAccessoire = false;
          //       });
          //     },
          //   child: Container(
          //     padding: EdgeInsets.only(left: 25, right: 25),
          //     height: 40,
          //     decoration: BoxDecoration(
          //       color: isChaussure ? mainColor : Colors.white,
          //       border: Border.all(color: mainColor),
          //       borderRadius: BorderRadius.circular(100)
          //     ),
          //     child: Center(
          //    child: TextCompoants(txt: "Chaussures", txtSize: 15, color: isChaussure ? Colors.white : Colors.black87, fw: FontWeight.bold, textAlign: TextAlign.center,),
          //     ),
        
          //   ),
          //   ),
          //    w(15),
          //    InkWell(
          //     onTap: () {
          //       setState(() {
          //         isTous = false;
          //         isVetement = false;
          //         isChaussure = false;
          //         isAccessoire = true;
          //       });
          //     },)
          ],

        ),
        Icon(Icons.filter_list, size: 30, color: Colors.black87,)
             ]   ),
             h(30),
              Container(  
                height: 200,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: greyColor2,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: greyColor2),
                //  image: DecorationImage(image: AssetImage("assets/images/no_product.png"), fit: BoxFit.cover)
                 
                ),
                // child: Center(
                //   child: TextCompoants(txt: "Aucun produit trouvé", txtSize: 18, color: Colors.black38, fw: FontWeight.bold, textAlign: TextAlign.center,),
                // ),
              ),
              h(20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextCompoants(txt: "Catégories", txtSize: 17, color: Colors.black38, fw: FontWeight.bold,),
                  TextCompoants(txt: "Voir tous", txtSize: 17, color: mainColor, fw: FontWeight.bold,),
                ],  
                
              ),
              h(20),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  
                  children: [
                    CategoryBox("Vêtements"),
                    CategoryBox("Chaussures"),
                    CategoryBox("Accessoires"),
                    CategoryBox("Vêtements"),
                    CategoryBox("Chaussures"),
                    CategoryBox("Accessoires"),
                  
                  ],
                ),
              ),
              h(15),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  TextCompoants(txt: "Tout les produits", txtSize: 17, color: Colors.black, fw: FontWeight.bold,),
                ],
              ),
              h(15),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: List.generate(5, (index) {
                  return Container(
                    width: MediaQuery.of(context).size.width / 2.3,
  
                    child: ProduitBox(),
                 
                  );
                }),
              )


          ]      
      )
      )
    ) ;
  }
}