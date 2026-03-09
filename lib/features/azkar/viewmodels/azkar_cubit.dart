import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import '../models/azkar_category.dart';
import '../models/azkar_item.dart';
import 'azkar_state.dart';
import '../repositories/azkar_repository.dart';

class AzkarCubit extends Cubit<AzkarState> {
  final AzkarRepository _azkarRepository;

  AzkarCubit(this._azkarRepository) : super(AzkarInitial());

  Future<void> loadAzkar() async {
    emit(AzkarLoading());
    try {
      final azkarMap = await _azkarRepository.getAzkar();

      final List<AzkarCategory> categories = [];
      final List<AzkarItem> allAzkar = [];

      azkarMap.forEach((key, list) {
        // Map slug keys to readable titles and icons
        final category = _mapSlugToCategory(key);
        categories.add(category);

        // Add items to the flat list with the category title assigned
        for (var item in list) {
          allAzkar.add(
            AzkarItem(
              id: item.id,
              text: item.text,
              count: item.count,
              category: category.title,
              source: item.source,
              reward: item.reward,
            ),
          );
        }
      });

      emit(AzkarLoaded(categories: categories, allAzkar: allAzkar));
    } catch (e) {
      emit(AzkarError(e.toString()));
    }
  }

  AzkarCategory _mapSlugToCategory(String slug) {
    switch (slug) {
      case 'morning_azkar':
        return AzkarCategory(
          title: 'أذكار الصباح',
          icon: Icons.wb_sunny_outlined,
        );
      case 'evening_azkar':
        return AzkarCategory(
          title: 'أذكار المساء',
          icon: Icons.nightlight_round,
        );
      case 'sleep_azkar':
        return AzkarCategory(title: 'أذكار النوم', icon: Icons.bed);
      case 'prayer_azkar':
        return AzkarCategory(title: 'أذكار الصلاة', icon: Icons.mosque);
      case 'mosque_azkar':
        return AzkarCategory(title: 'أذكار المسجد', icon: Icons.mosque);
      case 'adhan_azkar':
        return AzkarCategory(
          title: 'أذكار الأذان',
          icon: Icons.notifications_none,
        );
      case 'wudu_azkar':
        return AzkarCategory(
          title: 'أذكار الوضوء',
          icon: Icons.water_drop_outlined,
        );
      case 'food_azkar':
        return AzkarCategory(title: 'أذكار الطعام', icon: Icons.restaurant);
      case 'home_azkar':
        return AzkarCategory(title: 'أذكار المنزل', icon: Icons.home_outlined);
      default:
        return AzkarCategory(
          title: slug.replaceAll('_', ' '),
          icon: Icons.book,
        );
    }
  }

  List<AzkarItem> getAzkarByCategory(String category) {
    if (state is AzkarLoaded) {
      final loadedState = state as AzkarLoaded;
      return loadedState.allAzkar
          .where((item) => item.category == category)
          .toList();
    }
    return [];
  }
}
