import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/plant.dart';
import 'dart:math';

final plantProvider = StateNotifierProvider<PlantNotifier, List<Plant>>(
      (ref) => PlantNotifier(),
);

class PlantNotifier extends StateNotifier<List<Plant>> {
  PlantNotifier() : super(_initialPlants);

  static final List<Plant> _initialPlants = [
    Plant(
      id: '1',
      name: 'Кактус',
      type: 'Кактусовые',
      lastWatered: DateTime.now().subtract(const Duration(days: 2)),
      imageUrl: 'assets/cactus.png',
    ),
    Plant(
      id: '2',
      name: 'Фикус',
      type: 'Тутовые',
      lastWatered: DateTime.now().subtract(const Duration(days: 1)),
      imageUrl: 'assets/ficus.png',
    ),
  ];
  void addPlant(Plant plant) {
    state = [...state, plant];
  }
  void removePlant(String id) {
    state = state.where((plant) => plant.id != id).toList();
  }

  int get plantCount => state.length;
}
final plantCountProvider = Provider<int>((ref) {
  final plants = ref.watch(plantProvider);
  return plants.length;
});