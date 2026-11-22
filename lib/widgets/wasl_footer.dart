import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/wasl_colors.dart';

class WaslFooter extends StatelessWidget {
  final bool isArabic;
  final Function(int) onNavigate;

  const WaslFooter({
    super.key,
    required this.isArabic,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: WaslColors.deepTeal,
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1180),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Row: Brand Info + Quick Links + Pathways
              Wrap(
                spacing: 64,
                runSpacing: 32,
                alignment: WrapAlignment.spaceBetween,
                children: [
                  // Column 1: Brand Statement
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 360),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'وَصْل',
                              style: GoogleFonts.ibmPlexSansArabic(
                                fontSize: 24,
                                fontWeight: FontWeight.w700,
                                color: WaslColors.warmIvory,
                              ),
                            ),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              child: Text(
                                '•',
                                style: TextStyle(
                                  color: WaslColors.mutedGold,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                            Text(
                              'WASL',
                              style: GoogleFonts.manrope(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: WaslColors.warmIvory,
                                letterSpacing: 1.2,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          isArabic
                              ? 'تواصل مع العربية. منظومة تعليمية متكاملة تربط بين الدراسة الأكاديمية والممارسة الحيّة للغة.'
                              : 'Connect with Arabic. An international Arabic language learning ecosystem bridging academic study and living communication.',
                          style: TextStyle(
                            color: WaslColors.warmIvory.withValues(alpha: 0.78),
                            fontSize: 13.5,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Column 2: Ecosystem Divisions (Clickable)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isArabic ? 'أقسام المنصة' : 'ECOSYSTEM',
                        style: const TextStyle(
                          color: WaslColors.mutedGold,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.3,
                        ),
                      ),
                      const SizedBox(height: 14),
                      _footerLink(isArabic ? 'وَصْل التعلّم' : 'WASL Learn', () => onNavigate(1)),
                      _footerLink(isArabic ? 'مختبر وَصْل' : 'WASL Lab', () => onNavigate(2)),
                      _footerLink(isArabic ? 'وَصْل المحادثة' : 'WASL Speak', () => onNavigate(3)),
                      _footerLink(isArabic ? 'رؤى وَصْل' : 'WASL Insights', () => onNavigate(4)),
                    ],
                  ),

                  // Column 3: The WASL Method
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isArabic ? 'منهجية وَصْل' : 'THE WASL METHOD',
                        style: const TextStyle(
                          color: WaslColors.mutedGold,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.3,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        isArabic
                            ? 'اكتشف • افهم • تواصل • عبّر • أتقن'
                            : 'Discover • Understand • Connect • Express • Master',
                        style: TextStyle(
                          color: WaslColors.warmIvory.withValues(alpha: 0.85),
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        isArabic
                            ? 'تأسيسي • متوسط • متقدم • تخصصي'
                            : 'Foundation • Intermediate • Advanced • Specialist',
                        style: TextStyle(
                          color: WaslColors.sageGreen,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 36),
              Divider(color: WaslColors.warmIvory.withValues(alpha: 0.14)),
              const SizedBox(height: 20),

              // Bottom Copyright Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    isArabic
                        ? '© 2026 منظومة وَصْل التعليمية. جميع الحقوق محفوظة.'
                        : '© 2026 WASL (وَصْل) Arabic Learning Ecosystem.',
                    style: TextStyle(
                      color: WaslColors.warmIvory.withValues(alpha: 0.6),
                      fontSize: 12.5,
                    ),
                  ),
                  Text(
                    isArabic ? 'تعلّم • اكتشف • عبّر' : 'Learn • Discover • Express',
                    style: const TextStyle(
                      color: WaslColors.mutedGold,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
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

  Widget _footerLink(String text, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: onTap,
        child: Text(
          text,
          style: TextStyle(
            color: WaslColors.warmIvory.withValues(alpha: 0.85),
            fontSize: 13.5,
          ),
        ),
      ),
    );
  }
}