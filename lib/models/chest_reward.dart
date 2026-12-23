import 'dart:math';
import 'package:oceafin/data/rod_catalog.dart';
import 'package:oceafin/models/rod.dart';

enum ChestType { daily, wooden, silver, legendary }

enum RewardType { gold, pearls, rod }

class ChestReward {
  final RewardType type;
  final int amount;
  final Rod? rod;
  final bool isDuplicateRod;

  const ChestReward({
    required this.type,
    this.amount = 0,
    this.rod,
    this.isDuplicateRod = false,
  });
}

ChestReward rollChestReward(ChestType chest) {
  final rng = Random();
  final roll = rng.nextInt(100);

  switch (chest) {
    case ChestType.daily:
      if (roll < 60) return ChestReward(type: RewardType.gold, amount: 25 + rng.nextInt(26));
      if (roll < 90) return ChestReward(type: RewardType.pearls, amount: 3 + rng.nextInt(5));
      return ChestReward(type: RewardType.rod, rod: rodCatalog[1]);
    case ChestType.wooden:
      if (roll < 55) return ChestReward(type: RewardType.gold, amount: 60 + rng.nextInt(60));
      if (roll < 80) return ChestReward(type: RewardType.pearls, amount: 5 + rng.nextInt(8));
      return ChestReward(type: RewardType.rod, rod: rodCatalog[1]);
    case ChestType.silver:
      if (roll < 40) return ChestReward(type: RewardType.gold, amount: 150 + rng.nextInt(100));
      if (roll < 65) return ChestReward(type: RewardType.pearls, amount: 12 + rng.nextInt(10));
      if (roll < 90) return ChestReward(type: RewardType.rod, rod: rodCatalog[1]);
      return ChestReward(type: RewardType.rod, rod: rodCatalog[2]);
    case ChestType.legendary:
      if (roll < 25) return ChestReward(type: RewardType.gold, amount: 400 + rng.nextInt(200));
      if (roll < 45) return ChestReward(type: RewardType.pearls, amount: 30 + rng.nextInt(25));
      if (roll < 80) return ChestReward(type: RewardType.rod, rod: rodCatalog[2]);
      return ChestReward(type: RewardType.rod, rod: rodCatalog[3]);
  }
}