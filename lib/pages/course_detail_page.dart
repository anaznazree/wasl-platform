import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/wasl_colors.dart';
import '../data/wasl_courses.dart';

class CourseDetailPage extends StatefulWidget {
  final WaslCourse course;
  final bool isArabic;

  const CourseDetailPage({
    super.key,
    required this.course,
    required this.isArabic,
  });

  @override
  State<CourseDetailPage> createState() => _CourseDetailPageState();
}

class _CourseDetailPageState extends State<CourseDetailPage> {
  int currentLessonIndex = 0;
  int? selectedQuizOption;

  @override
  Widget build(BuildContext context) {
    final lesson = widget.course.lessons[currentLessonIndex];

    return Directionality(
      textDirection: widget.isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: WaslColors.warmIvory,
        appBar: AppBar(
          backgroundColor: WaslColors.deepTeal,
          foregroundColor: WaslColors.warmIvory,
          elevation: 0,
          title: Text(
            widget.isArabic ? widget.course.titleAr : widget.course.titleEn,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
        ),
        body: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1000),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 28, vertical: 36),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Course Header Summary
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(28),
                      decoration: BoxDecoration(
                        color: WaslColors.deepTeal,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: WaslColors.mutedGold,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              '${widget.course.level} • ${widget.course.duration}',
                              style: const TextStyle(
                                color: WaslColors.deepTeal,
                                fontWeight: FontWeight.w800,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            widget.isArabic
                                ? widget.course.titleAr
                                : widget.course.titleEn,
                            style: const TextStyle(
                              color: WaslColors.warmIvory,
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            widget.isArabic
                                ? widget.course.summaryAr
                                : widget.course.summaryEn,
                            style: TextStyle(
                              color:
                                  WaslColors.warmIvory.withValues(alpha: 0.85),
                              fontSize: 15,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 28),

                    // Lesson Selector Tabs (if course has multiple lessons)
                    Text(
                      widget.isArabic
                          ? 'الدروس المتاحة في هذا المسار:'
                          : 'SAMPLE MODULES',
                      style: const TextStyle(
                        color: WaslColors.sageGreen,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.3,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children:
                          List.generate(widget.course.lessons.length, (index) {
                        final item = widget.course.lessons[index];
                        final isSelected = currentLessonIndex == index;
                        return ChoiceChip(
                          label: Text(
                            widget.isArabic ? item.titleAr : item.titleEn,
                          ),
                          selected: isSelected,
                          selectedColor: WaslColors.deepTeal,
                          labelStyle: TextStyle(
                            color: isSelected
                                ? WaslColors.warmIvory
                                : WaslColors.deepTeal,
                            fontWeight: FontWeight.w700,
                          ),
                          onSelected: (_) {
                            setState(() {
                              currentLessonIndex = index;
                              selectedQuizOption = null;
                            });
                          },
                        );
                      }),
                    ),

                    const SizedBox(height: 28),

                    // Active Lesson Content Card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: WaslColors.cardSurface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: WaslColors.deepTeal.withValues(alpha: 0.12)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.isArabic
                                ? lesson.stepNameAr
                                : lesson.stepNameEn,
                            style: const TextStyle(
                              color: WaslColors.mutedGold,
                              fontWeight: FontWeight.w800,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            widget.isArabic ? lesson.titleAr : lesson.titleEn,
                            style: const TextStyle(
                              color: WaslColors.deepTeal,
                              fontWeight: FontWeight.w800,
                              fontSize: 24,
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Highlighted Arabic Example Box
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: WaslColors.deepTeal,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  lesson.arabicExample,
                                  textDirection: TextDirection.rtl,
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.ibmPlexSansArabic(
                                    color: WaslColors.warmIvory,
                                    fontSize: 28,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  lesson.transliteration,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: WaslColors.mutedGold,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 20),
                          Text(
                            widget.isArabic
                                ? lesson.explanationAr
                                : lesson.explanationEn,
                            style: TextStyle(
                              color: WaslColors.deepTeal.withValues(alpha: 0.88),
                              fontSize: 16,
                              height: 1.65,
                            ),
                          ),

                          const SizedBox(height: 32),
                          Divider(
                              color:
                                  WaslColors.deepTeal.withValues(alpha: 0.12)),
                          const SizedBox(height: 20),

                          // Quick Knowledge Checkpoint
                          Text(
                            widget.isArabic
                                ? 'اختبر فهمك:'
                                : 'QUICK CHECKPOINT',
                            style: const TextStyle(
                              color: WaslColors.sageGreen,
                              fontWeight: FontWeight.w800,
                              fontSize: 12,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            widget.isArabic
                                ? lesson.quizQuestionAr
                                : lesson.quizQuestionEn,
                            style: const TextStyle(
                              color: WaslColors.deepTeal,
                              fontWeight: FontWeight.w800,
                              fontSize: 17,
                            ),
                          ),
                          const SizedBox(height: 14),
                          ...List.generate(lesson.quizOptions.length, (optIdx) {
                            final isChosen = selectedQuizOption == optIdx;
                            final isCorrect =
                                optIdx == lesson.correctOptionIndex;

                            Color borderColor =
                                WaslColors.deepTeal.withValues(alpha: 0.2);
                            Color bgColor = Colors.transparent;

                            if (isChosen) {
                              borderColor = isCorrect
                                  ? const Color(0xFF2E7D32)
                                  : const Color(0xFFC62828);
                              bgColor = isCorrect
                                  ? const Color(0xFF2E7D32)
                                      .withValues(alpha: 0.1)
                                  : const Color(0xFFC62828)
                                      .withValues(alpha: 0.1);
                            }

                            return Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: InkWell(
                                onTap: () => setState(
                                    () => selectedQuizOption = optIdx),
                                borderRadius: BorderRadius.circular(10),
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 18, vertical: 14),
                                  decoration: BoxDecoration(
                                    color: bgColor,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                        color: borderColor, width: 1.5),
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        lesson.quizOptions[optIdx],
                                        style: const TextStyle(
                                          color: WaslColors.deepTeal,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 15,
                                        ),
                                      ),
                                      if (isChosen)
                                        Icon(
                                          isCorrect
                                              ? Icons.check_circle
                                              : Icons.cancel,
                                          color: isCorrect
                                              ? const Color(0xFF2E7D32)
                                              : const Color(0xFFC62828),
                                          size: 20,
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}