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
  int activeToolTab = 0; // 0 = I'rab, 1 = Root Explorer, 2 = Flashcards

  // --- TOOL 1 STATE: I'RAB EXPLORER ---
  int sentenceIndex = 0;
  int selectedWordIndex = 0;

  final sentences = [
    [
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
    ],
    [
      {
        'word': 'كَتَبَ',
        'root': 'ك - ت - ب',
        'roleEn': 'Past Tense Verb (Fi\'l Madi)',
        'irabEn': 'Mabni \'ala al-Fath (built on Fathah ـَ)',
        'irabAr': 'فعل ماضٍ مبني على الفتح الظاهر',
      },
      {
        'word': 'الْأُسْتَاذُ',
        'root': 'أ - س - ت - ذ',
        'roleEn': 'Subject / Doer (Fa\'il)',
        'irabEn': 'Marfu\' with Dammah (ـُ)',
        'irabAr': 'فاعل مرفوع وعلامة رفعه الضمة الظاهرة',
      },
      {
        'word': 'الدَّرْسَ',
        'root': 'د - ر - س',
        'roleEn': 'Direct Object (Maf\'ul Bihi)',
        'irabEn': 'Mansub with Fathah (ـَ)',
        'irabAr': 'مفعول به منصوب وعلامة نصبه الفتحة الظاهرة',
      },
    ],
  ];

  // --- TOOL 2 STATE: ROOT EXPLORER ---
  int selectedRootIndex = 0;

  final rootFamilies = [
    {
      'root': 'ك - ت - ب',
      'coreMeaningEn': 'Writing & Recording',
      'coreMeaningAr': 'الكتابة والتدوين',
      'derivatives': [
        {'word': 'كَتَبَ', 'pattern': 'فَعَلَ', 'meaning': 'He wrote (Verb)'},
        {'word': 'كِتَابٌ', 'pattern': 'فِعَالٌ', 'meaning': 'Book (Noun)'},
        {'word': 'كَاتِبٌ', 'pattern': 'فَاعِلٌ', 'meaning': 'Writer / Author'},
        {'word': 'مَكْتَبَةٌ', 'pattern': 'مَفْعَلَةٌ', 'meaning': 'Library / Study'},
      ],
    },
    {
      'root': 'ع - ل - م',
      'coreMeaningEn': 'Knowledge & Knowing',
      'coreMeaningAr': 'العلم والمعرفة',
      'derivatives': [
        {'word': 'عَلِمَ', 'pattern': 'فَعِلَ', 'meaning': 'He knew (Verb)'},
        {'word': 'عِلْمٌ', 'pattern': 'فِعْلٌ', 'meaning': 'Knowledge / Science'},
        {'word': 'عَالِمٌ', 'pattern': 'فَاعِلٌ', 'meaning': 'Scholar / Scientist'},
        {'word': 'مُعَلِّمٌ', 'pattern': 'مُفَعِّلٌ', 'meaning': 'Teacher / Instructor'},
      ],
    },
    {
      'root': 'ق - ر - أ',
      'coreMeaningEn': 'Reading & Reciting',
      'coreMeaningAr': 'القراءة والتلاوة',
      'derivatives': [
        {'word': 'قَرَأَ', 'pattern': 'فَعَلَ', 'meaning': 'He read (Verb)'},
        {'word': 'قِرَاءَةٌ', 'pattern': 'فِعَالَةٌ', 'meaning': 'Reading (Noun)'},
        {'word': 'قَارِئٌ', 'pattern': 'فَاعِلٌ', 'meaning': 'Reader / Reciter'},
        {'word': 'مَقْرُوءٌ', 'pattern': 'مَفْعُولٌ', 'meaning': 'Legible / Read'},
      ],
    },
  ];

  // --- TOOL 3 STATE: FLASHCARDS ---
  int flashcardIndex = 0;
  bool isCardFlipped = false;

  final flashcards = [
    {
      'arabic': 'حِكْمَةٌ',
      'translit': 'Hikmah',
      'meaningEn': 'Wisdom / Deep Insight',
      'exampleAr': 'الْحِكْمَةُ ضَالَّةُ الْمُؤْمِنِ',
    },
    {
      'arabic': 'فَصَاحَةٌ',
      'translit': 'Fasahah',
      'meaningEn': 'Eloquence & Clarity of Speech',
      'exampleAr': 'يَتَمَيَّزُ الْأَدِيبُ بِالْفَصَاحَةِ',
    },
    {
      'arabic': 'تَوَاصُلٌ',
      'translit': 'Tawasul',
      'meaningEn': 'Connection & Communication',
      'exampleAr': 'اللُّغَةُ جِسْرُ التَّوَاصُلِ',
    },
    {
      'arabic': 'إِتْقَانٌ',
      'translit': 'Itqan',
      'meaningEn': 'Mastery & Excellence',
      'exampleAr': 'نَسْعَى إِلَى إِتْقَانِ اللُّغَةِ الْعَرَبِيَّةِ',
    },
  ];

  @override
  Widget build(BuildContext context) {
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
                    constraints: const BoxConstraints(maxWidth: 1000),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 32, vertical: 48),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.isArabic
                                ? 'مختبر وَصْل اللغوي'
                                : 'WASL Interactive Lab',
                            style: const TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.w800,
                              color: WaslColors.deepTeal,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            widget.isArabic
                                ? 'أدوات تفاعلية لاستكشاف الإعراب والاشتقاق الصرفي والمفردات:'
                                : 'Explore Arabic grammar, morphological roots, and vocabulary through hands-on tools:',
                            style: TextStyle(
                              fontSize: 16,
                              color: WaslColors.deepTeal.withValues(alpha: 0.75),
                            ),
                          ),
                          const SizedBox(height: 24),

                          // Tool Switcher Pills
                          Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: [
                              _toolTabButton(
                                index: 0,
                                icon: Icons.account_tree_outlined,
                                label: widget.isArabic
                                    ? 'مستكشف الإعراب'
                                    : 'I\'rab Analyzer',
                              ),
                              _toolTabButton(
                                index: 1,
                                icon: Icons.hub_outlined,
                                label: widget.isArabic
                                    ? 'مختبر الجذور'
                                    : 'Root Explorer (Sarf)',
                              ),
                              _toolTabButton(
                                index: 2,
                                icon: Icons.style_outlined,
                                label: widget.isArabic
                                    ? 'بطاقات المفردات'
                                    : 'Vocabulary Flashcards',
                              ),
                            ],
                          ),
                          const SizedBox(height: 32),

                          // Render Active Tool
                          if (activeToolTab == 0) _buildIrabTool(),
                          if (activeToolTab == 1) _buildRootTool(),
                          if (activeToolTab == 2) _buildFlashcardTool(),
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

  Widget _toolTabButton({
    required int index,
    required IconData icon,
    required String label,
  }) {
    final isSelected = activeToolTab == index;
    return ElevatedButton.icon(
      onPressed: () => setState(() => activeToolTab = index),
      style: ElevatedButton.styleFrom(
        backgroundColor:
            isSelected ? WaslColors.deepTeal : WaslColors.cardSurface,
        foregroundColor:
            isSelected ? WaslColors.warmIvory : WaslColors.deepTeal,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(
            color: WaslColors.deepTeal.withValues(alpha: 0.15),
          ),
        ),
      ),
      icon: Icon(icon, size: 18),
      label: Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
    );
  }

  // ==========================================
  // TOOL 1: I'RAB ANALYZER
  // ==========================================
  Widget _buildIrabTool() {
    final currentSentence = sentences[sentenceIndex];
    final activeWord = currentSentence[selectedWordIndex];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              widget.isArabic
                  ? 'اضغط على أي كلمة لتحليل موقعها الإعرابي:'
                  : 'Click any word to inspect its grammatical role:',
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: WaslColors.deepTeal,
              ),
            ),
            TextButton.icon(
              onPressed: () {
                setState(() {
                  sentenceIndex = (sentenceIndex + 1) % sentences.length;
                  selectedWordIndex = 0;
                });
              },
              icon: const Icon(Icons.refresh, size: 18),
              label: Text(
                widget.isArabic ? 'جملة أخرى' : 'Next Sentence',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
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
              children: List.generate(currentSentence.length, (index) {
                final isSelected = selectedWordIndex == index;
                return InkWell(
                  onTap: () => setState(() => selectedWordIndex = index),
                  borderRadius: BorderRadius.circular(12),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 14),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? WaslColors.mutedGold
                          : WaslColors.warmIvory.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      currentSentence[index]['word']!,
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
        const SizedBox(height: 20),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: WaslColors.cardSurface,
            borderRadius: BorderRadius.circular(16),
            border:
                Border.all(color: WaslColors.deepTeal.withValues(alpha: 0.12)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${widget.isArabic ? "الجذر اللغوي:" : "Trilateral Root:"}  ${activeWord['root']}',
                style: const TextStyle(
                  color: WaslColors.sageGreen,
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 10),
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
                  color: WaslColors.deepTeal.withValues(alpha: 0.85),
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ==========================================
  // TOOL 2: TRILATERAL ROOT EXPLORER
  // ==========================================
  Widget _buildRootTool() {
    final activeRoot = rootFamilies[selectedRootIndex];
    final derivatives = activeRoot['derivatives'] as List;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: List.generate(rootFamilies.length, (idx) {
            final isSelected = selectedRootIndex == idx;
            return ChoiceChip(
              label: Text(
                rootFamilies[idx]['root'].toString(),
                style: GoogleFonts.ibmPlexSansArabic(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: isSelected
                      ? WaslColors.warmIvory
                      : WaslColors.deepTeal,
                ),
              ),
              selected: isSelected,
              selectedColor: WaslColors.deepTeal,
              onSelected: (_) => setState(() => selectedRootIndex = idx),
            );
          }),
        ),
        const SizedBox(height: 24),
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
              Text(
                widget.isArabic ? 'المعنى الجذري العام' : 'CORE SEMANTIC FIELD',
                style: const TextStyle(
                  color: WaslColors.mutedGold,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                (widget.isArabic
                        ? activeRoot['coreMeaningAr']
                        : activeRoot['coreMeaningEn'])
                    .toString(),
                style: const TextStyle(
                  color: WaslColors.warmIvory,
                  fontSize: 24,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: derivatives.map((rawItem) {
            final item = rawItem as Map;
            return Container(
              width: 220,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: WaslColors.cardSurface,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                    color: WaslColors.deepTeal.withValues(alpha: 0.12)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['word'].toString(),
                    textDirection: TextDirection.rtl,
                    style: GoogleFonts.ibmPlexSansArabic(
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: WaslColors.deepTeal,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Pattern: ${item['pattern']}',
                    style: const TextStyle(
                      color: WaslColors.sageGreen,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    item['meaning'].toString(),
                    style: TextStyle(
                      color: WaslColors.deepTeal.withValues(alpha: 0.8),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // ==========================================
  // TOOL 3: VOCABULARY FLASHCARDS
  // ==========================================
  Widget _buildFlashcardTool() {
    final card = flashcards[flashcardIndex];

    return Column(
      children: [
        InkWell(
          onTap: () => setState(() => isCardFlipped = !isCardFlipped),
          borderRadius: BorderRadius.circular(20),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: double.infinity,
            height: 280,
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: isCardFlipped
                  ? WaslColors.cardSurface
                  : WaslColors.deepTeal,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: WaslColors.deepTeal.withValues(alpha: 0.15),
                width: 1.5,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  isCardFlipped
                      ? (widget.isArabic ? 'المعنى والمثال' : 'MEANING & CONTEXT')
                      : (widget.isArabic
                          ? 'اضغط لقلب البطاقة'
                          : 'CLICK CARD TO FLIP'),
                  style: TextStyle(
                    color: isCardFlipped
                        ? WaslColors.sageGreen
                        : WaslColors.mutedGold,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.3,
                  ),
                ),
                const SizedBox(height: 20),
                if (!isCardFlipped) ...[
                  Text(
                    card['arabic']!,
                    textDirection: TextDirection.rtl,
                    style: GoogleFonts.ibmPlexSansArabic(
                      color: WaslColors.warmIvory,
                      fontSize: 48,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    card['translit']!,
                    style: TextStyle(
                      color: WaslColors.warmIvory.withValues(alpha: 0.75),
                      fontSize: 18,
                    ),
                  ),
                ] else ...[
                  Text(
                    card['meaningEn']!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: WaslColors.deepTeal,
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    card['exampleAr']!,
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.ibmPlexSansArabic(
                      color: WaslColors.deepTeal.withValues(alpha: 0.8),
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            OutlinedButton.icon(
              onPressed: () {
                setState(() {
                  flashcardIndex = (flashcardIndex - 1 + flashcards.length) %
                      flashcards.length;
                  isCardFlipped = false;
                });
              },
              icon: const Icon(Icons.arrow_back, size: 18),
              label: Text(widget.isArabic ? 'السابق' : 'Previous'),
            ),
            Text(
              '${flashcardIndex + 1} / ${flashcards.length}',
              style: const TextStyle(
                fontWeight: FontWeight.w800,
                color: WaslColors.deepTeal,
              ),
            ),
            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  flashcardIndex = (flashcardIndex + 1) % flashcards.length;
                  isCardFlipped = false;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: WaslColors.deepTeal,
                foregroundColor: WaslColors.warmIvory,
              ),
              icon: const Icon(Icons.arrow_forward, size: 18),
              label: Text(widget.isArabic ? 'التالي' : 'Next Card'),
            ),
          ],
        ),
      ],
    );
  }
}