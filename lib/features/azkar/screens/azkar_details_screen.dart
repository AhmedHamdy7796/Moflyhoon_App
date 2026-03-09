import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moflyhoon/features/azkar/viewmodels/azkar_cubit.dart';
import 'package:moflyhoon/features/azkar/models/azkar_item.dart';
import 'package:moflyhoon/core/widgets/custom_card.dart';

class AzkarDetailsScreen extends StatefulWidget {
  final String title;
  const AzkarDetailsScreen({super.key, required this.title});

  @override
  State<AzkarDetailsScreen> createState() => _AzkarDetailsScreenState();
}

class _AzkarDetailsScreenState extends State<AzkarDetailsScreen> {
  int _currentIndex = 0;
  int _currentCount = 0;
  List<AzkarItem> _items = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Fetch items using ViewModel logic
      // Since we don't have direct access to context in initState for Provider properly sometimes without listen: false
      // But here we can just use read inside post frame callback or do it in build via FutureBuilder/Consumer
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Fetch data here
    final cubit = context.read<AzkarCubit>();
    _items = cubit.getAzkarByCategory(
      widget.title,
    ); // Using basic string matching for now
    if (_items.isEmpty) {
      // Fallback for demo if category filtering is strict
      _items = cubit.getAzkarByCategory('أذكار الصباح');
    }
  }

  void _incrementCounter() {
    if (_items.isEmpty) return;

    setState(() {
      if (_currentCount < _items[_currentIndex].count) {
        _currentCount++;
      } else {
        // If finished count, maybe auto move or just stop?
        // For now just stop incrementing. User clicks 'Next'.
      }
    });
  }

  void _nextZikr() {
    if (_currentIndex < _items.length - 1) {
      setState(() {
        _currentIndex++;
        _currentCount = 0;
      });
    }
  }

  void _prevZikr() {
    if (_currentIndex > 0) {
      setState(() {
        _currentIndex--;
        _currentCount = 0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_items.isEmpty) {
      return Scaffold(
        backgroundColor: const Color(0xFF131B18),
        appBar: AppBar(
          title: Text(widget.title),
          backgroundColor: Colors.transparent,
        ),
        body: const Center(
          child: Text(
            "لا توجد أذكار هنا",
            style: TextStyle(color: Colors.white),
          ),
        ),
      );
    }

    final item = _items[_currentIndex];
    final progress = (_currentIndex + 1) / _items.length;

    return Scaffold(
      backgroundColor: const Color(0xFF131B18),
      appBar: AppBar(
        title: Text(widget.title, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.settings, color: Color(0xFF33D176)),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: Column(
        children: [
          // Progress Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "المتقدم اليومي",
                  style: TextStyle(color: Colors.grey[400], fontSize: 12),
                ),
                Text(
                  "ذكر ${_currentIndex + 1} من ${_items.length}",
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: const Color(0xFF1E2824),
              color: const Color(0xFF33D176),
              minHeight: 4,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Main Card
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: CustomCard(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    // Source Label
                    Align(
                      alignment: Alignment.centerRight,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF33D176).withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          item.source ?? '',
                          style: const TextStyle(
                            color: Color(0xFF33D176),
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                    const Spacer(),
                    // Text
                    SingleChildScrollView(
                      child: Text(
                        item.text,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.amiri(
                          // Distinctive Quranic font
                          color: Colors.white,
                          fontSize: 24, // Larger for reading
                          height: 1.6,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    if (item.reward != null && item.reward!.isNotEmpty)
                      Text(
                        item.reward!,
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey[400], fontSize: 12),
                      ),
                    const Spacer(),

                    // Counter Info
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TextButton.icon(
                          onPressed: _incrementCounter,
                          icon: const Icon(
                            Icons.copy,
                            color: Colors.grey,
                            size: 16,
                          ),
                          label: const Text(
                            "نسخ",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                        Text(
                          "عدد التكرار\n${item.count == 1 ? 'مرة واحدة' : '${item.count} مرات'}",
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Color(0xFF33D176),
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    const Divider(color: Colors.grey),
                    // Action Buttons (Heart, Play, Share)
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Icon(Icons.favorite_border, color: Colors.grey),
                            SizedBox(height: 4),
                            Text(
                              "تفضيل",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Icon(Icons.play_circle_outline, color: Colors.grey),
                            SizedBox(height: 4),
                            Text(
                              "استماع",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Icon(Icons.share, color: Colors.grey),
                            SizedBox(height: 4),
                            Text(
                              "مشاركة",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Next Button & Nav
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                if (_currentIndex > 0)
                  CustomCard(
                    height: 50,
                    width: 50,
                    padding: EdgeInsets.zero,
                    backgroundColor: const Color(0xFF1E2824),
                    onTap: _prevZikr,
                    child: const Icon(Icons.arrow_back, color: Colors.grey),
                  ),
                if (_currentIndex > 0) const SizedBox(width: 10),
                Expanded(
                  child: CustomCard(
                    height: 50,
                    backgroundColor: const Color(0xFF33D176),
                    onTap: _nextZikr, // Or finish
                    child: Center(
                      child: Text(
                        _currentIndex == _items.length - 1
                            ? "إنهاء"
                            : "الذكر التالي",
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
