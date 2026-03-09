import 'package:flutter_bloc/flutter_bloc.dart';
import '../models/tasbih_session.dart';
import 'statistics_state.dart';

class StatisticsCubit extends Cubit<StatisticsState> {
  StatisticsCubit() : super(StatisticsInitial());

  void saveSession(int count) {
    if (count == 0) return;
    
    List<TasbihSession> currentSessions = [];
    int total = 0;
    
    if (state is StatisticsInitial) {
      currentSessions = List.from((state as StatisticsInitial).sessions);
      total = (state as StatisticsInitial).totalTasbihs;
    } else if (state is StatisticsUpdated) {
      currentSessions = List.from((state as StatisticsUpdated).sessions);
      total = (state as StatisticsUpdated).totalTasbihs;
    }

    currentSessions.insert(0, TasbihSession(count: count, date: DateTime.now()));
    total += count;

    emit(StatisticsUpdated(currentSessions, total));
  }
}
