import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_fonts/google_fonts.dart';

class TopAnimeScreen extends StatelessWidget {
  const TopAnimeScreen({super.key});

  Stream<QuerySnapshot> getAnimeStream() {
    return FirebaseFirestore.instance.collection('anime').snapshots();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF6A5AE0), Color(0xFF232323)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'แนะนำอนิเมะ',
                  style: GoogleFonts.kanit(fontSize: 28, color: Colors.white, fontWeight: FontWeight.bold),
                ),
                Icon(Icons.star, color: Colors.yellowAccent, size: 32),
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
                  return Center(
                    child: Text('ยังไม่มีข้อมูล', style: GoogleFonts.kanit(color: Colors.white70)),
                  );
                }
                final docs = snapshot.data!.docs;
                final random = (docs..shuffle()).first;
                final anime = random.data() as Map<String, dynamic>;
                return Center(
                  child: Card(
                    elevation: 12,
                    color: Colors.white.withOpacity(0.18),
                    margin: const EdgeInsets.symmetric(vertical: 24, horizontal: 18),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                    child: Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(18),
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
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(18),
                              child: SizedBox(
                                width: MediaQuery.of(context).size.width * 0.5,
                                height: 160,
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
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
