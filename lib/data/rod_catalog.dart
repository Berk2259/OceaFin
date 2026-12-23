import 'package:oceafin/models/fish.dart';
import 'package:oceafin/models/rod.dart';

const List<Rod> rodCatalog = [
  Rod(
    id: 'wood',
    name: 'Ahşap Olta',
    rarity: FishRarity.common,
    powerBonus: 10,
    luckBonus: 5,
    imagePath: 'assets/images/wood_rod.svg',
  ),
  Rod(
    id: 'coral',
    name: 'Mercan Oltası',
    rarity: FishRarity.rare,
    powerBonus: 25,
    luckBonus: 12,
    imagePath: 'assets/images/coral_rod.svg',
  ),
  Rod(
    id: 'storm',
    name: 'Fırtına Oltası',
    rarity: FishRarity.epic,
    powerBonus: 45,
    luckBonus: 22,
    imagePath: 'assets/images/storm_rod.svg',
  ),
  Rod(
    id: 'poseidon',
    name: 'Poseidon Oltası',
    rarity: FishRarity.legendary,
    powerBonus: 80,
    luckBonus: 40,
    imagePath: 'assets/images/poseidon_rod.svg',
  ),
];