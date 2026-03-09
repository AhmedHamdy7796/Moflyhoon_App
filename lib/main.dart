import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:moflyhoon/features/splash/screens/splash_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moflyhoon/features/azkar/viewmodels/azkar_cubit.dart';
import 'package:moflyhoon/features/prayer_times/viewmodels/prayer_times_cubit.dart';
import 'package:moflyhoon/features/tasbih/viewmodels/tasbih_cubit.dart';
import 'package:moflyhoon/features/duas/viewmodels/duas_cubit.dart';
import 'package:moflyhoon/features/quran/viewmodels/quran_cubit.dart';

import 'package:moflyhoon/core/networking/api_service.dart';
import 'package:moflyhoon/features/azkar/repositories/azkar_repository.dart';
import 'package:moflyhoon/features/prayer_times/repositories/prayer_times_repository.dart';
import 'package:moflyhoon/features/duas/repositories/duas_repository.dart';
import 'package:moflyhoon/features/quran/repositories/quran_repository.dart';

void main() {
  final apiService = ApiService();
  final azkarRepository = AzkarRepository(apiService);
  final prayerTimesRepository = PrayerTimesRepository(apiService);
  final duasRepository = DuasRepository(apiService);
  final quranRepository = QuranRepository(apiService);

  runApp(
    MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: azkarRepository),
        RepositoryProvider.value(value: prayerTimesRepository),
        RepositoryProvider.value(value: duasRepository),
        RepositoryProvider.value(value: quranRepository),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                AzkarCubit(context.read<AzkarRepository>())..loadAzkar(),
          ),
          BlocProvider(
            create: (context) => PrayerTimesCubit(
              context.read<PrayerTimesRepository>(),
            )..loadPrayerTimes(),
          ),
          BlocProvider(create: (_) => TasbihCubit()),
          BlocProvider(
            create: (context) =>
                DuasCubit(context.read<DuasRepository>())..loadDuas(),
          ),
          BlocProvider(
            create: (context) =>
                QuranCubit(context.read<QuranRepository>())..loadSurahs(),
          ),
        ],
        child: const MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'مُفْلِحُونَ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF131B18),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF33D176),
          brightness: Brightness.dark,
          primary: const Color(0xFF33D176),
        ),
        // Use Cairo as a safe, modern Arabic font
        textTheme: GoogleFonts.cairoTextTheme(
          Theme.of(context).textTheme.apply(
            bodyColor: Colors.white,
            displayColor: Colors.white,
          ),
        ),
        useMaterial3: true,
      ),
      builder: (context, child) {
        return Directionality(textDirection: TextDirection.rtl, child: child!);
      },
      home: const SplashScreen(),
    );
  }
}
