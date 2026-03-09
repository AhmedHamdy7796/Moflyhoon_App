import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:moflyhoon/features/duas/viewmodels/duas_state.dart';
import '../repositories/duas_repository.dart';
import '../models/dua_item.dart';

class DuasCubit extends Cubit<DuasState> {
  final DuasRepository _repository;

  DuasCubit(this._repository) : super(DuasInitial());

  Future<void> loadDuas() async {
    emit(DuasLoading());
    try {
      final duasMap = await _repository.getDuas();
      final List<String> categories = duasMap.keys.toList();
      final List<DuaItem> allDuas = [];
      duasMap.values.forEach((list) => allDuas.addAll(list));

      emit(DuasLoaded(categories: categories, allDuas: allDuas));
    } catch (e) {
      emit(DuasError(e.toString()));
    }
  }
}
