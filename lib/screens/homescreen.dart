import 'dart:convert';

import 'package:CardLet/screens/privacy.dart';
import 'package:CardLet/screens/security.dart';
import 'package:CardLet/user/login/login.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../card/generatecard.dart';
import '../card/mycards.dart';
import '../next.dart';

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

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String name = "";
  String email = "";
  @override
  void initState() {
    super.initState();
    loadSave();
  }

  loadSave() async {
    final pref = await SharedPreferences.getInstance();
    setState(() {
      name = pref.getString('Name') ?? 'Guest';
      email = pref.getString('Email') ?? 'No Email';
    });
  }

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

  String userName = "Kashyap Nikhil";
  String userEmail = "nikhil@gmail.com";
  String userPhone = "9913162486";
  String userCompany = "Krtya Tech";
  String userDesignation = "Software Engineer";

  List<GeneratedCard> generatedCards = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("CardLet"),
        backgroundColor: Colors.deepPurple,
        elevation: 6,
        shadowColor: Colors.black54,
      ),

      // 🔥 Stylish Drawer
      drawer: Drawer(
        backgroundColor: Colors.black,
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.deepPurple, Colors.black87],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 50, color: Colors.deepPurple),
              ),
              accountName: Text(
                name,
                style: const TextStyle(
                    fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              accountEmail: Text(
                email,
                style: const TextStyle(color: Colors.white70),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.credit_card, color: Colors.deepPurpleAccent),
              title: const Text("My Cards",
                  style: TextStyle(color: Colors.white, fontSize: 16)),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MyCards()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.help, color: Colors.blueAccent),
              title: const Text("Privacy and Policy",
                  style: TextStyle(color: Colors.white, fontSize: 16)),
              onTap: () {
                showDialog(context: context, builder: (context)=>PrivacyPolicyDialog());
              },
            ),
            ListTile(
              leading: const Icon(Icons.security, color: Colors.orangeAccent),
              title: const Text("Security",
                  style: TextStyle(color: Colors.white, fontSize: 16)),
              onTap: () {
                showDialog(context: context, builder: (context)=>SecurityDialog());
              },
            ),
            const Divider(color: Colors.white24, thickness: 1, indent: 15, endIndent: 15),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.redAccent),
              title: const Text("Logout",
                  style: TextStyle(color: Colors.white, fontSize: 16)),
              onTap: () async {
                final shouldLogout = await showDialog<bool>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Logout'),
                    content: const Text('Are you sure you want to logout?'),
                    actions: [
                      TextButton(
                        child: const Text('Cancel'),
                        onPressed: () => Navigator.pop(context, false),
                      ),
                      TextButton(
                        child: const Text('Logout',style: TextStyle(color: Colors.red),),
                        onPressed: () => Navigator.pop(context, true),
                      ),
                    ],
                  ),
                );

                if (shouldLogout ?? false) {
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.clear();

                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => Loginscreen()),
                        (Route<dynamic> route) => false,
                  );
                }
              },
            ),
          ],
        ),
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
                      const SizedBox(height: 6),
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
