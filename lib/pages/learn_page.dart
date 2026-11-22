import 'package:flutter/material.dart';
import '../theme/wasl_colors.dart';
import '../widgets/wasl_footer.dart';

class LearnPage extends StatefulWidget {
  final bool isArabic;
  final Function(int) onNavigate;

  const LearnPage({
    super.key,
    required this.isArabic,
    required this.onNavigate,
  });

  @override
  State<LearnPage> createState() => _LearnPageState();
}

class _LearnPageState extends State<LearnPage> {
  String selectedLevel = 'All';

  final sampleCourses = [
    {
      'level': 'Foundation',
      'titleEn': 'Arabic Script & Phonetics',
      'titleAr': 'الحروف العربية والصوتيات',
      'duration': '4 Weeks',
    },
    {
      'level': 'Foundation',
      'titleEn': 'Essential Nominal Sentences',
      'titleAr': 'أساسيات الجملة الاسمية',
      'duration': '6 Weeks',
    },
    {
      'level': 'Intermediate',
      'titleEn': 'Verb Forms & Morphology (Sarf)',
      'titleAr': 'أوزان الأفعال وعلم الصرف',
      'duration': '8 Weeks',
    },
    {
      'level': 'Advanced',
      'titleEn': 'Classical Syntax & I\'rab Mastery',
      'titleAr': 'إتقان النحو التطبيقي والإعراب',
      'duration': '10 Weeks',
    },
    {
      'level': 'Specialist',
      'titleEn': 'Arabic Rhetoric (Al-Balaghah)',
      'titleAr': 'علوم البلاغة والبيان',
      'duration': '12 Weeks',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final levels = ['All', 'Foundation', 'Intermediate', 'Advanced', 'Specialist'];
    final filtered = selectedLevel == 'All'
        ? sampleCourses
        : sampleCourses.where((c) => c['level'] == selectedLevel).toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1100),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 32, vertical: 48),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.isArabic
                                ? 'المسارات التعليمية'
                                : 'Learning Pathways & Courses',
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w800,
                              color: WaslColors.deepTeal,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: levels.map((lvl) {
                              final active = selectedLevel == lvl;
                              return ChoiceChip(
                                label: Text(lvl),
                                selected: active,
                                selectedColor: WaslColors.deepTeal,
                                labelStyle: TextStyle(
                                  color: active
                                      ? WaslColors.warmIvory
                                      : WaslColors.deepTeal,
                                  fontWeight: FontWeight.w700,
                                ),
                                onSelected: (_) =>
                                    setState(() => selectedLevel = lvl),
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 32),
                          Wrap(
                            spacing: 20,
                            runSpacing: 20,
                            children: filtered.map((course) {
                              return Container(
                                width: 340,
                                padding: const EdgeInsets.all(24),
                                decoration: BoxDecoration(
                                  color: WaslColors.cardSurface,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                      color: WaslColors.deepTeal
                                          .withValues(alpha: 0.12)),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 4),
                                      decoration: BoxDecoration(
                                        color: WaslColors.sageGreen
                                            .withValues(alpha: 0.2),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        course['level']!,
                                        style: const TextStyle(
                                          color: WaslColors.deepTeal,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 14),
                                    Text(
                                      widget.isArabic
                                          ? course['titleAr']!
                                          : course['titleEn']!,
                                      style: const TextStyle(
                                        fontSize: 19,
                                        fontWeight: FontWeight.w800,
                                        color: WaslColors.deepTeal,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      course['duration']!,
                                      style: const TextStyle(
                                        color: WaslColors.mutedGold,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                WaslFooter(
                  isArabic: widget.isArabic,
                  onNavigate: widget.onNavigate,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}