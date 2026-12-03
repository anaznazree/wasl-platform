class LessonItem {
  final String stepNameEn;
  final String stepNameAr;
  final String titleEn;
  final String titleAr;
  final String arabicExample;
  final String transliteration;
  final String explanationEn;
  final String explanationAr;
  final String quizQuestionEn;
  final String quizQuestionAr;
  final List<String> quizOptions;
  final int correctOptionIndex;

  const LessonItem({
    required this.stepNameEn,
    required this.stepNameAr,
    required this.titleEn,
    required this.titleAr,
    required this.arabicExample,
    required this.transliteration,
    required this.explanationEn,
    required this.explanationAr,
    required this.quizQuestionEn,
    required this.quizQuestionAr,
    required this.quizOptions,
    required this.correctOptionIndex,
  });
}

class WaslCourse {
  final String id;
  final String level;
  final String titleEn;
  final String titleAr;
  final String summaryEn;
  final String summaryAr;
  final String duration;
  final int moduleCount;
  final List<LessonItem> lessons;

  const WaslCourse({
    required this.id,
    required this.level,
    required this.titleEn,
    required this.titleAr,
    required this.summaryEn,
    required this.summaryAr,
    required this.duration,
    required this.moduleCount,
    required this.lessons,
  });
}

const List<WaslCourse> waslCoursesData = [
  WaslCourse(
    id: 'foundation-1',
    level: 'Foundation',
    titleEn: 'Arabic Script & Phonetics',
    titleAr: 'الحروف العربية والصوتيات',
    summaryEn:
        'Master the 28 Arabic letters, articulation points (Makharij), and short/long vowel markings.',
    summaryAr:
        'إتقان الحروف العربية الثمانية والعشرين ومخارجها والحركات القصيرة والطويلة.',
    duration: '4 Weeks',
    moduleCount: 6,
    lessons: [
      LessonItem(
        stepNameEn: '01 • Discover',
        stepNameAr: '٠١ • الاكتشاف',
        titleEn: 'Short Vowels (Al-Harakat)',
        titleAr: 'الحركات القصيرة',
        arabicExample: 'كَتَبَ — كُتِبَ — كِتَابٌ',
        transliteration: 'Kataba — Kutiba — Kitabun',
        explanationEn:
            'In Arabic, small diacritical marks above or below letters change both pronunciation and meaning: Fathah (ـَ "a"), Dammah (ـُ "u"), and Kasrah (ـِ "i").',
        explanationAr:
            'تُغيّر الحركات القصيرة فوق الحروف أو تحتها النطق والمعنى معًا: الفتحة (ـَ)، والضمة (ـُ)، والكسرة (ـِ).',
        quizQuestionEn: 'Which vowel mark produces the short "u" sound?',
        quizQuestionAr: 'أيّ حركةٍ تُعطي صوت الضم القصير؟',
        quizOptions: ['Fathah (ـَ)', 'Dammah (ـُ)', 'Kasrah (ـِ)'],
        correctOptionIndex: 1,
      ),
      LessonItem(
        stepNameEn: '02 • Understand',
        stepNameAr: '٠٢ • الفهم',
        titleEn: 'Sun & Moon Letters (Al-Shamsiyyah & Al-Qamariyyah)',
        titleAr: 'الحروف الشمسية والقمرية',
        arabicExample: 'الشَّمْسُ  |  الْقَمَرُ',
        transliteration: 'Ash-Shamsu  |  Al-Qamaru',
        explanationEn:
            'When "Al-" (ال) precedes a Sun Letter like ش, the "L" assimilates into a doubled consonant. Before a Moon Letter like ق, the "L" is pronounced clearly.',
        explanationAr:
            'عند دخول (ال) على الحرف الشمسي مثل (ش) تُدغم اللام وتُشدّد الشين، أما مع الحرف القمري مثل (ق) فتُلفظ اللام بوضوح.',
        quizQuestionEn: 'How is "الـ" pronounced in "الشَّمْسُ"?',
        quizQuestionAr: 'كيف تُنطق اللام في كلمة "الشَّمْسُ"؟',
        quizOptions: [
          'Pronounced clearly as "Al-Shams"',
          'Assimilated into "Ash-Shams"',
          'Silent without doubling',
        ],
        correctOptionIndex: 1,
      ),
    ],
  ),
  WaslCourse(
    id: 'foundation-2',
    level: 'Foundation',
    titleEn: 'Essential Nominal Sentences',
    titleAr: 'أساسيات الجملة الاسمية',
    summaryEn:
        'Construct clear descriptive sentences using Subject (Mubtada\') and Predicate (Khabar).',
    summaryAr:
        'بناء جمل وصفية واضحة باستخدام المبتدأ والخبر وتطابقهما في التذكير والتأنيث.',
    duration: '6 Weeks',
    moduleCount: 8,
    lessons: [
      LessonItem(
        stepNameEn: '01 • Discover',
        stepNameAr: '٠١ • الاكتشاف',
        titleEn: 'Mubtada\' & Khabar Structure',
        titleAr: 'تركيب المبتدأ والخبر',
        arabicExample: 'الْعِلْمُ نُورٌ',
        transliteration: 'Al-\'Ilmu Nurun (Knowledge is light)',
        explanationEn:
            'Arabic does not use a separate word for "is" in present-tense nominal sentences. A definite noun (الْعِلْمُ) paired with an indefinite predicate (نُورٌ) forms a complete sentence.',
        explanationAr:
            'تتكون الجملة الاسمية من مبتدأ مرفوع (الْعِلْمُ) وخبر مرفوع (نُورٌ) ليُتمّا معًا معنىً مفيدًا دون الحاجة لفعل ربط.',
        quizQuestionEn: 'What role does "نُورٌ" play in "الْعِلْمُ نُورٌ"?',
        quizQuestionAr: 'ما الموقع الإعرابي لكلمة "نُورٌ" في جملة "الْعِلْمُ نُورٌ"؟',
        quizOptions: ['Mubtada\' (Subject)', 'Khabar (Predicate)', 'Fi\'l (Verb)'],
        correctOptionIndex: 1,
      ),
    ],
  ),
  WaslCourse(
    id: 'intermediate-1',
    level: 'Intermediate',
    titleEn: 'Verb Forms & Morphology (Sarf)',
    titleAr: 'أوزان الأفعال وعلم الصرف',
    summaryEn:
        'Explore how trilateral roots expand into the ten classical verb patterns (Awzan).',
    summaryAr:
        'استكشاف كيفية اشتقاق الأوزان الصرفية المختلفة من الجذر الثلاثي وتغيّر دلالاتها.',
    duration: '8 Weeks',
    moduleCount: 10,
    lessons: [
      LessonItem(
        stepNameEn: '03 • Connect',
        stepNameAr: '٠٣ • الربط',
        titleEn: 'From Root (ع - ل - م) to Derived Forms',
        titleAr: 'الاشتقاق من الجذر (ع - ل - م)',
        arabicExample: 'عَلِمَ (knew)  →  عَلَّمَ (taught)  →  تَعَلَّمَ (learned)',
        transliteration: '\'Alima  →  \'Allama  →  Ta\'allama',
        explanationEn:
            'By doubling the middle radical (Form II: فَعَّلَ), an intransitive action becomes causative ("to teach"). Adding تَـ (Form V: تَفَعَّلَ) makes it reflexive ("to learn").',
        explanationAr:
            'بتضعيف عين الفعل (فَعَّلَ) يتحول المعنى إلى التعدية (عَلَّمَ)، وبزيادة التاء (تَفَعَّلَ) يدل على المطاوعة والتدرج (تَعَلَّمَ).',
        quizQuestionEn: 'Which pattern means "to teach"?',
        quizQuestionAr: 'أيّ صيغة تدلّ على معنى التعليم؟',
        quizOptions: ['عَلِمَ', 'عَلَّمَ', 'تَعَلَّمَ'],
        correctOptionIndex: 1,
      ),
    ],
  ),
  WaslCourse(
    id: 'advanced-1',
    level: 'Advanced',
    titleEn: 'Classical Syntax & I\'rab Mastery',
    titleAr: 'إتقان النحو التطبيقي والإعراب',
    summaryEn:
        'Analyze complex literary clauses, grammatical governors (Awamil), and case endings.',
    summaryAr:
        'تحليل التراكيب الأدبية المعقدة والعوامل النحوية وعلامات الإعراب الأصلية والفرعية.',
    duration: '10 Weeks',
    moduleCount: 12,
    lessons: [
      LessonItem(
        stepNameEn: '04 • Express',
        stepNameAr: '٠٤ • التعبير',
        titleEn: 'Inna and Her Sisters (إِنَّ وَأَخَوَاتُهَا)',
        titleAr: 'إِنَّ وأخواتها في التوكيد',
        arabicExample: 'إِنَّ الصَّبْرَ مِفْتَاحُ الْفَرَجِ',
        transliteration: 'Inna as-Sabra Miftahu al-Faraji',
        explanationEn:
            'Particles like إِنَّ (Indeed) enter a nominal sentence, placing the subject (اسم إِنَّ) in the accusative Mansub case (ـَ) while keeping the predicate Marfu\' (ـُ).',
        explanationAr:
            'تدخل (إِنَّ) على الجملة الاسمية فتفيد التوكيد، وتنصب المبتدأ ويُسمّى اسمها (الصَّبْرَ)، وترفع الخبر ويُسمّى خبرها (مِفْتَاحُ).',
        quizQuestionEn: 'What case ending does "الصَّبْرَ" take after "إِنَّ"?',
        quizQuestionAr: 'ما علامة إعراب كلمة "الصَّبْرَ" بعد "إِنَّ"؟',
        quizOptions: ['Dammah (Marfu\')', 'Fathah (Mansub)', 'Kasrah (Majrur)'],
        correctOptionIndex: 1,
      ),
    ],
  ),
  WaslCourse(
    id: 'specialist-1',
    level: 'Specialist',
    titleEn: 'Arabic Rhetoric (Al-Balaghah)',
    titleAr: 'علوم البلاغة والبيان',
    summaryEn:
        'Study metaphor (Isti\'arah), simile (Tashbih), and eloquence in classical Arabic prose.',
    summaryAr:
        'دراسة الاستعارة والتشبيه وعلم المعاني والبديع في النصوص العربية البليغة.',
    duration: '12 Weeks',
    moduleCount: 12,
    lessons: [
      LessonItem(
        stepNameEn: '05 • Master',
        stepNameAr: '٠٥ • التمكّن',
        titleEn: 'Components of Simile (أَرْكَانُ التَّشْبِيهِ)',
        titleAr: 'أركان التشبيه البليغ',
        arabicExample: 'الْوَقْتُ كَالسَّيْفِ إِنْ لَمْ تَقْطَعْهُ قَطَعَكَ',
        transliteration: 'Al-Waqtu kas-Sayfi in lam taqta\'hu qata\'aka',
        explanationEn:
            'Time (المشبّه) is compared to a sword (المشبّه به) using the particle كَـ (أداة التشبيه) to convey sharpness and irreversibility.',
        explanationAr:
            'شُبّه الوقتُ (المشبّه) بالسيفِ (المشبّه به) باستخدام أداة التشبيه (الكاف) للدلالة على الحسم وسرعة الانقضاء.',
        quizQuestionEn: 'In "الْوَقْتُ كَالسَّيْفِ", what is the particle of comparison?',
        quizQuestionAr: 'ما أداة التشبيه في قولهم: "الْوَقْتُ كَالسَّيْفِ"؟',
        quizOptions: ['الْوَقْتُ', 'كَـ (الكاف)', 'السَّيْفِ'],
        correctOptionIndex: 1,
      ),
    ],
  ),
];