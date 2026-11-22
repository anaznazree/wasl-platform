import 'package:flutter/material.dart';
import '../theme/wasl_colors.dart';
import '../widgets/wasl_footer.dart';

class InsightsPage extends StatelessWidget {
  final bool isArabic;
  final Function(int) onNavigate;

  const InsightsPage({
    super.key,
    required this.isArabic,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final articles = [
      {
        'tag': 'Morphology • الصرف',
        'titleEn': 'The Beauty of Arabic Trilateral Roots',
        'titleAr': 'جماليات الجذور الثلاثية في اللغة العربية',
        'summaryEn':
            'How three core consonants unlock dozens of related meanings across verbs, nouns, and places.',
        'summaryAr':
            'كيف تفتح ثلاثة حروف أصلية عشرات المعاني المترابطة بين الأفعال والأسماء.',
      },
      {
        'tag': 'Syntax • النحو',
        'titleEn': 'Why I\'rab Brings Clarity to Meaning',
        'titleAr': 'لماذا يوضّح الإعراب المعنى الدقيق للجملة؟',
        'summaryEn':
            'Understanding how vowel endings distinguish subject from object regardless of word order.',
        'summaryAr':
            'فهم كيف تميّز الحركات الإعرابية الفاعل من المفعول به مهما تغيّر ترتيب الكلمات.',
      },
      {
        'tag': 'Methodology • المنهجية',
        'titleEn': 'Bridging Classical Arabic & Modern Usage',
        'titleAr': 'الربط بين العربية الفصحى والاستخدام المعاصر',
        'summaryEn':
            'A structured look at moving from textbook rules to confident real-world communication.',
        'summaryAr':
            'نظرة منهجية للانتقال من القواعد النظرية إلى التواصل الواثق في الحياة الواقعية.',
      },
    ];

    return SingleChildScrollView(
      child: Column(
        children: [
          // Main Page Content (Constrained & Padded)
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isArabic
                          ? 'رؤى ومقالات وَصْل'
                          : 'WASL Insights & Publications',
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w800,
                        color: WaslColors.deepTeal,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      isArabic
                          ? 'مقالات لغوية وموارد بحثية واستكشافات معرفية:'
                          : 'Research-based articles, linguistic discoveries, and curated reading:',
                      style: TextStyle(
                        fontSize: 16,
                        color: WaslColors.deepTeal.withValues(alpha: 0.75),
                      ),
                    ),
                    const SizedBox(height: 32),
                    Wrap(
                      spacing: 20,
                      runSpacing: 20,
                      children: articles.map((art) {
                        return Container(
                          width: 340,
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: WaslColors.cardSurface,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                                color:
                                    WaslColors.deepTeal.withValues(alpha: 0.12)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                art['tag']!,
                                style: const TextStyle(
                                  color: WaslColors.sageGreen,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                isArabic ? art['titleAr']! : art['titleEn']!,
                                style: const TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.w800,
                                  color: WaslColors.deepTeal,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                isArabic
                                    ? art['summaryAr']!
                                    : art['summaryEn']!,
                                style: TextStyle(
                                  color: WaslColors.deepTeal
                                      .withValues(alpha: 0.78),
                                  fontSize: 14,
                                  height: 1.55,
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

          // Full-Width Footer (Outside Center & Padding)
          WaslFooter(
            isArabic: isArabic,
            onNavigate: onNavigate,
          ),
        ],
      ),
    );
  }
}