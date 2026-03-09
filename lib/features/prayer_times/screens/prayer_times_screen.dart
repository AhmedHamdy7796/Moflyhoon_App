import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moflyhoon/features/prayer_times/viewmodels/prayer_times_cubit.dart';
import 'package:moflyhoon/features/prayer_times/viewmodels/prayer_times_state.dart';

class PrayerTimesScreen extends StatelessWidget {
  const PrayerTimesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF131B18),
      appBar: AppBar(
        title: const Text(
          "مواقيت الصلاة",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: const Icon(Icons.calendar_today, color: Color(0xFF33D176)),
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_forward_ios, color: Colors.white),
            onPressed: () => Navigator.pop(context),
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
                  height: 200,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: const DecorationImage(
                      image: NetworkImage(
                        "https://images.unsplash.com/photo-1594191375997-c29ec4903333?ixlib=rb-4.0.3&auto=format&fit=crop&w=1000&q=80",
                      ), // Mosque silhouette
                      fit: BoxFit.cover,
                      colorFilter: ColorFilter.mode(
                        Colors.black54,
                        BlendMode.darken,
                      ),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        const Align(
                          alignment: Alignment.topRight,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                "مكة المكرمة",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                              ),
                              SizedBox(width: 4),
                              Icon(
                                Icons.location_on,
                                color: Colors.white,
                                size: 14,
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),
                        const Text(
                          "الصلاة القادمة",
                          style: TextStyle(
                            color: Color(0xFF33D176),
                            fontSize: 14,
                          ),
                        ),
                        Text(
                          nextPrayer?.name ?? "...",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          nextPrayer != null
                              ? "${nextPrayer.time} ${nextPrayer.period}"
                              : "",
                          style: const TextStyle(
                            color: Colors.grey,
                            fontSize: 16,
                          ),
                        ),
                        const Spacer(),
                        Row(
                          // Countdown
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildTimeBox("02", "ساعة"),
                            const Text(
                              " : ",
                              style: TextStyle(color: Colors.white),
                            ),
                            _buildTimeBox("15", "دقيقة"),
                            const Text(
                              " : ",
                              style: TextStyle(color: Colors.white),
                            ),
                            _buildTimeBox("30", "ثانية"),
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
                    padding: const EdgeInsets.all(16),
                    itemCount: prayerTimes.length,
                    separatorBuilder: (c, i) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final pt = prayerTimes[index];
                      return Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: pt.isNext
                              ? const Color(0xFF1E2824)
                              : Colors.transparent, // Highlight logic
                          borderRadius: BorderRadius.circular(12),
                          border: pt.isNext
                              ? Border.all(color: const Color(0xFF33D176))
                              : null,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "${pt.time} ${pt.period}",
                              style: TextStyle(
                                color: pt.isNext
                                    ? const Color(0xFF33D176)
                                    : Colors.grey,
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  pt.name,
                                  style: TextStyle(
                                    color: pt.isNext
                                        ? Colors.white
                                        : Colors.grey,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Icon(
                                  pt.name == 'الشروق'
                                      ? Icons.wb_sunny
                                      : Icons
                                            .nightlight_round, // Simple icon logic
                                  color: pt.isNext
                                      ? const Color(0xFF33D176)
                                      : Colors.grey,
                                  size: 20,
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
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 10)),
      ],
    );
  }
}
