import 'package:moflyhoon/features/azkar/models/azkar_category.dart';
import 'package:moflyhoon/features/azkar/models/azkar_item.dart';

abstract class AzkarState {}

class AzkarInitial extends AzkarState {}

class AzkarLoading extends AzkarState {}

class AzkarLoaded extends AzkarState {
  final List<AzkarCategory> categories;
  final List<AzkarItem> allAzkar;

  AzkarLoaded({required this.categories, required this.allAzkar});
}

class AzkarError extends AzkarState {
  final String message;
  AzkarError(this.message);
}
