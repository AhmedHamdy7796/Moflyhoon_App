import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moflyhoon/features/duas/viewmodels/duas_cubit.dart';
import 'package:moflyhoon/features/duas/viewmodels/duas_state.dart';
import 'package:moflyhoon/core/navigation/app_navigator.dart';
import 'package:moflyhoon/core/widgets/custom_card.dart';

class DuasScreen extends StatefulWidget {
  const DuasScreen({super.key});

  @override
  State<DuasScreen> createState() => _DuasScreenState();
}

class _DuasScreenState extends State<DuasScreen> {
  String selectedCategory = "الكل";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF131B18),
      appBar: AppBar(
        title: const Text(
          "الأدعية والأذكار",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => AppNavigator.pop(context),
        ),
      ),
      body: BlocBuilder<DuasCubit, DuasState>(
        builder: (context, state) {
          if (state is DuasLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is DuasError) {
            return Center(
              child: Text(
                state.message,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }
          if (state is DuasLoaded) {
            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: state.allDuas.length,
                    itemBuilder: (context, index) {
                      final dua = state.allDuas[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: CustomCard(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Text(
                                dua.category == 'quran_duas' ? 'أدعية قرآنية' 
                                : (dua.category == 'prophetic_duas' ? 'أدعية نبوية' 
                                : (dua.category == 'duas' ? 'أدعية عامة' : dua.category)),
                                textAlign: TextAlign.right,
                                style: const TextStyle(
                                  color: Color(0xFF33D176),
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                dua.text,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  height: 1.5,
                                ),
                              ),
                              const SizedBox(height: 8),
                              if (dua.source.isNotEmpty)
                                Text(
                                  dua.source,
                                  textAlign: TextAlign.left,
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                            ],
                          ),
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
}
