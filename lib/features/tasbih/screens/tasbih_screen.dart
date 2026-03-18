import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moflyhoon/features/tasbih/viewmodels/tasbih_cubit.dart';
import 'package:moflyhoon/features/tasbih/viewmodels/tasbih_state.dart';
import 'package:moflyhoon/core/navigation/app_navigator.dart';
import 'package:moflyhoon/core/widgets/custom_card.dart';
import 'package:moflyhoon/features/statistics/viewmodels/statistics_cubit.dart';

class TasbihScreen extends StatelessWidget {
  const TasbihScreen({super.key});

  final List<String> azkarList = const [
    "سبحان الله",
    "الحمد لله",
    "الله أكبر",
    "لا إله إلا الله",
  ];

  final List<String> freeAzkarOptions = const [
    "سبحان الله وبحمده",
    "أستغفر الله العظيم",
    "اللهم صل على نبينا محمد",
    "لا حول ولا قوة إلا بالله",
    "حسبي الله ونعم الوكيل",
    "لا إله إلا أنت سبحانك إني كنت من الظالمين"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF131B18),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text("سبحة رقمية", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => AppNavigator.pop(context),
        ),
      ),
      body: BlocBuilder<TasbihCubit, TasbihState>(
        builder: (context, state) {
          final isFreeMode = state.isFreeMode;
          
          String currentZikr = "";
          int displayCounter = state.counter;
          double progress = 1.0;

          if (isFreeMode) {
             currentZikr = state.selectedDhikr ?? freeAzkarOptions.first;
             // progress full ring for free mode
             progress = 1.0; 
          } else {
             int logicCounter = state.counter > 0 ? state.counter - 1 : 0;
             final zikrIndex = (logicCounter ~/ 33) % azkarList.length;
             currentZikr = azkarList[zikrIndex];
             // In cyclic mode show 1..33
             if (state.counter == 0) {
               displayCounter = 0;
               progress = 0;
             } else {
               int m = state.counter % 33;
               displayCounter = m == 0 ? 33 : m;
               progress = displayCounter / 33.0;
             }
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                // Mode Switcher Custom Card
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E2824),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                             if(isFreeMode) {
                               context.read<TasbihCubit>().resetAndSetMode(isFreeMode: false);
                             }
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: !isFreeMode ? const Color(0xFF33D176) : Colors.transparent,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Center(
                              child: Text(
                                "تسبيح مقيد",
                                style: TextStyle(
                                  color: !isFreeMode ? Colors.black : Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                             if(!isFreeMode) {
                               context.read<TasbihCubit>().resetAndSetMode(isFreeMode: true, selectedDhikr: freeAzkarOptions.first);
                             }
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            decoration: BoxDecoration(
                              color: isFreeMode ? const Color(0xFF33D176) : Colors.transparent,
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Center(
                              child: Text(
                                "تسبيح حر",
                                style: TextStyle(
                                  color: isFreeMode ? Colors.black : Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 20),

                // Top Card info
                CustomCard(
                  padding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 16,
                  ),
                  child: Column(
                    children: [
                      const Text(
                        "الذكر الحالي",
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                      const SizedBox(height: 10),
                      if(isFreeMode)
                        DropdownButtonHideUnderline(
                          child: DropdownButton<String>(
                            value: currentZikr,
                            isExpanded: true,
                            dropdownColor: const Color(0xFF1E2824),
                            icon: const Icon(Icons.arrow_drop_down, color: Color(0xFF33D176)),
                            items: freeAzkarOptions.map((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(
                                  value,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              );
                            }).toList(),
                            onChanged: (newValue) {
                              context.read<TasbihCubit>().resetAndSetMode(isFreeMode: true, selectedDhikr: newValue);
                            },
                          ),
                        )
                      else  
                        Text(
                          currentZikr,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),

                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E2824),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.green.withOpacity(0.3),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.flag,
                              color: Colors.green,
                              size: 14,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              isFreeMode ? "المجموع الحُر: ${state.counter}" : "المجموع الكلي: ${state.counter}", 
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),

                // Circular Counter
                GestureDetector(
                  onTap: () {
                    context.read<TasbihCubit>().increment();
                  },
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 250,
                        height: 250,
                        child: CircularProgressIndicator(
                          value: progress,
                          strokeWidth: 8,
                          backgroundColor: const Color(0xFF1E2824),
                          color: const Color(0xFF33D176),
                        ),
                      ),
                      SizedBox(
                        width: 220,
                        height: 220,
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                const Color(0xFF33D176).withOpacity(0.1),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "$displayCounter",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 60,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Text(
                            "عدد التسبيحات",
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const Spacer(),

                // Controls
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildControlItem(
                      Icons.refresh,
                      "تصفير",
                      onTap: () => context.read<TasbihCubit>().reset(),
                    ),
                    _buildControlItem(Icons.vibration, "اهتزاز"),
                    _buildControlItem(Icons.volume_off, "صامت"),
                  ],
                ),
                const SizedBox(height: 20),

                // Save Button
                CustomCard(
                  backgroundColor: const Color(0xFF33D176),
                  height: 50,
                  onTap: () {
                    if (state.counter > 0) {
                      context.read<StatisticsCubit>().saveSession(state.counter);
                      context.read<TasbihCubit>().reset();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("تم حفظ الجلسة بنجاح", style: TextStyle(color: Colors.black)),
                          backgroundColor: Color(0xFF33D176),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    }
                  },
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.save, color: Colors.black),
                      SizedBox(width: 8),
                      Text(
                        "حفظ الجلسة",
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildControlItem(IconData icon, String label, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: const BoxDecoration(
              color: Color(0xFF1E2824),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.grey),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }
}
