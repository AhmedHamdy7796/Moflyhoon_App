import '../models/tasbih_session.dart';

abstract class StatisticsState {}

class StatisticsInitial extends StatisticsState {
  final List<TasbihSession> sessions;
  final int totalTasbihs;

  StatisticsInitial({this.sessions = const [], this.totalTasbihs = 0});
}

class StatisticsUpdated extends StatisticsState {
  final List<TasbihSession> sessions;
  final int totalTasbihs;

  StatisticsUpdated(this.sessions, this.totalTasbihs);
}
