import 'package:flutter/material.dart';
import '../theme/wasl_colors.dart';
import '../widgets/wasl_footer.dart';

class DashboardPage extends StatelessWidget {
  final bool isArabic;
  final Function(int) onNavigate;

  const DashboardPage({
    super.key,
    required this.isArabic,
    required this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
    final stats = [
      {
        'labelEn': 'ACTIVE STREAK',
        'labelAr': 'أيام التعلّم المتتالية',
        'value': isArabic ? '١٢ يوماً' : '12 Days',
        'icon': Icons.local_fire_department_outlined,
      },
      {
        'labelEn': 'MODULES COMPLETED',
        'labelAr': 'الدروس المكتملة',
        'value': '8 / 24',
        'icon': Icons.check_circle_outline,
      },
      {
        'labelEn': 'ROOTS EXPLORED',
        'labelAr': 'الجذور المستكشفة',
        'value': '34',
        'icon': Icons.hub_outlined,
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
                          // Learner Welcome Banner
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(32),
                            decoration: BoxDecoration(
                              color: WaslColors.deepTeal,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        isArabic
                                            ? 'لوحة المتعلّم التجريبية'
                                            : 'DEMO LEARNER DASHBOARD',
                                        style: const TextStyle(
                                          color: WaslColors.mutedGold,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 1.3,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        isArabic
                                            ? 'أهلاً بك، متعلّم وَصْل'
                                            : 'Welcome back, WASL Learner',
                                        style: const TextStyle(
                                          color: WaslColors.warmIvory,
                                          fontSize: 28,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        isArabic
                                            ? 'المسار الحالي: المستوى التأسيسي والمتوسط (النحو والصرف)'
                                            : 'Active Pathway: Foundation & Intermediate Arabic',
                                        style: TextStyle(
                                          color: WaslColors.warmIvory
                                              .withValues(alpha: 0.8),
                                          fontSize: 15,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                ElevatedButton(
                                  onPressed: () => onNavigate(1),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: WaslColors.mutedGold,
                                    foregroundColor: WaslColors.deepTeal,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 22, vertical: 16),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                  ),
                                  child: Text(
                                    isArabic ? 'تابع التعلّم' : 'Resume Lesson',
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w800),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 28),

                          // Progress Metric Cards
                          Wrap(
                            spacing: 20,
                            runSpacing: 20,
                            children: stats.map((item) {
                              return Container(
                                width: 330,
                                padding: const EdgeInsets.all(24),
                                decoration: BoxDecoration(
                                  color: WaslColors.cardSurface,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                      color: WaslColors.deepTeal
                                          .withValues(alpha: 0.12)),
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: WaslColors.sageGreen
                                            .withValues(alpha: 0.2),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Icon(
                                        item['icon'] as IconData,
                                        color: WaslColors.deepTeal,
                                        size: 26,
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          isArabic
                                              ? item['labelAr'] as String
                                              : item['labelEn'] as String,
                                          style: const TextStyle(
                                            color: WaslColors.sageGreen,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w800,
                                            letterSpacing: 1.1,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          item['value'] as String,
                                          style: const TextStyle(
                                            color: WaslColors.deepTeal,
                                            fontSize: 24,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ],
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