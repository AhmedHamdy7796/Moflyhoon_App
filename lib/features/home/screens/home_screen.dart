import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:moflyhoon/core/widgets/custom_card.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moflyhoon/features/tasbih/viewmodels/tasbih_cubit.dart';
import 'package:moflyhoon/features/tasbih/viewmodels/tasbih_state.dart';
import 'package:moflyhoon/features/tasbih/screens/tasbih_screen.dart';
import 'package:moflyhoon/features/azkar/screens/azkar_list_screen.dart';
import 'package:moflyhoon/features/prayer_times/screens/prayer_times_screen.dart';
import 'package:moflyhoon/features/duas/screens/duas_screen.dart';
import 'package:moflyhoon/features/quran/screens/quran_list_screen.dart';
import 'package:moflyhoon/features/statistics/screens/statistics_screen.dart';
import 'package:quran_library/quran_library.dart';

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
          const SizedBox(height: 20),

          // Progress Card
          BlocBuilder<TasbihCubit, TasbihState>(
            builder: (context, state) {
              double progress = 1.0;
              int displayCounter = state.counter;
              if (!state.isFreeMode) {
                 int m = state.counter % 33;
                 displayCounter = (m == 0 && state.counter > 0) ? 33 : m;
                 progress = displayCounter / 33.0;
              }
              return CustomCard(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          state.isFreeMode ? "المجموع: ${state.counter}" : "$displayCounter من 33",
                          style: const TextStyle(
                            color: Color(0xFF33D176),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text(
                          "إنجازك اليومي",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const Align(
                      alignment: Alignment.centerRight,
                      child: Text(
                        "واصل تقدمك في التسابيح",
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ),
                    const SizedBox(height: 10),
                    LinearProgressIndicator(
                      value: progress,
                      backgroundColor: const Color(0xFF131B18),
                      color: const Color(0xFF33D176),
                      borderRadius: BorderRadius.circular(5),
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
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const TasbihScreen(),
                      ),
                    );
                  },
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
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AzkarListScreen(),
                      ),
                    );
                  },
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
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const StatisticsScreen(),
                    ),
                  );
                },
              ),
              _buildServiceItem(
                context,
                Icons.mosque,
                "أدعية",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const DuasScreen()),
                  );
                },
              ),
              _buildServiceItem(
                context,
                Icons.access_time,
                "المواقيت",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PrayerTimesScreen(),
                    ),
                  );
                },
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
            onTap: () {
              QuranLibrary().jumpToSurah(33); // Jumping to Al-Ahzab
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => QuranLibraryScreen(
                    parentContext: context,
                    isDark: true,
                    appLanguageCode: 'ar',
                    useDefaultAppBar: true,
                  ),
                ),
              );
            },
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
