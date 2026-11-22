import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/wasl_colors.dart';
import '../widgets/wasl_footer.dart';

class HomePage extends StatelessWidget {
  final bool isArabic;
  final VoidCallback onExploreTap;
  final VoidCallback onLabTap;
  final VoidCallback onSpeakTap;
  final VoidCallback onProTap;
  final VoidCallback onInsightsTap;
  final Function(int) onNavigate;

  const HomePage({
    super.key,
    required this.isArabic,
    required this.onExploreTap,
    required this.onLabTap,
    required this.onSpeakTap,
    required this.onProTap,
    required this.onInsightsTap,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final divisions = [
      {
        'titleEn': 'WASL Learn',
        'titleAr': 'التعلّم',
        'desc': isArabic
            ? 'دورات منظمة في اللغة العربية والنحو والتواصل.'
            : 'Structured courses in Arabic language, grammar and communication.',
        'icon': Icons.menu_book_outlined,
        'badgeBg': const Color(0xFFDCE7E2),
        'iconColor': WaslColors.deepTeal,
        'onTap': onExploreTap,
      },
      {
        'titleEn': 'WASL Lab',
        'titleAr': 'المختبر اللغوي',
        'desc': isArabic
            ? 'تمارين تفاعلية في النحو والصرف والإعراب واللغة.'
            : 'Interactive grammar, morphology, i\'rab and language exercises.',
        'icon': Icons.science_outlined,
        'badgeBg': const Color(0xFFDCE7E2),
        'iconColor': WaslColors.deepTeal,
        'onTap': onLabTap,
      },
      {
        'titleEn': 'WASL Speak',
        'titleAr': 'التواصل',
        'desc': isArabic
            ? 'مهارات التحدث والاستماع والنطق والمحادثة والمناظرة.'
            : 'Speaking, listening, pronunciation, conversations and debate.',
        'icon': Icons.mic_none_outlined,
        'badgeBg': const Color(0xFFEDE4D3),
        'iconColor': const Color(0xFF8C6D3F),
        'onTap': onSpeakTap,
      },
      {
        'titleEn': 'WASL Pro',
        'titleAr': 'التمكّن',
        'desc': isArabic
            ? 'اللسانيات المتقدمة والبلاغة والترجمة والعربية التخصصية.'
            : 'Advanced linguistics, rhetoric, translation and specialist Arabic.',
        'icon': Icons.school_outlined,
        'badgeBg': const Color(0xFFEDE0DC),
        'iconColor': const Color(0xFF7D4E42),
        'onTap': onProTap,
      },
      {
        'titleEn': 'WASL Insights',
        'titleAr': 'المعرفة',
        'desc': isArabic
            ? 'مقالات ومنشورات وموارد بحثية في اللغة العربية وثقافتها.'
            : 'Articles, publications and research-based resources on Arabic language and culture.',
        'icon': Icons.layers_outlined,
        'badgeBg': const Color(0xFFDCE7E2),
        'iconColor': WaslColors.deepTeal,
        'onTap': onInsightsTap,
      },
    ];

    final methodSteps = [
      {'en': 'Discover', 'ar': 'الاكتشاف', 'icon': Icons.explore_outlined},
      {'en': 'Understand', 'ar': 'الفهم', 'icon': Icons.menu_book_outlined},
      {'en': 'Connect', 'ar': 'الربط', 'icon': Icons.link_rounded},
      {'en': 'Express', 'ar': 'التعبير', 'icon': Icons.chat_bubble_outline_rounded},
      {'en': 'Master', 'ar': 'التمكّن', 'icon': Icons.landscape_outlined},
    ];

    return SingleChildScrollView(
      child: Column(
        children: [
          // ==========================================
          // 1. FULL-WIDTH HERO BANNER (Matches Reference)
          // ==========================================
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: WaslColors.deepTeal,
            ),
            child: Stack(
              children: [
                // Optional right-side architectural image with smooth fade
                Positioned.fill(
                  child: Align(
                    alignment: isArabic
                        ? Alignment.centerLeft
                        : Alignment.centerRight,
                    child: FractionallySizedBox(
                      widthFactor: 0.55,
                      child: ShaderMask(
                        shaderCallback: (rect) {
                          return LinearGradient(
                            begin: isArabic
                                ? Alignment.centerRight
                                : Alignment.centerLeft,
                            end: isArabic
                                ? Alignment.centerLeft
                                : Alignment.centerRight,
                            colors: const [
                              Colors.transparent,
                              Colors.black87,
                            ],
                            stops: const [0.0, 0.45],
                          ).createShader(rect);
                        },
                        blendMode: BlendMode.dstIn,
                        child: Image.asset(
                          'assets/images/banner.jpg',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            // Clean subtle gradient fallback before image is added
                            return Container(
                              decoration: BoxDecoration(
                                gradient: RadialGradient(
                                  center: Alignment.center,
                                  radius: 0.9,
                                  colors: [
                                    WaslColors.sageGreen.withValues(alpha: 0.18),
                                    WaslColors.deepTeal,
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),

                // Hero Text & Buttons
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1180),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 32, vertical: 72),
                      child: SizedBox(
                        width: double.infinity,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // وَصْل • WASL Title
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  'وَصْل',
                                  style: GoogleFonts.ibmPlexSansArabic(
                                    color: WaslColors.warmIvory,
                                    fontSize: 54,
                                    fontWeight: FontWeight.w700,
                                    height: 1.1,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 14),
                                  child: Text(
                                    '•',
                                    style: TextStyle(
                                      color: WaslColors.mutedGold,
                                      fontSize: 32,
                                    ),
                                  ),
                                ),
                                Text(
                                  'WASL',
                                  style: GoogleFonts.manrope(
                                    color: WaslColors.warmIvory,
                                    fontSize: 48,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),

                            // Muted Gold Tagline
                            Text(
                              isArabic
                                  ? 'تواصل مع العربية.'
                                  : 'Connect with Arabic.',
                              style: const TextStyle(
                                color: WaslColors.mutedGold,
                                fontSize: 36,
                                fontWeight: FontWeight.w700,
                                height: 1.2,
                              ),
                            ),
                            const SizedBox(height: 14),

                            // Subtitle
                            Text(
                              isArabic
                                  ? 'تعلّم اللغة. اكتشف معناها. عبّر عن نفسك.'
                                  : 'Learn the language. Discover its meaning. Express yourself.',
                              style: TextStyle(
                                color:
                                    WaslColors.warmIvory.withValues(alpha: 0.9),
                                fontSize: 18,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            const SizedBox(height: 22),

                            // Short Gold Accent Line
                            Container(
                              width: 44,
                              height: 2.5,
                              color: WaslColors.mutedGold,
                            ),
                            const SizedBox(height: 28),

                            // Action Buttons
                            Wrap(
                              spacing: 16,
                              runSpacing: 12,
                              children: [
                                ElevatedButton(
                                  onPressed: onExploreTap,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: WaslColors.mutedGold,
                                    foregroundColor: WaslColors.deepTeal,
                                    elevation: 0,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 26, vertical: 18),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        isArabic
                                            ? 'ابدأ التعلّم'
                                            : 'Start Learning',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 15,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      const Icon(Icons.arrow_forward, size: 18),
                                    ],
                                  ),
                                ),
                                OutlinedButton.icon(
                                  onPressed: onLabTap,
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: WaslColors.warmIvory,
                                    side: BorderSide(
                                      color: WaslColors.warmIvory
                                          .withValues(alpha: 0.45),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 24, vertical: 18),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  icon: const Icon(
                                      Icons.play_circle_filled_rounded,
                                      size: 18),
                                  label: Text(
                                    isArabic
                                        ? 'استكشف المختبر'
                                        : 'Try Interactive Lab',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 15,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ==========================================
          // 2. FIVE DIVISION CARDS ROW
          // ==========================================
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1180),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 32, vertical: 44),
                child: Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: divisions.map((div) {
                    return InkWell(
                      onTap: div['onTap'] as VoidCallback,
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        width: 210,
                        height: 225,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: WaslColors.cardSurface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: WaslColors.deepTeal.withValues(alpha: 0.08),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Top Row: Tinted Icon Badge + Bilingual Title
                            Row(
                              children: [
                                Container(
                                  width: 42,
                                  height: 42,
                                  decoration: BoxDecoration(
                                    color: div['badgeBg'] as Color,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Icon(
                                    div['icon'] as IconData,
                                    color: div['iconColor'] as Color,
                                    size: 22,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        div['titleEn'] as String,
                                        style: GoogleFonts.manrope(
                                          color: WaslColors.deepTeal,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      Text(
                                        div['titleAr'] as String,
                                        style: GoogleFonts.ibmPlexSansArabic(
                                          color: WaslColors.deepTeal,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),

                            // Description
                            Expanded(
                              child: Text(
                                div['desc'] as String,
                                style: TextStyle(
                                  color: WaslColors.deepTeal
                                      .withValues(alpha: 0.78),
                                  fontSize: 12.5,
                                  height: 1.5,
                                ),
                              ),
                            ),

                            // Bottom-right subtle arrow
                            Align(
                              alignment: isArabic
                                  ? Alignment.bottomLeft
                                  : Alignment.bottomRight,
                              child: Icon(
                                Icons.arrow_forward,
                                size: 16,
                                color:
                                    WaslColors.deepTeal.withValues(alpha: 0.6),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
          ),

          // ==========================================
          // 3. THE WASL METHOD STRIP (Bottom Section)
          // ==========================================
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: WaslColors.cardSurface.withValues(alpha: 0.65),
              border: Border(
                top: BorderSide(
                    color: WaslColors.deepTeal.withValues(alpha: 0.08)),
              ),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 36),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1180),
                child: Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 32,
                  runSpacing: 24,
                  children: [
                    // Left Headline
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              isArabic ? 'منهجية وَصْل' : 'THE WASL METHOD',
                              style: const TextStyle(
                                color: Color(0xFF8C6D3F),
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 1.4,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              width: 32,
                              height: 1.5,
                              color: WaslColors.mutedGold,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          isArabic
                              ? 'مسارٌ واضح لإتقان العربية.'
                              : 'A clear path to Arabic mastery.',
                          style: const TextStyle(
                            color: WaslColors.deepTeal,
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ),

                    // Right 5-Step Flow
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: 14,
                      runSpacing: 16,
                      children: List.generate(methodSteps.length, (index) {
                        final step = methodSteps[index];
                        return Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Column(
                              children: [
                                Icon(
                                  step['icon'] as IconData,
                                  color: WaslColors.sageGreen,
                                  size: 26,
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  step['en'] as String,
                                  style: GoogleFonts.manrope(
                                    color: WaslColors.deepTeal,
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  step['ar'] as String,
                                  style: GoogleFonts.ibmPlexSansArabic(
                                    color: WaslColors.deepTeal
                                        .withValues(alpha: 0.75),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            if (index < methodSteps.length - 1)
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: Icon(
                                  Icons.chevron_right,
                                  size: 16,
                                  color: WaslColors.deepTeal
                                      .withValues(alpha: 0.4),
                                ),
                              ),
                          ],
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // ==========================================
          // 4. FOOTER (Put it right here!)
          // ==========================================
          WaslFooter(
            isArabic: isArabic,
            onNavigate: onNavigate,
          ),
        ],
      ),
    );
  }
}