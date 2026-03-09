  import 'package:flutter/material.dart';
import 'package:quran_library/quran_library.dart';

class QuranListScreen extends StatefulWidget {
  const QuranListScreen({super.key});

  @override
  State<QuranListScreen> createState() => _QuranListScreenState();
}

class _QuranListScreenState extends State<QuranListScreen> with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Navigator(
      onGenerateRoute: (settings) {
        return MaterialPageRoute(
          builder: (nestedContext) => Scaffold(
            backgroundColor: const Color(0xFF131B18),
            appBar: AppBar(
              title: const Text("القرآن الكريم", style: TextStyle(color: Colors.white)),
              backgroundColor: Colors.transparent,
              elevation: 0,
              centerTitle: true,
            ),
            body: QuranLibraryScreen(
              parentContext: nestedContext,
              isDark: true,
              appLanguageCode: 'ar',
              useDefaultAppBar: false,
            ),
          ),
        );
      },
    );
  }
}
