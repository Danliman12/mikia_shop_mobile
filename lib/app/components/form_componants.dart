import 'package:flutter/material.dart';

class FormComponants extends StatelessWidget {

TextInputType textInputType;
bool hide;
String? hintText;

FormComponants({  this.textInputType = TextInputType.emailAddress , this.hide = false, this.hintText});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      keyboardType: textInputType,
      obscureText: hide,
      decoration: InputDecoration(
        suffixIcon: hide? Icon(Icons.remove_red_eye_rounded): null,
        hintText: hintText ?? "Entrer votre ${textInputType == TextInputType.emailAddress? "email ou numero de telephone": "mot de passe"}",
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    ); 
  }
}