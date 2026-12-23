enum FishRarity { common, rare, epic, legendary }

class Fish {
  final String id;
  final String name;
  final FishRarity rarity;
  final double minWeight;
  final double maxWeight;
  final double difficulty;
  final int baseGold;
  final String imagePath;
  Fish({
    required this.id,
    required this.name,
    required this.rarity,
    required this.minWeight,
    required this.maxWeight,
    required this.difficulty,
    required this.baseGold,
    required this.imagePath,
  });
}
