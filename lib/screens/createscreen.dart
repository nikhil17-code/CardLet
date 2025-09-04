


import 'package:flutter/material.dart';

import '../card/generatecard.dart';
import '../card/next.dart';




class GeneratedCard {
  final String imagePath;
  final String name;
  final String email;
  final String phone;
  final String company;
  final String designation;

  GeneratedCard({
    required this.imagePath,
    required this.name,
    required this.email,
    required this.phone,
    required this.company,
    required this.designation,
  });
}

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {

  final List<String> cardImages = [
    "assets/images/c15.jpg",
    "assets/images/c11.jpg",
    "assets/images/c12.jpg",
    "assets/images/c13.jpg",
    "assets/images/c6.jpg",
    "assets/images/c11.jpg",
    "assets/images/c16.jpg",
    "assets/images/c7.jpg",
    "assets/images/c9.jpg",
    "assets/images/c18.jpg",
    "assets/images/c19.jpg",
    "assets/images/c20.jpg",
    "assets/images/c5.jpg",
    "assets/images/c2.jpg",
    "assets/images/c1.jpg",
    "assets/images/c7.jpg",
    "assets/images/c4.jpg",
    "assets/images/c3.jpg",
    "assets/images/c8.jpg",
    "assets/images/c10.jpg",
    "assets/images/c14.jpg",
    "assets/images/c17.jpg",


  ];

  String userName = "";
  String userEmail = "";
  String userPhone = "";
  String userCompany = "";
  String userDesignation = "";

  List<GeneratedCard> generatedCards = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("CardLet"),

        backgroundColor: Colors.deepPurple,
        elevation: 6,
        shadowColor: Colors.black54,
      ),

      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.black87],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: cardImages.map((img) {
                  return Column(
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            generatedCards.add(
                              GeneratedCard(
                                imagePath: img,
                                name: userName,
                                email: userEmail,
                                phone: userPhone,
                                company: userCompany,
                                designation: userDesignation,
                              ),
                            );
                          });
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Generate(bgImagePath: img),
                            ),
                          );
                        },
                        child: Next(img),
                      ),
                      SizedBox(height: 6),
                    ],
                  );
                }).toList(),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
