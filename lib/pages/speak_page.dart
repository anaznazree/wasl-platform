import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/wasl_colors.dart';
import '../widgets/wasl_footer.dart';

class SpeakPage extends StatelessWidget {
  final bool isArabic;
  final Function(int) onNavigate;

  const SpeakPage({
    super.key,
    required this.isArabic,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final scenarios = [
      {
        'level': 'Beginner',
        'titleEn': 'Greetings & Introductions',
        'titleAr': 'التحية والتعارف',
        'phraseAr': 'السَّلَامُ عَلَيْكُمْ، كَيْفَ حَالُكَ؟',
        'phraseEn': 'Peace be upon you, how are you?',
      },
      {
        'level': 'Intermediate',
        'titleEn': 'Academic & Campus Dialogue',
        'titleAr': 'الحوار الجامعي والأكاديمي',
        'phraseAr': 'أَدْرُسُ اللُّغَةَ الْعَرَبِيَّةَ فِي الْجَامِعَةِ.',
        'phraseEn': 'I study the Arabic language at the university.',
      },
      {
        'level': 'Advanced',
        'titleEn': 'Public Speaking & Debate',
        'titleAr': 'الخطابة والمناظرة',
        'phraseAr': 'إِنَّ اللُّغَةَ مِفْتَاحُ الْفَهْمِ وَالتَّوَاصُلِ.',
        'phraseEn': 'Indeed, language is the key to understanding and connection.',
      },
    ];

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
                            isArabic
                                ? 'وَصْل المحادثة والنطق'
                                : 'WASL Speak & Pronunciation',
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w800,
                              color: WaslColors.deepTeal,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            isArabic
                                ? 'تدرّب على المحادثات الواقعية ومخارج الحروف والخطابة:'
                                : 'Practice real-world conversations, pronunciation, and structured expression:',
                            style: TextStyle(
                              fontSize: 16,
                              color: WaslColors.deepTeal.withValues(alpha: 0.75),
                            ),
                          ),
                          const SizedBox(height: 32),
                          Wrap(
                            spacing: 20,
                            runSpacing: 20,
                            children: scenarios.map((item) {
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
                                    Text(
                                      item['level']!,
                                      style: const TextStyle(
                                        color: WaslColors.mutedGold,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 12,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      isArabic
                                          ? item['titleAr']!
                                          : item['titleEn']!,
                                      style: const TextStyle(
                                        fontSize: 19,
                                        fontWeight: FontWeight.w800,
                                        color: WaslColors.deepTeal,
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.all(14),
                                      decoration: BoxDecoration(
                                        color: WaslColors.deepTeal,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        item['phraseAr']!,
                                        textDirection: TextDirection.rtl,
                                        style: GoogleFonts.ibmPlexSansArabic(
                                          color: WaslColors.warmIvory,
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      item['phraseEn']!,
                                      style: TextStyle(
                                        color: WaslColors.deepTeal
                                            .withValues(alpha: 0.75),
                                        fontSize: 13.5,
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
                  isArabic: isArabic,
                  onNavigate: onNavigate,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}