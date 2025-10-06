import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:ui';
import 'onboard_screen.dart';
import 'login_screen.dart';
import 'register_screen.dart'; // <-- Import RegisterScreen
import 'setting_screen.dart';
import 'profile_screen.dart';
import 'notification_screen.dart';
import 'top_anime_screen.dart';

// --- Widget สำหรับหน้า Home (Anime List) ---
class AnimeListScreen extends StatelessWidget {
  // ดึงข้อมูลจาก Firestore collection 'anime'
  Stream<QuerySnapshot> getAnimeStream() {
    return FirebaseFirestore.instance.collection('anime').snapshots();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF232323),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Anime List',
                  style: TextStyle(fontSize: 28, color: Colors.white, fontWeight: FontWeight.bold),
                ),
                Icon(Icons.search, color: Colors.white, size: 28),
              ],
            ),
          ),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: getAnimeStream(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(
                    child: Text('ไม่มีข้อมูล Anime', style: TextStyle(color: Colors.white70)),
                  );
                }
                final docs = snapshot.data!.docs;
                return GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.7,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: docs.length,
                  itemBuilder: (context, index) {
                    final anime = docs[index].data() as Map<String, dynamic>;
                    final docId = docs[index].id;
                    return InkWell(
                      borderRadius: BorderRadius.circular(24),
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return Dialog(
                              backgroundColor: Color(0xFF232323),
                              insetPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 32),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                              child: Container(
                                width: MediaQuery.of(context).size.width * 0.95,
                                padding: EdgeInsets.all(18),
                                child: SingleChildScrollView(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(18),
                                        child: SizedBox(
                                          width: double.infinity,
                                          height: 320,
                                          child: anime['image'] != null && anime['image'].toString().startsWith('http')
                                              ? Image.network(anime['image'], fit: BoxFit.cover)
                                              : Image.asset(anime['image'] ?? '', fit: BoxFit.cover),
                                        ),
                                      ),
                                      const SizedBox(height: 18),
                                      Text(anime['title'] ?? '-', style: GoogleFonts.kanit(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 28, shadows: [Shadow(color: Colors.black45, blurRadius: 8)])),
                                      const SizedBox(height: 8),
                                      Text('ปี: ${anime['year'] ?? '-'}', style: GoogleFonts.kanit(color: Colors.white.withOpacity(0.85), fontSize: 18)),
                                      Text('เรตติ้ง: ${anime['rating'] ?? '-'}', style: GoogleFonts.kanit(color: Colors.white.withOpacity(0.85), fontSize: 18)),
                                      if (anime['description'] != null)
                                        Padding(
                                          padding: const EdgeInsets.only(top: 8.0),
                                          child: Text('รายละเอียด: ${anime['description']}', style: GoogleFonts.kanit(color: Colors.white70)),
                                        ),
                                      const SizedBox(height: 12),
                                      Align(
                                        alignment: Alignment.centerRight,
                                        child: TextButton(
                                          onPressed: () => Navigator.of(context).pop(),
                                          child: Text('ปิด', style: GoogleFonts.kanit(color: Color(0xFF6A5AE0))),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        );
                      },
                      child: Card(
                        elevation: 10,
                        color: Colors.white.withOpacity(0.18),
                        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(24),
                            gradient: LinearGradient(
                              colors: [Color(0xFF6A5AE0).withOpacity(0.22), Color(0xFF232323).withOpacity(0.92)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.22),
                                blurRadius: 18,
                                offset: Offset(0, 8),
                              ),
                            ],
                          ),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: double.infinity,
                                  height: 160,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(24),
                                      topRight: Radius.circular(24),
                                    ),
                                    child: anime['image'] != null && anime['image'].toString().startsWith('http')
                                        ? Image.network(
                                            anime['image'],
                                            fit: BoxFit.cover,
                                          )
                                        : Image.asset(
                                            anime['image'] ?? '',
                                            fit: BoxFit.cover,
                                          ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                                  child: Text(
                                    anime['title'] ?? '',
                                    style: GoogleFonts.kanit(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      fontSize: 20,
                                      shadows: [Shadow(color: Colors.black45, blurRadius: 8)],
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                  child: Text(
                                    'ปี: ${anime['year'] ?? '-'} | เรตติ้ง: ${anime['rating'] ?? '-'}',
                                    style: GoogleFonts.kanit(color: Colors.white.withOpacity(0.85), fontSize: 14),
                                  ),
                                ),
                                if (FirebaseAuth.instance.currentUser != null)
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8.0, right: 8.0, top: 8.0, bottom: 8.0),
                                    child: Align(
                                      alignment: Alignment.centerRight,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Colors.redAccent.withOpacity(0.12),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: IconButton(
                                          icon: Icon(Icons.delete, color: Colors.redAccent, size: 26),
                                          tooltip: 'ลบ Anime นี้',
                                          onPressed: () async {
                                            await FirebaseFirestore.instance.collection('anime').doc(docId).delete();
                                          },
                                        ),
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _children = [
    AnimeListScreen(),
    TopAnimeScreen(),
    SettingScreen(),
    ProfileScreen(),
    NotificationScreen(),
  ];

  void onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  void _handleLogin() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }

  void _handleLogout() async {
    await FirebaseAuth.instance.signOut();
    setState(() {
      // No need to update _loggedIn; just trigger rebuild if needed
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    return Scaffold(
  backgroundColor: const Color(0xFF181A20),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(80),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF6A5AE0), Color(0xFF232323)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.18),
                blurRadius: 16,
                offset: Offset(0, 4),
              ),
            ],
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.18),
                            shape: BoxShape.circle,
                            boxShadow: [BoxShadow(color: Colors.white24, blurRadius: 8)],
                          ),
                          padding: const EdgeInsets.all(8),
                          child: Icon(Icons.movie, color: Colors.white, size: 32),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          'Anime Home',
                          style: GoogleFonts.kanit(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 28,
                            shadows: [Shadow(color: Colors.black26, blurRadius: 8)],
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        const SizedBox(width: 5.0),
                        if (user == null)
                                  ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF6A5AE0),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      elevation: 0,
                                    ),
                                    onPressed: _handleLogin,
                                    icon: const Icon(Icons.login, color: Colors.white),
                                    label: Text('Login', style: GoogleFonts.kanit(color: Colors.white, fontWeight: FontWeight.bold)),
                                  )
                        else
                          Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                child: Text(
                                  user.email ?? '',
                                  style: GoogleFonts.kanit(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.logout, color: Colors.white),
                                tooltip: 'ออกจากระบบ',
                                onPressed: _handleLogout,
                              ),
                            ],
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 350),
        transitionBuilder: (child, animation) => FadeTransition(opacity: animation, child: child),
        child: _children[_currentIndex],
      ),
      floatingActionButton: FirebaseAuth.instance.currentUser == null
          ? null
          : FloatingActionButton(
              backgroundColor: const Color(0xFFEC5FD5),
              child: const Icon(Icons.add, color: Colors.white, size: 32),
              onPressed: () {
                final user = FirebaseAuth.instance.currentUser;
                showDialog(
                  context: context,
                  builder: (context) {
                    final _titleController = TextEditingController();
                    final _yearController = TextEditingController();
                    final _ratingController = TextEditingController();
                    final _imageController = TextEditingController();
                    return AlertDialog(
                      backgroundColor: const Color(0xFF232323),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                      title: Text('เพิ่ม Anime', style: GoogleFonts.kanit(color: Color(0xFFEC5FD5), fontWeight: FontWeight.bold)),
                      content: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextField(
                              controller: _titleController,
                              style: const TextStyle(color: Colors.white),
                              decoration: InputDecoration(
                                labelText: 'ชื่อ Anime',
                                labelStyle: const TextStyle(color: Colors.white70),
                              ),
                            ),
                            TextField(
                              controller: _yearController,
                              style: const TextStyle(color: Colors.white),
                              decoration: InputDecoration(
                                labelText: 'ปี',
                                labelStyle: const TextStyle(color: Colors.white70),
                              ),
                            ),
                            TextField(
                              controller: _ratingController,
                              style: const TextStyle(color: Colors.white),
                              decoration: InputDecoration(
                                labelText: 'เรตติ้ง',
                                labelStyle: const TextStyle(color: Colors.white70),
                              ),
                            ),
                            TextField(
                              controller: _imageController,
                              style: const TextStyle(color: Colors.white),
                              decoration: InputDecoration(
                                labelText: 'ลิงก์รูปภาพ (URL)',
                                labelStyle: const TextStyle(color: Colors.white70),
                              ),
                            ),
                          ],
                        ),
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text('ยกเลิก', style: GoogleFonts.kanit(color: Colors.white)),
                        ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFFEC5FD5),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          onPressed: () async {
                            if (_titleController.text.isEmpty) return;
                            await FirebaseFirestore.instance.collection('anime').add({
                              'title': _titleController.text,
                              'year': _yearController.text,
                              'rating': _ratingController.text,
                              'image': _imageController.text,
                              'createdByEmail': user!.email,
                              'createdAt': FieldValue.serverTimestamp(),
                            });
                            Navigator.pop(context);
                          },
                          child: Text('เพิ่ม', style: GoogleFonts.kanit(color: Colors.white)),
                        ),
                      ],
                    );
                  },
                );
              },
            ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF6A5AE0), Color(0xFF232323)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.18),
              blurRadius: 16,
              offset: Offset(0, -4),
            ),
          ],
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: BottomNavigationBar(
              onTap: onTabTapped,
              currentIndex: _currentIndex,
              items: [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home, size: 32.0, color: _currentIndex == 0 ? Color(0xFFEC5FD5) : Colors.white70),
                  label: 'Home',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.star, size: 32.0, color: _currentIndex == 1 ? Colors.yellowAccent : Colors.white70),
                  label: 'แนะนำ',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.settings, size: 32.0, color: _currentIndex == 2 ? Color(0xFFEC5FD5) : Colors.white70),
                  label: 'Settings',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.person, size: 32.0, color: _currentIndex == 3 ? Color(0xFFEC5FD5) : Colors.white70),
                  label: 'Profile',
                ),
                BottomNavigationBarItem(
                  icon: Stack(
                    children: [
                      Icon(Icons.notifications, size: 32.0, color: _currentIndex == 4 ? Color(0xFFEC5FD5) : Colors.white70),
                      Positioned(
                        right: 0,
                        top: 0,
                        child: Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Color(0xFFEC5FD5),
                            shape: BoxShape.circle,
                            boxShadow: [BoxShadow(color: Colors.white24, blurRadius: 4)],
                          ),
                          child: const Text(
                            '3',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  label: 'แจ้งเตือน',
                ),
              ],
              selectedLabelStyle: GoogleFonts.kanit(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFFEC5FD5)),
              unselectedLabelStyle: GoogleFonts.kanit(fontWeight: FontWeight.w500, fontSize: 13, color: Colors.white70),
              selectedItemColor: Color(0xFFEC5FD5),
              unselectedItemColor: Colors.white70,
              backgroundColor: Colors.transparent,
              type: BottomNavigationBarType.fixed,
              elevation: 0,
              showUnselectedLabels: true,
            ),
          ),
        ),
      ),
    );
  }
}