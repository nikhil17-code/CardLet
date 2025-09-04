import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:typed_data';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import 'generatedcard.dart';

class Generate extends StatefulWidget {
  final String bgImagePath;
  const Generate({Key? key, required this.bgImagePath}) : super(key: key);

  @override
  State<Generate> createState() => _GenerateState();
}

class _GenerateState extends State<Generate> {
  final _formKey = GlobalKey<FormState>();
  String name = "";
  String phone = "";
  String email = "";
  String cmp = "";
  String cmpWebsite = "";
  String designation = "";
  Uint8List? _webImage;
  Uint8List? _companyLogo;

  final ImagePicker _picker = ImagePicker();

  Future<void> _pickWebImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      final bytes = await image.readAsBytes();
      setState(() => _webImage = bytes);
    }
  }

  Future<void> _pickCompanyLogo() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      final bytes = await image.readAsBytes();
      setState(() => _companyLogo = bytes);
    }
  }

  Future<void> _saveCardData() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('Name', name);
    await prefs.setString('Phone', phone);
    await prefs.setString('Email', email);
    await prefs.setString('Cmp', cmp);
    await prefs.setString('CmpWebsite', cmpWebsite);
    await prefs.setString('Designation', designation);

    Map<String, dynamic> cardData = {
      "name": name,
      "phone": phone,
      "email": email,
      "cmp": cmp,
      "cmpWebsite": cmpWebsite,
      "designation": designation,
      "bgImagePath": widget.bgImagePath,
      "imageBytes": _webImage != null ? base64Encode(_webImage!) : null,
      "companyLogo": _companyLogo != null ? base64Encode(_companyLogo!) : null,
    };

    List<String> existing = prefs.getStringList('savedCards') ?? [];
    existing.add(jsonEncode(cardData));
    await prefs.setStringList('savedCards', existing);
  }

  void _submitForm() async {
    if (_formKey.currentState!.validate()) {
      await _saveCardData();
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => Generated(
            name: name,
            phone: phone,
            cmp: cmp,
            email: email,
            designation: designation,
            imageBytes: _webImage,
            companyLogo: _companyLogo,
            cmpWebsite: cmpWebsite,
            bgImagePath: widget.bgImagePath,
          ),
        ),
      );
    }
  }

  Widget buildTextField({
    required String label,
    required IconData icon,
    required Function(String) onChanged,
    required String? Function(String?) validator,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Colors.white30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: TextFormField(
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.purpleAccent),
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),
          border: InputBorder.none,
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
        onChanged: onChanged,
        validator: validator,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.deepPurple, Colors.black87],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  const Text(
                    "Create Your Card",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    height: 3,
                    width: 120,
                    color: Colors.purpleAccent,
                  ),
                  const SizedBox(height: 40),

                  // Profile + Logo Preview
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      GestureDetector(
                        onTap: _pickWebImage,
                        child: CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.white24,
                          backgroundImage:
                          _webImage != null ? MemoryImage(_webImage!) : null,
                          child: _webImage == null
                              ? const Icon(Icons.person,
                              color: Colors.white70, size: 45)
                              : null,
                        ),
                      ),
                      GestureDetector(
                        onTap: _pickCompanyLogo,
                        child: CircleAvatar(
                          radius: 50,
                          backgroundColor: Colors.white24,
                          backgroundImage: _companyLogo != null
                              ? MemoryImage(_companyLogo!)
                              : null,
                          child: _companyLogo == null
                              ? const Icon(Icons.business,
                              color: Colors.white70, size: 45)
                              : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 40),

                  // Text Fields
                  buildTextField(
                    label: "Name",
                    icon: Icons.person,
                    onChanged: (val) => name = val,
                    validator: (val) => val!.isEmpty ? "Enter Name" : null,
                  ),
                  buildTextField(
                    label: "Phone",
                    icon: Icons.phone,
                    onChanged: (val) => phone = val,
                    validator: (val) => val!.isEmpty ? "Enter Phone" : null,
                  ),
                  buildTextField(
                    label: "Email",
                    icon: Icons.mail,
                    onChanged: (val) => email = val,
                    validator: (val) => val!.isEmpty ? "Enter Email" : null,
                  ),
                  buildTextField(
                    label: "Company Name",
                    icon: Icons.business,
                    onChanged: (val) => cmp = val,
                    validator: (val) =>
                    val!.isEmpty ? "Enter Company Name" : null,
                  ),
                  buildTextField(
                    label: "Company Website",
                    icon: Icons.language,
                    onChanged: (val) => cmpWebsite = val,
                    validator: (val) =>
                    val!.isEmpty ? "Enter Company Website" : null,
                  ),
                  buildTextField(
                    label: "Designation",
                    icon: Icons.work,
                    onChanged: (val) => designation = val,
                    validator: (val) =>
                    val!.isEmpty ? "Enter Designation" : null,
                  ),
                  const SizedBox(height: 40),

                  // Submit Button
                  ElevatedButton(
                    onPressed: _submitForm,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.purpleAccent,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 80, vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                      elevation: 12,
                      shadowColor: Colors.black,
                    ),
                    child: const Text(
                      "Generate Card",
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 50),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
