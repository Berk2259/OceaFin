import 'package:flutter/foundation.dart';
import 'package:oceafin/data/rod_catalog.dart';
import 'package:oceafin/models/fish.dart';
import 'package:oceafin/models/rod.dart';
import 'package:oceafin/models/chest_reward.dart';

class PlayerState extends ChangeNotifier {
  int gold = 500;
  int pearls = 200;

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
    // Sandık aç: yeterli bakiye yoksa null döner, varsa ödülü hesaba işleyip döner
  ChestReward? openChest(ChestType type) {
    if (type == ChestType.wooden && gold < 100) return null;
    if (type == ChestType.silver && pearls < 25) return null;
    if (type == ChestType.legendary && pearls < 80) return null;

    if (type == ChestType.wooden) gold -= 100;
    if (type == ChestType.silver) pearls -= 25;
    if (type == ChestType.legendary) pearls -= 80;

    final reward = rollChestReward(type);

    if (reward.type == RewardType.gold) {
      gold += reward.amount;
    } else if (reward.type == RewardType.pearls) {
      pearls += reward.amount;
    } else if (reward.type == RewardType.rod && reward.rod != null) {
      final alreadyHas = unlockedRodIds.contains(reward.rod!.id);
      if (alreadyHas) {
        gold += 100; // Zaten varsa +100 Altın telafi
        notifyListeners();
        return ChestReward(
          type: RewardType.rod,
          rod: reward.rod,
          amount: 100,
          isDuplicateRod: true,
        );
      } else {
        unlockedRodIds.add(reward.rod!.id);
      }
    }

    notifyListeners();
    return reward;
  }
}