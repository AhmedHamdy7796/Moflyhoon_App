import 'package:moflyhoon/features/duas/models/dua_item.dart';

abstract class DuasState {}

class DuasInitial extends DuasState {}

class DuasLoading extends DuasState {}

class DuasLoaded extends DuasState {
  final List<String> categories;
  final List<DuaItem> allDuas;

  DuasLoaded({required this.categories, required this.allDuas});
}

class DuasError extends DuasState {
  final String message;
  DuasError(this.message);
}
