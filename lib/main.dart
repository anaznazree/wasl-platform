import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'theme/wasl_colors.dart';
import 'pages/home_page.dart';
import 'pages/learn_page.dart';
import 'pages/lab_page.dart';
import 'pages/speak_page.dart';     // 1. Add your 4th page import
import 'pages/insights_page.dart';  // 2. Add your 5th page import

void main() {
  runApp(const WaslApp());
}

class WaslApp extends StatefulWidget {
  const WaslApp({super.key});

  @override
  State<WaslApp> createState() => _WaslAppState();
}

class _WaslAppState extends State<WaslApp> {
  bool isArabic = false;
  int currentPageIndex = 0;

  void toggleLanguage() {
    setState(() {
      isArabic = !isArabic;
    });
  }

  void changePage(int index) {
    setState(() {
      currentPageIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final activeFontFamily = isArabic
        ? GoogleFonts.ibmPlexSansArabic().fontFamily
        : GoogleFonts.manrope().fontFamily;

    return MaterialApp(
      title: 'WASL | وَصْل',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: WaslColors.warmIvory,
        fontFamily: activeFontFamily,
        colorScheme: ColorScheme.fromSeed(
          seedColor: WaslColors.deepTeal,
          primary: WaslColors.deepTeal,
          secondary: WaslColors.sageGreen,
          surface: WaslColors.warmIvory,
        ),
        useMaterial3: true,
      ),
      home: Directionality(
        textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
        child: Scaffold(
          body: Column(
            children: [
              _buildNavbar(),
              Expanded(
                child: IndexedStack(
  index: currentPageIndex,
  children: [
    HomePage(
      isArabic: isArabic,
      onExploreTap: () => changePage(1),
      onLabTap: () => changePage(2),
      onSpeakTap: () => changePage(3),
      onProTap: () => changePage(1),
      onInsightsTap: () => changePage(4),
      onNavigate: changePage,
    ),
    LearnPage(isArabic: isArabic, onNavigate: changePage),
    LabPage(isArabic: isArabic, onNavigate: changePage),
    SpeakPage(isArabic: isArabic, onNavigate: changePage),
    InsightsPage(isArabic: isArabic, onNavigate: changePage),
  ],
),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavbar() {
    return Container(
      decoration: BoxDecoration(
        color: WaslColors.warmIvory,
        border: Border(
          bottom: BorderSide(color: WaslColors.deepTeal.withValues(alpha: 0.12)),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Brand Logo (Index 0 = Home)
              InkWell(
                onTap: () => changePage(0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'وَصْل',
                      style: GoogleFonts.ibmPlexSansArabic(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: WaslColors.deepTeal,
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        '•',
                        style: TextStyle(
                          fontSize: 18,
                          color: WaslColors.mutedGold,
                        ),
                      ),
                    ),
                    Text(
                      'WASL',
                      style: GoogleFonts.manrope(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: WaslColors.deepTeal,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ],
                ),
              ),

              // Navigation Links & Language Toggle
              Row(
                children: [
                  _navItem(isArabic ? 'التعلّم' : 'Learn', 1),
                  const SizedBox(width: 24),
                  _navItem(isArabic ? 'المختبر' : 'Lab', 2),
                  const SizedBox(width: 24),
                  _navItem(isArabic ? 'التواصل' : 'Speak', 3),
                  const SizedBox(width: 24),
                  _navItem(isArabic ? 'المعرفة' : 'Insights', 4),
                  const SizedBox(width: 28),
                  OutlinedButton.icon(
                    onPressed: toggleLanguage,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: WaslColors.deepTeal,
                      side: const BorderSide(color: WaslColors.deepTeal),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    icon: const Icon(Icons.language, size: 16),
                    label: Text(
                      isArabic ? 'English' : 'EN / عربي',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(String title, int index) {
    final bool isSelected = currentPageIndex == index;
    return InkWell(
      onTap: () => changePage(index),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 15,
            fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
            color: isSelected
                ? WaslColors.deepTeal
                : WaslColors.deepTeal.withValues(alpha: 0.65),
          ),
        ),
      ),
    );
  }
}