import 'package:flutter/material.dart';


Widget Next(String img) {
  return Container(
    height: 250,
    width: 370,

    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      border: Border.all(color: Colors.white),
      image: DecorationImage(image: AssetImage(img), fit: BoxFit.cover),
    ),

  );
}


