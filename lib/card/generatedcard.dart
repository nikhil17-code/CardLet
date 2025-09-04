import 'package:flutter/material.dart';
import 'dart:typed_data';

class Generated extends StatelessWidget {
  final String name;
  final String phone;
  final String cmp;
  final String email;
  final String designation;
  final Uint8List? imageBytes;
  final Uint8List? companyLogo;
  final String cmpWebsite;
  final String bgImagePath;

  Generated({
    super.key,
    required this.name,
    required this.phone,
    required this.cmp,
    required this.email,
    required this.designation,
    required this.imageBytes,
    required this.companyLogo,
    required this.cmpWebsite,
    required this.bgImagePath,
  });

  final GlobalKey _globalKey = GlobalKey();

  Widget buildCardTemplate(
      String bgPath, Uint8List? logoBytes, String companyName, String website) {
    return Center(
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Container(
          height: 250,
          width: 370,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.white),
            image: DecorationImage(
              image: AssetImage(bgPath),
              fit: BoxFit.cover,
            ),
            boxShadow: const [
              BoxShadow(
                color: Colors.grey,
                blurRadius: 14,
                spreadRadius: 2,
                offset: Offset(2, 4),
              ),
            ],
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                logoBytes != null
                    ? CircleAvatar(
                  radius: 50,
                  backgroundImage: MemoryImage(logoBytes),
                )
                    : const Icon(Icons.business,
                    size: 70, color: Colors.white),
                const SizedBox(height: 8),
                Text(
                  companyName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  website,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildFilledCard() {
    return RepaintBoundary(
      key: _globalKey,
      child: Card(
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Container(
          height: 250,
          width: 370,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.white),
            image: DecorationImage(
              image: AssetImage(bgImagePath),
              fit: BoxFit.cover,
            ),
            boxShadow: const [
              BoxShadow(
                color: Colors.grey,
                blurRadius: 10,
                spreadRadius: 2,
                offset: Offset(2, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Padding(
                padding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.white,
                      backgroundImage:
                      imageBytes != null ? MemoryImage(imageBytes!) : null,
                      child: imageBytes == null
                          ? const Icon(Icons.person,
                          size: 36, color: Colors.grey)
                          : null,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      designation,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 1),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      infoTile(Icons.person, name),
                      const SizedBox(height: 10),
                      infoTile(Icons.phone, phone),
                      const SizedBox(height: 10),
                      infoTile(Icons.mail, email),
                      const SizedBox(height: 10),
                      infoTile(Icons.language_outlined, cmp),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget infoTile(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, color: Colors.white, size: 16),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            text,
            style: const TextStyle(color: Colors.white, fontSize: 16),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Generated Card"),
        backgroundColor: Colors.deepPurple,
        elevation: 6,
        shadowColor: Colors.black54,
      ),
      body: Container(
        width: double.infinity,
        height: MediaQuery.of(context).size.height, // 🔥 Full height
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.black87],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              buildCardTemplate(bgImagePath, companyLogo, cmp, cmpWebsite),
              const SizedBox(height: 20),
              buildFilledCard(),
            ],
          ),
        ),
      ),
    );
  }
}
