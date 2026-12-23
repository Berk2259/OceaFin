import 'package:flutter/foundation.dart';
import 'package:oceafin/models/fish.dart';

class PlayerState extends ChangeNotifier {
  int gold = 0;
  int pearls = 15;
  int rodLevel = 1;

  // Koleksiyon: balık id -> tutulan en yüksek ağırlık (kg)
  final Map<String, double> bestWeights = {};

  int get upgradeCost => rodLevel * 50;

  // Balık tutulduğunda çağrılır
  void catchFish(Fish fish, double weight) {
    gold += fish.baseGold;

    final currentBest = bestWeights[fish.id] ?? 0;
    if (weight > currentBest) {
      bestWeights[fish.id] = weight;
    }

    notifyListeners();
  }

  // Olta geliştirildiğinde çağrılır
  bool upgradeRod() {
    if (gold < upgradeCost) return false;
    gold -= upgradeCost;
    rodLevel++;
    notifyListeners();
    return true;
  }
}