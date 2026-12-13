import 'package:oceafin/models/fish.dart';

final List<Fish> fishCatalog = [
  Fish(
    id: 'sadine',
    name: 'Sardalya',
    rarity: FishRarity.common,
    minWeight: 0.2,
    maxWeight: 0.6,
    difficulty: 0.1,
    baseGold: 10,
  ),
  Fish(
    id: 'mackerel',
    name: 'Uskumru',
    rarity: FishRarity.common,
    minWeight: 0.5,
    maxWeight: 1.5,
    difficulty: 0.3,
    baseGold: 20,
  ),
  Fish(
    id: 'clownfish',
    name: 'Palyaço Balığı',
    rarity: FishRarity.rare,
    minWeight: 0.3,
    maxWeight: 0.8,
    difficulty: 0.5,
    baseGold: 50,
  ),
  Fish(
    id: 'swordfish',
    name: 'Kılıç Balığı',
    rarity: FishRarity.epic,
    minWeight: 15.0,
    maxWeight: 45.0,
    difficulty: 0.75,
    baseGold: 150,
  ),
  Fish(
    id: 'golden_koi',
    name: 'Altın Koi',
    rarity: FishRarity.legendary,
    minWeight: 5.0,
    maxWeight: 12.0,
    difficulty: 0.9,
    baseGold: 500,
  ),
];
