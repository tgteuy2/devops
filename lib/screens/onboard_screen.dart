import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;
// ignore: undefined_prefixed_name
import 'dart:ui' as ui;

class OnboardScreen extends StatefulWidget {
  final VoidCallback? onFinish;
  const OnboardScreen({Key? key, this.onFinish}) : super(key: key);

  @override
  State<OnboardScreen> createState() => _OnboardScreenState();
}

class _OnboardScreenState extends State<OnboardScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<Map<String, String>> _slides = [
    {
      'title': 'ยินดีต้อนรับ',
      'desc': 'สู่ AnimeHub! แอปแนะนำอนิเมะใหม่ ๆ สำหรับทุกคน',
      'image': 'lib/images/bocchi.jpg',
      'color1': '8e2de2',
      'color2': '4a00e0',
    },
    {
      'title': 'เว็บของเรามีอะไร?',
      'desc': 'รวมข้อมูลอนิเมะยอดนิยม รีวิว ข่าวสาร และแนะนำอนิเมะใหม่ ๆ',
      'image': 'lib/images/silen.jpg',
      'color1': 'ff512f',
      'color2': 'dd2476',
    },
    {
      'title': 'ขอให้สนุกกับเว็บ!',
      'desc': 'ค้นหาและติดตามอนิเมะที่คุณชื่นชอบได้เลย',
      'image': 'lib/images/docs.jpg',
      'color1': '11998e',
      'color2': '38ef7d',
    },
  ];

  void _nextPage() {
    if (_currentPage < _slides.length - 1) {
      _pageController.nextPage(duration: const Duration(milliseconds: 400), curve: Curves.easeInOutCubic);
    } else {
      if (widget.onFinish != null) widget.onFinish!();
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Animated gradient background
          AnimatedContainer(
            duration: const Duration(milliseconds: 600),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(int.parse('0xff${_slides[_currentPage]['color1']}')),
                  Color(int.parse('0xff${_slides[_currentPage]['color2']}')),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 24),
                // Logo or App Name
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.movie_filter, color: Colors.white, size: 36),
                    const SizedBox(width: 10),
                    Text('AnimeHub',
                      style: GoogleFonts.kanit(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1.2,
                        shadows: [Shadow(color: Colors.black26, blurRadius: 8)],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: _slides.length,
                    onPageChanged: (i) => setState(() => _currentPage = i),
                    itemBuilder: (context, i) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
                        child: Center(
                          child: Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.13),
                              borderRadius: BorderRadius.circular(32),
                              border: Border.all(color: Colors.white24, width: 1.5),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 18,
                                  offset: Offset(0, 8),
                                ),
                              ],
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(22),
                                  child: Image.asset(
                                    _slides[i]['image']!,
                                    height: 180,
                                    width: double.infinity,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(height: 28),
                                AnimatedDefaultTextStyle(
                                  duration: const Duration(milliseconds: 400),
                                  style: GoogleFonts.kanit(
                                    fontSize: _currentPage == i ? 30 : 22,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                    letterSpacing: 1.2,
                                    shadows: [Shadow(color: Colors.black26, blurRadius: 8)],
                                  ),
                                  child: Text(_slides[i]['title']!),
                                ),
                                const SizedBox(height: 16),
                                AnimatedOpacity(
                                  duration: const Duration(milliseconds: 400),
                                  opacity: _currentPage == i ? 1 : 0.5,
                                  child: Text(
                                    _slides[i]['desc']!,
                                    style: GoogleFonts.kanit(
                                      fontSize: 18,
                                      color: Colors.white.withOpacity(0.95),
                                      shadows: [Shadow(color: Colors.black12, blurRadius: 4)],
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(_slides.length, (i) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 18),
                    width: _currentPage == i ? 28 : 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: _currentPage == i ? Colors.white : Colors.white38,
                      borderRadius: BorderRadius.circular(6),
                      boxShadow: _currentPage == i ? [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 6,
                          offset: Offset(0, 2),
                        )
                      ] : [],
                    ),
                  )),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 32.0),
                  child: GestureDetector(
                    onTap: _nextPage,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: 220,
                      height: 54,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(int.parse('0xff${_slides[_currentPage]['color2']}')),
                            Color(int.parse('0xff${_slides[_currentPage]['color1']}')),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(30),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 8,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Center(
                        child: Text(
                          _currentPage == _slides.length - 1 ? 'เข้าสู่เว็บไซต์' : 'ถัดไป',
                          style: GoogleFonts.kanit(
                            fontSize: 22,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.1,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Skip button (top right)
          Positioned(
            top: 32,
            right: 24,
            child: GestureDetector(
              onTap: () {
                _pageController.animateToPage(
                  _slides.length - 1,
                  duration: const Duration(milliseconds: 500),
                  curve: Curves.easeInOutCubic,
                );
              },
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(int.parse('0xff${_slides[_currentPage]['color2']}')),
                      Color(int.parse('0xff${_slides[_currentPage]['color1']}')),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.fast_forward, color: Colors.white, size: 22),
                    const SizedBox(width: 8),
                    Text(
                      'ข้าม',
                      style: GoogleFonts.kanit(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 1.1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
