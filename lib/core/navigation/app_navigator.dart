import 'package:flutter/material.dart';
import 'package:moflyhoon/features/azkar/screens/azkar_details_screen.dart';
import 'package:moflyhoon/features/azkar/screens/azkar_list_screen.dart';
import 'package:moflyhoon/features/duas/screens/duas_screen.dart';
import 'package:moflyhoon/features/prayer_times/screens/prayer_times_screen.dart';
import 'package:moflyhoon/features/statistics/screens/statistics_screen.dart';
import 'package:moflyhoon/features/tasbih/screens/tasbih_screen.dart';
import 'package:moflyhoon/features/main_layout/screens/main_layout_screen.dart';
import 'package:quran_library/quran_library.dart';

class AppNavigator {
  static void push(BuildContext context, Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  static void pushReplacement(BuildContext context, Widget screen) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  static void pop(BuildContext context) {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }

  static void toMainLayout(BuildContext context) =>
      pushReplacement(context, const MainLayoutScreen());

  static void toTasbih(BuildContext context) => push(context, const TasbihScreen());
  
  static void toAzkarList(BuildContext context) => push(context, const AzkarListScreen());
  
  static void toStatistics(BuildContext context) => push(context, const StatisticsScreen());
  
  static void toDuas(BuildContext context) => push(context, const DuasScreen());
  
  static void toPrayerTimes(BuildContext context) => push(context, const PrayerTimesScreen());
  
  static void toAzkarDetails(BuildContext context, String title) {
    push(context, AzkarDetailsScreen(title: title));
  }

  static void toQuranReader(BuildContext context, {int surahNumber = 1}) {
    QuranLibrary().jumpToSurah(surahNumber);
    push(
      context,
      Theme(
        data: Theme.of(context).copyWith(
          scaffoldBackgroundColor: const Color(0xFF131B18),
        ),
        child: QuranLibraryScreen(
          parentContext: context,
          isDark: true,
          appLanguageCode: 'ar',
          useDefaultAppBar: true,
        ),
      ),
    );
  }
}
