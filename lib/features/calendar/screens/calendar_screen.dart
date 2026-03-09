import 'package:flutter/material.dart';
import 'package:moflyhoon/core/widgets/custom_card.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF131B18),
      appBar: AppBar(
        title: const Text(
          "التقويم الهجري",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            CustomCard(
              child: Column(
                children: [
                  const Text(
                    "رمضان 1445",
                    style: TextStyle(
                      color: Color(0xFF33D176),
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    "مارس 2024",
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                  const Divider(color: Colors.grey, height: 32),
                  _buildCalendarGrid(),
                ],
              ),
            ),
            const SizedBox(height: 16),
            _buildEventItem("بداية شهر رمضان", "1 رمضان"),
            _buildEventItem("غزوة بدر", "17 رمضان"),
            _buildEventItem("فتح مكة", "20 رمضان"),
            _buildEventItem("ليلة القدر (التحري)", "21-29 رمضان"),
          ],
        ),
      ),
    );
  }

  Widget _buildCalendarGrid() {
    final days = ["س", "ج", "خ", "أ", "ث", "ن", "ح"];
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: days
              .map(
                (day) => Text(day, style: const TextStyle(color: Colors.grey)),
              )
              .toList(),
        ),
        const SizedBox(height: 16),
        for (var i = 0; i < 5; i++)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: List.generate(7, (index) {
                final day = i * 7 + index - 2; // Offset for mock
                if (day < 1 || day > 30) return const SizedBox(width: 24);
                final isToday = day == 15;
                return Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: isToday
                        ? const Color(0xFF33D176)
                        : Colors.transparent,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      day.toString(),
                      style: TextStyle(
                        color: isToday ? Colors.black : Colors.white,
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
      ],
    );
  }

  Widget _buildEventItem(String title, String date) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: CustomCard(
        padding: const EdgeInsets.all(12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(date, style: const TextStyle(color: Color(0xFF33D176))),
            Text(title, style: const TextStyle(color: Colors.white)),
          ],
        ),
      ),
    );
  }
}
