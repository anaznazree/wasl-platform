import 'package:flutter/material.dart';
import '../theme/wasl_colors.dart';
import '../widgets/wasl_footer.dart';
import '../data/wasl_courses.dart';
import 'course_detail_page.dart';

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

  @override
  Widget build(BuildContext context) {
    final levels = ['All', 'Foundation', 'Intermediate', 'Advanced', 'Specialist'];
    final filtered = selectedLevel == 'All'
        ? waslCoursesData
        : waslCoursesData.where((c) => c.level == selectedLevel).toList();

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
                          const SizedBox(height: 8),
                          Text(
                            widget.isArabic
                                ? 'اختر أي مسار لاستعراض المنهج والدرس التفاعلي:'
                                : 'Select any course below to inspect its structured modules and interactive lesson:',
                            style: TextStyle(
                              fontSize: 16,
                              color: WaslColors.deepTeal.withValues(alpha: 0.75),
                            ),
                          ),
                          const SizedBox(height: 24),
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
                              return InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => CourseDetailPage(
                                        course: course,
                                        isArabic: widget.isArabic,
                                      ),
                                    ),
                                  );
                                },
                                borderRadius: BorderRadius.circular(14),
                                child: Container(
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 10, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: WaslColors.sageGreen
                                                  .withValues(alpha: 0.2),
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                            ),
                                            child: Text(
                                              course.level,
                                              style: const TextStyle(
                                                color: WaslColors.deepTeal,
                                                fontWeight: FontWeight.w700,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),
                                          Text(
                                            course.duration,
                                            style: const TextStyle(
                                              color: WaslColors.mutedGold,
                                              fontWeight: FontWeight.w700,
                                              fontSize: 13,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 16),
                                      Text(
                                        widget.isArabic
                                            ? course.titleAr
                                            : course.titleEn,
                                        style: const TextStyle(
                                          fontSize: 19,
                                          fontWeight: FontWeight.w800,
                                          color: WaslColors.deepTeal,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        widget.isArabic
                                            ? course.summaryAr
                                            : course.summaryEn,
                                        style: TextStyle(
                                          color: WaslColors.deepTeal
                                              .withValues(alpha: 0.75),
                                          fontSize: 13.5,
                                          height: 1.5,
                                        ),
                                      ),
                                      const SizedBox(height: 18),
                                      Row(
                                        children: [
                                          Text(
                                            widget.isArabic
                                                ? 'افتح الدرس'
                                                : 'Open Lesson',
                                            style: const TextStyle(
                                              color: WaslColors.deepTeal,
                                              fontWeight: FontWeight.w800,
                                              fontSize: 13.5,
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                          const Icon(Icons.arrow_forward,
                                              size: 16,
                                              color: WaslColors.deepTeal),
                                        ],
                                      ),
                                    ],
                                  ),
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