import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/wasl_colors.dart';
import '../widgets/wasl_footer.dart';

class LabPage extends StatefulWidget {
  final bool isArabic;
  final Function(int) onNavigate;

  const LabPage({
    super.key,
    required this.isArabic,
    required this.onNavigate,
  });

  @override
  State<LabPage> createState() => _LabPageState();
}

class _LabPageState extends State<LabPage> {
  int selectedWordIndex = 0;

  final sentenceWords = [
    {
      'word': 'يَطْلُبُ',
      'root': 'ط - ل - ب',
      'roleEn': 'Present Tense Verb (Fi\'l Mudari\')',
      'irabEn': 'Marfu\' with Dammah (ـُ) at the end',
      'irabAr': 'فعل مضارع مرفوع وعلامة رفعه الضمة الظاهرة',
    },
    {
      'word': 'الطَّالِبُ',
      'root': 'ط - ل - ب',
      'roleEn': 'Subject / Doer (Fa\'il)',
      'irabEn': 'Marfu\' with Dammah (ـُ) — performs the action',
      'irabAr': 'فاعل مرفوع وعلامة رفعه الضمة الظاهرة',
    },
    {
      'word': 'الْعِلْمَ',
      'root': 'ع - ل - م',
      'roleEn': 'Direct Object (Maf\'ul Bihi)',
      'irabEn': 'Mansub with Fathah (ـَ) — receives the action',
      'irabAr': 'مفعول به منصوب وعلامة نصبه الفتحة الظاهرة',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final activeWord = sentenceWords[selectedWordIndex];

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
                    constraints: const BoxConstraints(maxWidth: 900),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 32, vertical: 48),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.isArabic
                                ? 'مختبر الإعراب التفاعلي'
                                : 'Interactive I\'rab Explorer',
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w800,
                              color: WaslColors.deepTeal,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            widget.isArabic
                                ? 'اضغط على أي كلمة في الجملة لتحليل جذرها وإعرابها:'
                                : 'Click any word in the Arabic sentence below to inspect its root and grammatical case:',
                            style: TextStyle(
                              fontSize: 16,
                              color: WaslColors.deepTeal.withValues(alpha: 0.75),
                            ),
                          ),
                          const SizedBox(height: 32),

                          // Clickable Arabic Sentence Box
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                vertical: 40, horizontal: 24),
                            decoration: BoxDecoration(
                              color: WaslColors.deepTeal,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Directionality(
                              textDirection: TextDirection.rtl,
                              child: Wrap(
                                alignment: WrapAlignment.center,
                                spacing: 20,
                                runSpacing: 16,
                                children:
                                    List.generate(sentenceWords.length, (index) {
                                  final isSelected = selectedWordIndex == index;
                                  return InkWell(
                                    onTap: () => setState(
                                        () => selectedWordIndex = index),
                                    borderRadius: BorderRadius.circular(12),
                                    child: AnimatedContainer(
                                      duration:
                                          const Duration(milliseconds: 200),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 24, vertical: 14),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? WaslColors.mutedGold
                                            : WaslColors.warmIvory
                                                .withValues(alpha: 0.08),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Text(
                                        sentenceWords[index]['word']!,
                                        style: GoogleFonts.ibmPlexSansArabic(
                                          fontSize: 36,
                                          fontWeight: FontWeight.w700,
                                          color: isSelected
                                              ? WaslColors.deepTeal
                                              : WaslColors.warmIvory,
                                        ),
                                      ),
                                    ),
                                  );
                                }),
                              ),
                            ),
                          ),

                          const SizedBox(height: 24),

                          // Grammatical Analysis Card
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(28),
                            decoration: BoxDecoration(
                              color: WaslColors.cardSurface,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                  color: WaslColors.deepTeal
                                      .withValues(alpha: 0.12)),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${widget.isArabic ? "الجذر اللغوي (Root):" : "Trilateral Root:"}  ${activeWord['root']}',
                                  style: const TextStyle(
                                    color: WaslColors.sageGreen,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 15,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  activeWord['roleEn']!,
                                  style: const TextStyle(
                                    color: WaslColors.deepTeal,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 22,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  widget.isArabic
                                      ? activeWord['irabAr']!
                                      : activeWord['irabEn']!,
                                  style: TextStyle(
                                    color: WaslColors.deepTeal
                                        .withValues(alpha: 0.85),
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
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