import 'package:flutter/material.dart';
import 'common.dart';

Widget Next(String img) {
  return Container(
    height: 260,
    width: 380,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      gradient: LinearGradient(
        colors: [Colors.deepPurple.shade400, Colors.indigo.shade900],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.4),
          blurRadius: 20,
          spreadRadius: 2,
          offset: Offset(8, 8),
        ),
      ],
      image: DecorationImage(
        image: AssetImage(img),
        fit: BoxFit.cover,
        colorFilter: ColorFilter.mode(
          Colors.black.withOpacity(0.4),
          BlendMode.darken,
        ),
      ),
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Row(
        children: [
          // Left profile section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 30),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Profile image with glow effect
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.purpleAccent.withOpacity(0.6),
                        blurRadius: 15,
                        spreadRadius: 2,
                      )
                    ],
                  ),
                  child: CircleAvatar(
                    radius: 45,
                    backgroundImage: AssetImage("assets/images/profile.JPG"),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "App Developer",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        color: Colors.black87,
                        offset: Offset(1, 1),
                        blurRadius: 4,
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Right info section
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 40, left: 8, right: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  infoTile(Icons.person, " Kashyap Nikhil"),
                  const SizedBox(height: 14),
                  infoTile(Icons.phone, " 9913162486 "),
                  const SizedBox(height: 14),
                  infoTile(Icons.mail, " nikhil6026@gmail.com "),
                  const SizedBox(height: 14),
                  infoTile(Icons.language_outlined, " KrtyaTech "),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

Widget infoTile(IconData icon, String text) {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
    margin: EdgeInsets.only(bottom: 6),
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.15),
      borderRadius: BorderRadius.circular(10),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.3),
          blurRadius: 8,
          offset: Offset(2, 4),
        )
      ],
    ),
    child: Row(
      children: [
        Icon(icon, color: Colors.purpleAccent, size: 18),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w500,
              shadows: [
                Shadow(
                  color: Colors.black,
                  blurRadius: 3,
                  offset: Offset(1, 1),
                ),
              ],
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    ),
  );
}
