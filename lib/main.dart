import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'theme/wasl_colors.dart';
import 'data/wasl_courses.dart';
import 'pages/home_page.dart';
import 'pages/learn_page.dart';
import 'pages/lab_page.dart';
import 'pages/speak_page.dart';
import 'pages/insights_page.dart';
import 'pages/dashboard_page.dart';
import 'pages/course_detail_page.dart';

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

  void _openSearchDialog(BuildContext context) {
    String query = '';
    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            final matches = waslCoursesData.where((c) {
              final q = query.toLowerCase();
              return c.titleEn.toLowerCase().contains(q) ||
                  c.titleAr.contains(query) ||
                  c.level.toLowerCase().contains(q);
            }).toList();

            return AlertDialog(
              backgroundColor: WaslColors.warmIvory,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              title: Text(
                isArabic ? 'البحث في منظومة وَصْل' : 'Search WASL Ecosystem',
                style: const TextStyle(
                  color: WaslColors.deepTeal,
                  fontWeight: FontWeight.w800,
                ),
              ),
              content: SizedBox(
                width: 460,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      autofocus: true,
                      onChanged: (val) => setDialogState(() => query = val),
                      decoration: InputDecoration(
                        hintText: isArabic
                            ? 'ابحث عن دورة أو مستوى...'
                            : 'Search courses, grammar, or pathways...',
                        prefixIcon: const Icon(Icons.search,
                            color: WaslColors.deepTeal),
                        filled: true,
                        fillColor: WaslColors.cardSurface,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    ...matches.map((course) {
                      return ListTile(
                        title: Text(
                          isArabic ? course.titleAr : course.titleEn,
                          style: const TextStyle(
                            color: WaslColors.deepTeal,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        subtitle: Text('${course.level} • ${course.duration}'),
                        trailing: const Icon(Icons.arrow_forward, size: 16),
                        onTap: () {
                          Navigator.pop(ctx);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CourseDetailPage(
                                course: course,
                                isArabic: isArabic,
                              ),
                            ),
                          );
                        },
                      );
                    }),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final activeFontFamily = isArabic
        ? GoogleFonts.ibmPlexSansArabic().fontFamily
        : GoogleFonts.manrope().fontFamily;

    return MaterialApp(
      title: 'WASL (وَصْل) | Connect with Arabic',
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
      home: Builder(
        builder: (scaffoldContext) => Directionality(
          textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
          child: Scaffold(
            body: Column(
              children: [
                _buildNavbar(scaffoldContext),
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
                      DashboardPage(isArabic: isArabic, onNavigate: changePage),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavbar(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: WaslColors.warmIvory,
        border: Border(
          bottom: BorderSide(color: WaslColors.deepTeal.withValues(alpha: 0.12)),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 20,
            runSpacing: 12,
            children: [
              // Brand Logo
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

              // Center Navigation Links
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _navItem(isArabic ? 'التعلّم' : 'Learn', 1),
                  const SizedBox(width: 22),
                  _navItem(isArabic ? 'المختبر' : 'Lab', 2),
                  const SizedBox(width: 22),
                  _navItem(isArabic ? 'التواصل' : 'Speak', 3),
                  const SizedBox(width: 22),
                  _navItem(isArabic ? 'المعرفة' : 'Insights', 4),
                ],
              ),

              // Right Actions: Search + Language Toggle + Demo Dashboard
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () => _openSearchDialog(context),
                    icon: const Icon(Icons.search, color: WaslColors.deepTeal),
                    tooltip: isArabic ? 'بحث' : 'Search',
                  ),
                  const SizedBox(width: 6),
                  OutlinedButton.icon(
                    onPressed: toggleLanguage,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: WaslColors.deepTeal,
                      side: BorderSide(
                          color: WaslColors.deepTeal.withValues(alpha: 0.35)),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    icon: const Icon(Icons.language, size: 16),
                    label: Text(
                      isArabic ? 'EN' : 'عربي',
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () => changePage(5),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: WaslColors.deepTeal,
                      foregroundColor: WaslColors.warmIvory,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      isArabic ? 'لوحة المتعلّم' : 'Learner Demo',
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