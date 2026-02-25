import 'package:flutter/material.dart';
import 'package:mikia_shop_mobile/app/components/text.compoants.dart';
import 'package:mikia_shop_mobile/app/modules/Splash/Controller/controller.dart';

class Splash extends StatefulWidget {
  const Splash({super.key});

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> {

  @override
  void initState() {
    time(context);
    super.initState();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
    
      body: Center(
        child: Container(
          height: 300,
          width: 250,
          child: Column(
          children: [
            Image.asset("assets/images/mikia_logo.png", scale: 1.3,),
           // TextCompoants(txt: "Welcome to Mikia Shop", txtSize: 10, fw: FontWeight.bold,),
           //SizedBox(height: 5,),
          ]
          
        ),
      ),
    ));
  }
}