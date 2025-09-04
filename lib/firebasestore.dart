  import 'package:CardLet/show_data.dart';
  import 'package:firebase_auth/firebase_auth.dart';
  import 'package:flutter/material.dart';
  import 'package:cloud_firestore/cloud_firestore.dart';

  class Firebasestore extends StatefulWidget {
    const Firebasestore({super.key});

    @override
    State<Firebasestore> createState() => _FirebasestoreState();
  }

  class _FirebasestoreState extends State<Firebasestore> {
    final FirebaseFirestore _firestore = FirebaseFirestore.instance;

    final currentuser=FirebaseAuth.instance.currentUser?.uid;
    TextEditingController name = TextEditingController();
    TextEditingController email = TextEditingController();
    TextEditingController password = TextEditingController();

    void savedata() async{
      if (currentuser == null) {
        // ⚠️ Agar user login nahi hai
        print("No user logged in");}

        await _firestore.collection('user').doc(currentuser).set({
        'UserData':{
          'name':name.text.toString(),
          'email':email.text.toString(),
          'password':password.text.toString()
        }
      });
      Navigator.push(context, MaterialPageRoute(builder: (context)=>ShowData()));
    }
    @override
    Widget build(BuildContext context) {
      return Scaffold(

        appBar: AppBar(title: const Text("Firestore Tree Example")),
        body: Column(

          children: [
            TextFormField(
              controller: name,
              decoration: InputDecoration(
                hintText: 'Enter Name',
              ),
            ), TextFormField(
              controller: email,
              decoration: InputDecoration(
                hintText: 'Enter Email',
              ),
            ), TextFormField(
              controller: password,
              decoration: InputDecoration(
                hintText: 'Enter password',
              ),
            ),
            Center(
              child: ElevatedButton(
                onPressed: (){
                  savedata();
                },
                child: const Text("Add Data"),
              ),
            ),
          ],
        ),
      );
    }
  }
