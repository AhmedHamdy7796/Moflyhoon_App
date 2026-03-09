import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../viewmodels/quran_cubit.dart';
import '../viewmodels/quran_state.dart';
import 'quran_reader_screen.dart';

class QuranListScreen extends StatelessWidget {
  const QuranListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF131B18),
      appBar: AppBar(
        title: const Text("القرآن الكريم", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: BlocBuilder<QuranCubit, QuranState>(
        builder: (context, state) {
          if (state is QuranLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is QuranError) {
            return Center(child: Text(state.message, style: const TextStyle(color: Colors.red)));
          }
          if (state is QuranSurahsLoaded) {
            return ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: state.surahs.length,
              separatorBuilder: (context, index) => const Divider(color: Colors.white10),
              itemBuilder: (context, index) {
                final surah = state.surahs[index];
                return ListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => QuranReaderScreen(surah: surah),
                      ),
                    );
                  },
                  leading: CircleAvatar(
                    backgroundColor: const Color(0xFF1E2824),
                    child: Text(
                      surah.number.toString(),
                      style: const TextStyle(color: Color(0xFF33D176), fontSize: 12),
                    ),
                  ),
                  title: Text(
                    surah.nameAr,
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    "${surah.nameEn} • ${surah.ayatCount} آية",
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  trailing: Text(
                    surah.type == 'Meccan' ? "مكية" : "مدنية",
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
