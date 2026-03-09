import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/surah_model.dart';
import '../viewmodels/quran_cubit.dart';
import '../viewmodels/quran_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class QuranReaderScreen extends StatefulWidget {
  final SurahModel? surah;
  const QuranReaderScreen({super.key, this.surah});

  @override
  State<QuranReaderScreen> createState() => _QuranReaderScreenState();
}

class _QuranReaderScreenState extends State<QuranReaderScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.surah != null) {
      context.read<QuranCubit>().loadSurahContent(widget.surah!.number);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF131B18),
      appBar: AppBar(
        title: Text(
          widget.surah?.nameAr ?? "سورة الأحزاب",
          style: const TextStyle(color: Colors.white),
        ),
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
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }
          if (state is QuranContentLoaded) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Text(
                    "بِسْمِ اللَّهِ الرَّحْمَنِ الرَّحِيمِ",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF33D176),
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Text(
                    state.content,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.amiri(
                      color: Colors.white,
                      fontSize: 22,
                      height: 2.0,
                    ),
                  ),
                  const SizedBox(height: 40),
                  const Divider(color: Colors.grey),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildActionButton(Icons.play_arrow, "استماع"),
                      _buildActionButton(Icons.bookmark_border, "حفظ"),
                      _buildActionButton(Icons.share, "مشاركة"),
                    ],
                  ),
                ],
              ),
            );
          }
          return const Center(
            child: Text(
              "يرجى اختيار سورة",
              style: TextStyle(color: Colors.white),
            ),
          );
        },
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String label) {
    return Column(
      children: [
        Icon(icon, color: const Color(0xFF33D176)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
      ],
    );
  }
}
