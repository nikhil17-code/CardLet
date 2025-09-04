import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../user/login/login.dart';

class Profilescreen extends StatefulWidget {
  const Profilescreen({super.key});

  @override
  State<Profilescreen> createState() => _ProfilescreenState();
}

class _ProfilescreenState extends State<Profilescreen> {
  File? pickedimage;
  String name = '';
  String phone = '';
  String email = '';
  String designation = '';
  String cmp = '';

  @override
  void initState() {
    super.initState();
    loadProfileData();
  }

  Future<void> loadProfileData() async {
    SharedPreferences pref = await SharedPreferences.getInstance();

    setState(() {
      name = pref.getString('Name') ?? 'Nikhil';
      phone = pref.getString('Phone') ?? '7383262486';
      email = pref.getString('Email') ?? 'nk@gmail.com';
      designation = pref.getString('Designation') ?? 'App Developer';
      cmp = pref.getString('Cmp') ?? 'Krtya Tech';
    });

    String? path = pref.getString('profile_photo');
    if (path != null) {
      setState(() {
        pickedimage = File(path);
      });
    }
  }

  pickimage(ImageSource imagesource) async {
    final photo = await ImagePicker().pickImage(source: imagesource);
    if (photo == null) return;
    File tempImage = File(photo.path);
    SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.setString('profile_photo', photo.path);
    setState(() {
      pickedimage = tempImage;
    });
  }

  showAlertBox() {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.grey[900],
          title: const Text('Pick Image From', style: TextStyle(color: Colors.white)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                onTap: () {
                  pickimage(ImageSource.camera);
                  Navigator.pop(context);
                },
                leading: const Icon(Icons.camera_alt_outlined, color: Colors.blue),
                title: const Text('Camera', style: TextStyle(color: Colors.white70)),
              ),
              ListTile(
                onTap: () {
                  pickimage(ImageSource.gallery);
                  Navigator.pop(context);
                },
                leading: const Icon(Icons.image, color: Colors.purpleAccent),
                title: const Text('Gallery', style: TextStyle(color: Colors.white70)),
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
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
          child: Column(
            children: [
              // Top Gradient Header
              Container(
                height: 280,
                width: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.deepPurple, Colors.blueAccent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(40),
                    bottomRight: Radius.circular(40),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    InkWell(
                      onTap: () {
                        showAlertBox();
                      },
                      child: CircleAvatar(
                        radius: 60,
                        backgroundColor: Colors.white24,
                        backgroundImage: pickedimage != null
                            ? FileImage(pickedimage!)
                            : const AssetImage('assets/images/profile.JPG')
                        as ImageProvider,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      name,
                      style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      designation,
                      style: const TextStyle(
                          fontSize: 18, color: Colors.white70, letterSpacing: 1),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Info Cards
              infoCard(Icons.phone, "Phone", phone, Colors.greenAccent),
              infoCard(Icons.mail_outline_rounded, "Email", email, Colors.blueAccent),
              infoCard(Icons.business_sharp, "Company", cmp, Colors.orangeAccent),
              infoCard(Icons.person, "Designation", designation, Colors.pinkAccent),

              const SizedBox(height: 30),

              // Logout Button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25),
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purpleAccent,
                    minimumSize: const Size(double.infinity, 55),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 8,
                  ),
                  onPressed: () async {
                    final shouldLogout = await showDialog<bool>(
                      context: context,
                      builder: (context) => AlertDialog(
                        backgroundColor: Colors.grey[900],
                        title: const Text('Logout', style: TextStyle(color: Colors.white)),
                        content: const Text('Are you sure you want to logout?',
                            style: TextStyle(color: Colors.white70)),
                        actions: [
                          TextButton(
                            child: const Text('Cancel', style: TextStyle(color: Colors.white70)),
                            onPressed: () => Navigator.pop(context, false),
                          ),
                          TextButton(
                            child: const Text('Logout', style: TextStyle(color: Colors.redAccent)),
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
                        MaterialPageRoute(builder: (context) => const Loginscreen()),
                            (Route<dynamic> route) => false,
                      );
                    }
                  },
                  icon: const Icon(Icons.logout, color: Colors.white),
                  label: const Text(
                    "Logout",
                    style: TextStyle(
                        fontSize: 20, color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              )
            ,SizedBox(height: 30),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget infoCard(IconData icon, String title, String value, Color iconColor) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: iconColor, size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 14, color: Colors.white54, letterSpacing: 0.5)),
                const SizedBox(height: 4),
                Text(value,
                    style: const TextStyle(
                        fontSize: 18, color: Colors.white, fontWeight: FontWeight.w500)),

              SizedBox(height: 30)],
            ),
          )],
      ),
    );
  }
}
