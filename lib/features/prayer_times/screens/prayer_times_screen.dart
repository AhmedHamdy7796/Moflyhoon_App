import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moflyhoon/features/prayer_times/viewmodels/prayer_times_cubit.dart';
import 'package:moflyhoon/features/prayer_times/viewmodels/prayer_times_state.dart';
import 'package:moflyhoon/core/navigation/app_navigator.dart';

class PrayerTimesScreen extends StatelessWidget {
  const PrayerTimesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF131B18),
      appBar: AppBar(
        title: const Text(
          "مواقيت الصلاة",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: const Icon(Icons.calendar_today, color: Color(0xFF33D176)),
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_forward, color: Colors.white),
            onPressed: () => AppNavigator.pop(context),
          ),
        ],
      ),
      body: BlocBuilder<PrayerTimesCubit, PrayerTimesState>(
        builder: (context, state) {
          if (state is PrayerTimesLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is PrayerTimesError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }
          if (state is PrayerTimesLoaded) {
            final prayerTimes = state.prayerTimes;
            final nextPrayer = context.read<PrayerTimesCubit>().nextPrayer;
            return Column(
              children: [
                // Date Header
                const SizedBox(height: 10),
                const Text(
                  "15 رمضان 1445",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  "25 مارس 2024",
                  style: TextStyle(color: Colors.grey, fontSize: 14),
                ),
                const SizedBox(height: 20),

                // Countdown Card
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  height: 320, // Increased height for better fit
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    image: const DecorationImage(
                      image: NetworkImage(
                        "https://images.unsplash.com/photo-1594191375997-c29ec4903333?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80",
                      ),
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                        Colors.black54,
                        BlendMode.darken,
                      ),
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(20.0),
                    decoration: BoxDecoration(
                       borderRadius: BorderRadius.circular(24),
                       gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          const Color(0xFF131B18).withOpacity(0.8),
                          Colors.transparent,
                        ],
                      ),
                    ),
                    child: Column(
                      children: [
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              "مكة المكرمة",
                              style: TextStyle(color: Colors.white, fontSize: 14),
                            ),
                            SizedBox(width: 8),
                            Icon(Icons.location_on, color: Colors.white, size: 18),
                          ],
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          "الصلاة القادمة",
                          style: TextStyle(
                            color: Color(0xFF33D176),
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          nextPrayer?.name ?? "العصر",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 42,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          nextPrayer != null
                              ? "${nextPrayer.time} ${nextPrayer.period}"
                              : "03:45 PM",
                          style: const TextStyle(
                            color: Colors.white70,
                            fontSize: 20,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildTimeBox("30", "ثانية"),
                            const Text(" : ", style: TextStyle(color: Colors.white, fontSize: 20)),
                            _buildTimeBox("15", "دقيقة"),
                            const Text(" : ", style: TextStyle(color: Colors.white, fontSize: 20)),
                            _buildTimeBox("02", "ساعة"),
                          ],
                        ),
                        const Spacer(),
                        // Progress Bar Section
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("70%", style: TextStyle(color: Colors.grey, fontSize: 12)),
                                Text("المتبقي للصلاة", style: TextStyle(color: Colors.grey, fontSize: 12)),
                              ],
                            ),
                            const SizedBox(height: 8),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: const LinearProgressIndicator(
                                value: 0.7,
                                backgroundColor: Color(0xFF1E2824),
                                valueColor: AlwaysStoppedAnimation(Color(0xFF33D176)),
                                minHeight: 8,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Times List
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    itemCount: prayerTimes.length,
                    separatorBuilder: (c, i) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final pt = prayerTimes[index];
                      final isSelected = pt.isNext;
                      
                      return Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E2824),
                          borderRadius: BorderRadius.circular(16),
                          border: isSelected
                              ? Border.all(color: const Color(0xFF33D176), width: 1.5)
                              : null,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                if (isSelected)
                                  Container(
                                    width: 8,
                                    height: 8,
                                    margin: const EdgeInsets.only(right: 8),
                                    decoration: const BoxDecoration(
                                      color: Color(0xFF33D176),
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                Text(
                                  "${pt.time} ${pt.period}",
                                  style: TextStyle(
                                    color: isSelected ? const Color(0xFF33D176) : Colors.grey,
                                    fontSize: 16,
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Text(
                                  pt.name,
                                  style: TextStyle(
                                    color: isSelected ? const Color(0xFF33D176) : Colors.white70,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Icon(
                                  _getIconForPrayer(pt.name),
                                  color: isSelected ? const Color(0xFF33D176) : Colors.grey,
                                  size: 24,
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildTimeBox(String value, String label) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: const Color(0xFF1E2824).withOpacity(0.6),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            value,
            style: const TextStyle(
              color: Color(0xFF33D176),
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(color: Colors.white, fontSize: 12),
        ),
      ],
    );
  }

  IconData _getIconForPrayer(String name) {
    switch (name) {
      case 'الفجر': return Icons.nightlight_round;
      case 'الشروق': return Icons.wb_sunny;
      case 'الظهر': return Icons.wb_sunny_outlined;
      case 'العصر': return Icons.wb_cloudy_rounded;
      case 'المغرب': return Icons.nightlight_outlined;
      case 'العشاء': return Icons.nightlight;
      default: return Icons.access_time;
    }
  }
}
