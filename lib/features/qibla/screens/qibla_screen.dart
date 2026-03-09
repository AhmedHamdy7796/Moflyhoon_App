import 'package:flutter/material.dart';
import 'dart:math' as math;

class QiblaScreen extends StatelessWidget {
  const QiblaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF131B18),
      appBar: AppBar(
        title: const Text("القبلة", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "اتجاه القبلة",
              style: TextStyle(color: Colors.white, fontSize: 20),
            ),
            const SizedBox(height: 4),
            const Text(
              "25° شمال شرق",
              style: TextStyle(color: Color(0xFF33D176), fontSize: 16),
            ),
            const SizedBox(height: 40),
            Stack(
              alignment: Alignment.center,
              children: [
                // Inner circle
                Container(
                  width: 300,
                  height: 300,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF1E2824),
                      width: 10,
                    ),
                  ),
                ),
                // Compass markings (Mock)
                Transform.rotate(
                  angle: 0.2, // Mock rotation
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      const Icon(
                        Icons.explore,
                        size: 280,
                        color: Color(0xFF1E2824),
                      ),
                      // Qibla needle
                      Transform.rotate(
                        angle: math.pi / 4,
                        child: Column(
                          children: [
                            const Icon(
                              Icons.location_on,
                              color: Color(0xFF33D176),
                              size: 40,
                            ),
                            Container(
                              width: 4,
                              height: 120,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    const Color(0xFF33D176),
                                    const Color(0xFF33D176).withOpacity(0),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // Kaaba Icon in center
                const Icon(Icons.mosque, color: Colors.white, size: 40),
              ],
            ),
            const SizedBox(height: 40),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                "يرجى وضع الهاتف على سطح مستوٍ بعيداً عن الأجهزة المغناطيسية للحصول على أدق النتائج",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
