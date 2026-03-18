import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:moflyhoon/core/navigation/app_navigator.dart';
import 'package:moflyhoon/core/widgets/custom_card.dart';

class QuranListScreen extends StatefulWidget {
  const QuranListScreen({super.key});

  @override
  State<QuranListScreen> createState() => _QuranListScreenState();
}

class _QuranListScreenState extends State<QuranListScreen> with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  String searchQuery = "";
  late List<String> filteredSurahs;

  @override
  void initState() {
    super.initState();
    filteredSurahs = surahNames;
  }

  void _filterSurahs(String query) {
    setState(() {
      searchQuery = query;
      filteredSurahs = surahNames
          .where((s) => s.contains(query) || (surahNames.indexOf(s) + 1).toString().contains(query))
          .toList();
    });
  }

  final List<String> surahNames = [
    "الفاتحة", "البقرة", "آل عمران", "النساء", "المائدة", "الأنعام", "الأعراف", "الأنفال", "التوبة", "يونس",
    "هود", "يوسف", "الرعد", "إبراهيم", "الحجر", "النحل", "الإسراء", "الكهف", "مريم", "طه",
    "الأنبياء", "الحج", "المؤمنون", "النور", "الفرقان", "الشعراء", "النمل", "القصص", "العنكبوت", "الروم",
    "لقمان", "السجدة", "الأحزاب", "سبأ", "فاطر", "يس", "الصافات", "ص", "الزمر", "غافر",
    "فصلت", "الشورى", "الزخرف", "الدخان", "الجاثية", "الأحقاف", "محمد", "الفتح", "الحجرات", "ق",
    "الذاريات", "الطور", "النجم", "القمر", "الرحمن", "الواقعة", "الحديد", "المجادلة", "الحشر", "الممتحنة",
    "الصف", "الجمعة", "المنافقون", "التغابن", "الطلاق", "التحريم", "الملك", "القلم", "الحاقة", "المعارج",
    "نوح", "الجن", "المزمل", "المدثر", "القيامة", "الإنسان", "المرسلات", "النبأ", "النازعات", "عبس",
    "التكوير", "الانفطار", "المطففين", "الانشقاق", "البروج", "الطارق", "الأعلى", "الغاشية", "الفجر", "البلد",
    "الشمس", "الليل", "الضحى", "الشرح", "التين", "العلق", "القدر", "البينة", "الزلزلة", "العاديات",
    "القارعة", "التكاثر", "العصر", "الهمزة", "الفيل", "قريش", "الماعون", "الكوثر", "الكافرون", "النصر",
    "المسد", "الإخلاص", "الفلق", "الناس"
  ];

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Scaffold(
      backgroundColor: const Color(0xFF131B18),
      appBar: AppBar(
        title: Text(
          "القرآن الكريم",
          style: GoogleFonts.arefRuqaa(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              textAlign: TextAlign.right,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "ابحث عن سورة...",
                hintStyle: const TextStyle(color: Colors.grey),
                prefixIcon: const Icon(Icons.search, color: Color(0xFF33D176)),
                filled: true,
                fillColor: const Color(0xFF1E2824),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 20),
              ),
              onChanged: _filterSurahs,
            ),
          ),
          
          // Surah List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filteredSurahs.length,
              itemBuilder: (context, index) {
                final originalIndex = surahNames.indexOf(filteredSurahs[index]);
                final surahIndex = originalIndex + 1;
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: CustomCard(
                    padding: EdgeInsets.zero,
                    onTap: () => AppNavigator.toQuranReader(context, surahNumber: surahIndex),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      trailing: Container(
                        width: 45,
                        height: 45,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: const Color(0xFF33D176), width: 1),
                        ),
                        child: Center(
                          child: Text(
                            "$surahIndex",
                            style: const TextStyle(
                              color: Color(0xFF33D176),
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                      title: Text(
                        filteredSurahs[index],
                        textAlign: TextAlign.right,
                        style: GoogleFonts.amiri(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          const Text(
                            "آية",
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            _getAyahCount(surahIndex),
                            style: const TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            _getSurahPlace(surahIndex),
                            style: const TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                      leading: const Icon(Icons.menu_book, color: Colors.grey, size: 20),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  String _getSurahPlace(int n) {
    // Basic mapping for Meccan/Medinan
    final medinan = [2, 3, 4, 5, 8, 9, 22, 24, 33, 47, 48, 49, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 110];
    return medinan.contains(n) ? "مدنية" : "مكية";
  }

  String _getAyahCount(int n) {
    // Simplified counts or actual ones for a few then placeholders
    final counts = {
      1: "7", 2: "286", 3: "200", 4: "176", 5: "120", 
      33: "73", 36: "83", 67: "30", 112: "4", 113: "5", 114: "6"
    };
    return counts[n] ?? "...";
  }
}

