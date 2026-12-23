import 'package:flutter/foundation.dart';
import 'package:oceafin/data/rod_catalog.dart';
import 'package:oceafin/models/fish.dart';
import 'package:oceafin/models/rod.dart';

class PlayerState extends ChangeNotifier {
  int gold = 0;
  int pearls = 15;

  // Koleksiyon: balık id -> tutulan en yüksek ağırlık (kg)
  final Map<String, double> bestWeights = {};

  // Açık oltalar (başlangıçta sadece Ahşap Olta açık)
  final Set<String> unlockedRodIds = {'wood'};
  String equippedRodId = 'wood';

  Rod get equippedRod =>
      rodCatalog.firstWhere((r) => r.id == equippedRodId);

  // Balık tutulduğunda çağrılır
  void catchFish(Fish fish, double weight) {
    gold += fish.baseGold;

    final currentBest = bestWeights[fish.id] ?? 0;
    if (weight > currentBest) {
      bestWeights[fish.id] = weight;
    }

    notifyListeners();
  }

  // Oltayı kuşan
  void equipRod(String rodId) {
    if (!unlockedRodIds.contains(rodId)) return;
    equippedRodId = rodId;
    notifyListeners();
  }

  // Sandıktan yeni olta çıkınca aç
  void unlockRod(String rodId) {
    unlockedRodIds.add(rodId);
    notifyListeners();
  }
}