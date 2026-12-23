import 'package:oceafin/models/fish.dart';

class Rod {
  final String id;
  final String name;
  final FishRarity rarity;
  final int powerBonus; // Örn: 10 (%10)
  final int luckBonus;  // Örn: 5 (%5)
  final String imagePath;

  const Rod({
    required this.id,
    required this.name,
    required this.rarity,
    required this.powerBonus,
    required this.luckBonus,
    required this.imagePath,
  });
}