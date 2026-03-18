import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moflyhoon/core/navigation/app_navigator.dart';
import 'package:moflyhoon/core/widgets/custom_card.dart';
import '../viewmodels/statistics_cubit.dart';
import '../viewmodels/statistics_state.dart';
import '../models/tasbih_session.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF131B18),
      appBar: AppBar(
        title: const Text("الإحصائيات", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => AppNavigator.pop(context),
        ),
      ),
      body: BlocBuilder<StatisticsCubit, StatisticsState>(
        builder: (context, state) {
          List<TasbihSession> sessions = [];
          int total = 0;
          if (state is StatisticsInitial) {
            sessions = state.sessions;
            total = state.totalTasbihs;
          } else if (state is StatisticsUpdated) {
            sessions = state.sessions;
            total = state.totalTasbihs;
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CustomCard(
                  padding: const EdgeInsets.all(24),
                  backgroundColor: const Color(0xFF1E2824),
                  child: Column(
                    children: [
                      const Icon(Icons.bar_chart, size: 48, color: Color(0xFF33D176)),
                      const SizedBox(height: 16),
                      const Text(
                        "إجمالي التسبيحات",
                        style: TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        "$total",
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 48,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                const Text(
                  "الجلسات السابقة",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                Expanded(
                  child: sessions.isEmpty
                      ? const Center(
                          child: Text(
                            "لا توجد جلسات محفوظة بعد",
                            style: TextStyle(color: Colors.grey),
                          ),
                        )
                      : ListView.builder(
                          itemCount: sessions.length,
                          itemBuilder: (context, index) {
                            final session = sessions[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: CustomCard(
                                padding: EdgeInsets.zero,
                                child: ListTile(
                                  leading: const CircleAvatar(
                                    backgroundColor: Color(0xFF33D176),
                                    child: Icon(Icons.history, color: Colors.black),
                                  ),
                                  title: Text(
                                    "${session.count} تسبيحة",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  subtitle: Text(
                                    "${session.date.year}/${session.date.month}/${session.date.day} - ${session.date.hour}:${session.date.minute.toString().padLeft(2, '0')}",
                                    style: const TextStyle(color: Colors.grey),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
