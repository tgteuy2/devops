import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<int> getAnimeCount(String? email) async {
    if (email == null) return 0;
    final query = await FirebaseFirestore.instance.collection('anime').where('createdByEmail', isEqualTo: email).get();
    return query.docs.length;
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    return Scaffold(
      backgroundColor: const Color(0xFF6A5AE0),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 48,
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 48, color: Color(0xFF6A5AE0)),
            ),
            const SizedBox(height: 16),
            Text(
              user?.email ?? '',
              style: GoogleFonts.kanit(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            FutureBuilder<int>(
              future: getAnimeCount(user?.email),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return Text('กำลังโหลดข้อมูล...', style: GoogleFonts.kanit(color: Colors.white70));
                }
                return Text('จำนวน Anime ที่อัพโหลด: ${snapshot.data}', style: GoogleFonts.kanit(color: Colors.white70));
              },
            ),
          ],
        ),
      ),
    );
  }
}
