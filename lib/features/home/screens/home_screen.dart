import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:moflyhoon/core/widgets/custom_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moflyhoon/features/tasbih/viewmodels/tasbih_cubit.dart';
import 'package:moflyhoon/features/tasbih/viewmodels/tasbih_state.dart';
import 'package:moflyhoon/core/navigation/app_navigator.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(Icons.menu, color: Colors.white),
              Text(
                "مُفْلِحُونَ",
                style: GoogleFonts.arefRuqaa(
                  color: Colors.white,
                  fontSize: 28, // Slightly larger for this font
                  fontWeight: FontWeight.bold,
                ),
              ),
              const CircleAvatar(
                radius: 18,
                backgroundColor: Color(0xFF33D176),
                child: Icon(Icons.person, color: Colors.white, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Date and Greeting
          const Text(
            "15 رمضان 1445 هـ",
            textAlign: TextAlign.right,
            style: TextStyle(color: Colors.grey, fontSize: 14),
          ),
          const SizedBox(height: 5),
          const Text(
            "السلام عليكم،\nيا باغي الخير",
            textAlign: TextAlign.right,
            style: TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
          ),
          // Premium Progress Card
          BlocBuilder<TasbihCubit, TasbihState>(
            builder: (context, state) {
              const int dailyGoal = 100; // Use a more generic goal for progress calculation
              double progress = (state.counter % dailyGoal) / dailyGoal.toDouble();
              if (progress == 0 && state.counter > 0) progress = 1.0;

              return CustomCard(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Left side: Percentage & Info
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "${(progress * 100).toInt()}%",
                              style: const TextStyle(
                                color: Color(0xFF33D176),
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text(
                              "مستوى الإنجاز",
                              style: TextStyle(color: Colors.grey, fontSize: 10),
                            ),
                          ],
                        ),
                        // Right side: Title
                        const Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "إنجازك اليومي",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "واصل ذكر الله يا باغي الخير",
                              style: TextStyle(color: Colors.grey, fontSize: 12),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    // Modern Gradient Progress Bar
                    LayoutBuilder(
                      builder: (context, constraints) {
                        return Stack(
                          children: [
                            Container(
                              height: 10,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: const Color(0xFF131B18),
                                borderRadius: BorderRadius.circular(5),
                              ),
                            ),
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 600),
                              height: 10,
                              width: constraints.maxWidth * progress.clamp(0.0, 1.0),
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                  colors: [Color(0xFF33D176), Color(0xFF2AAE5D)],
                                ),
                                borderRadius: BorderRadius.circular(5),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF33D176).withOpacity(0.3),
                                    blurRadius: 8,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 20),

          // Main Actions (Tasbih & Azkar)
          Row(
            children: [
              Expanded(
                child: CustomCard(
                  height: 150,
                  onTap: () => AppNavigator.toTasbih(context),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.touch_app, color: Color(0xFF33D176), size: 40),
                      SizedBox(height: 10),
                      Text(
                        "التسابيح",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "عداد إلكتروني",
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: CustomCard(
                  height: 150,
                  backgroundColor: const Color(0xFF33D176),
                  onTap: () => AppNavigator.toAzkarList(context),
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.book, color: Colors.black, size: 40),
                      SizedBox(height: 10),
                      Text(
                        "الأذكار اليومية",
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "حصن نفسك",
                        style: TextStyle(color: Colors.black87, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Services Label
          const Text(
            "خدمات أخرى",
            textAlign: TextAlign.right,
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),

          // Services Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildServiceItem(
                context,
                Icons.bar_chart,
                "إحصائيات",
                onTap: () => AppNavigator.toStatistics(context),
              ),
              _buildServiceItem(
                context,
                Icons.mosque,
                "أدعية",
                onTap: () => AppNavigator.toDuas(context),
              ),
              _buildServiceItem(
                context,
                Icons.access_time,
                "المواقيت",
                onTap: () => AppNavigator.toPrayerTimes(context),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Verse of the Day
          const Text(
            "آية اليوم",
            textAlign: TextAlign.right,
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          CustomCard(
            height: 200,
            padding: EdgeInsets.zero,
            onTap: () => AppNavigator.toQuranReader(context, surahNumber: 33),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Background Image Placeholder
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    image: const DecorationImage(
                      image: NetworkImage(
                        "https://images.unsplash.com/photo-1542816417-0983c9c9ad53?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80",
                      ), // Starry sky
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                        Colors.black45,
                        BlendMode.darken,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "سورة الأحزاب",
                        style: TextStyle(
                          color: Color(0xFF33D176),
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        "\"إِنَّ اللَّهَ وَمَلَائِكَتَهُ يُصَلُّونَ عَلَى النَّبِيِّ...\"",
                        textAlign: TextAlign.center,
                        style: GoogleFonts.amiri(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF33D176),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Text(
                            "أكمل القراءة",
                            style: TextStyle(
                              color: Colors.black,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 80), // Bottom padding
        ],
      ),
    );
  }

  Widget _buildServiceItem(
    BuildContext context,
    IconData icon,
    String label, {
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF1E2824),
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0xFF33D176).withOpacity(0.3),
              ),
            ),
            child: Icon(icon, color: const Color(0xFF33D176), size: 24),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
