import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  bool isDarkTheme = true;
  String language = 'ไทย';

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF232323), Color(0xFF6A5AE0)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
      ),
      child: ListView(
        padding: EdgeInsets.all(24),
        children: [
          Text('Settings', style: GoogleFonts.kanit(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
          SizedBox(height: 24),
          Card(
            color: Colors.white.withOpacity(0.08),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            child: SwitchListTile(
              secondary: Icon(Icons.palette, color: Color(0xFFEC5FD5)),
              title: Text('Dark Theme', style: GoogleFonts.kanit(color: Colors.white)),
              value: isDarkTheme,
              onChanged: (val) {
                setState(() {
                  isDarkTheme = val;
                });
              },
            ),
          ),
          Card(
            color: Colors.white.withOpacity(0.08),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            child: ListTile(
              leading: Icon(Icons.language, color: Color(0xFFEC5FD5)),
              title: Text('Language', style: GoogleFonts.kanit(color: Colors.white)),
              trailing: DropdownButton<String>(
                dropdownColor: Color(0xFF232323),
                value: language,
                style: GoogleFonts.kanit(color: Colors.white),
                items: ['ไทย', 'English'].map((lang) => DropdownMenuItem(
                  value: lang,
                  child: Text(lang, style: GoogleFonts.kanit(color: Colors.white)),
                )).toList(),
                onChanged: (val) {
                  setState(() {
                    language = val ?? 'ไทย';
                  });
                },
              ),
            ),
          ),
          Card(
            color: Colors.white.withOpacity(0.08),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            child: ListTile(
              leading: Icon(Icons.info, color: Color(0xFFEC5FD5)),
              title: Text('About', style: GoogleFonts.kanit(color: Colors.white)),
              trailing: Icon(Icons.arrow_forward_ios, color: Colors.white70),
              onTap: () {
                showAboutDialog(
                  context: context,
                  applicationName: 'Anime App',
                  applicationVersion: '1.0.0',
                  applicationIcon: Icon(Icons.movie, color: Color(0xFFEC5FD5)),
                  children: [Text('สร้างโดย tgteuy2', style: GoogleFonts.kanit())],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
