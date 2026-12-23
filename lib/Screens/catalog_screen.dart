import 'package:flutter/material.dart';
import 'package:oceafin/data/fish_catalog.dart';
import 'package:oceafin/models/fish.dart';
import 'package:oceafin/state/player_state.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CatalogScreen extends StatelessWidget {
  final PlayerState playerState;

  const CatalogScreen({super.key, required this.playerState});

  Color _rarityColor(FishRarity rarity) {
    switch (rarity) {
      case FishRarity.common:
        return Colors.grey;
      case FishRarity.rare:
        return Colors.blue;
      case FishRarity.epic:
        return Colors.purple;
      case FishRarity.legendary:
        return Colors.amber;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: playerState,
      builder: (context, _) {
        final unlockedCount = playerState.bestWeights.length;
        final progress = unlockedCount / fishCatalog.length;

        return Container(
          color: const Color(0xFFE8F1FA),
          child: Column(
            children: [
              // Üst Mavi Gradyanlı Başlık
              Container(
                padding: const EdgeInsets.fromLTRB(20, 52, 20, 20),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF0284C7), Color(0xFF2563EB)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(26),
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Koleksiyon',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white24,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: Colors.white38,
                              width: 1.5,
                            ),
                          ),
                          child: Text(
                            '🏆 $unlockedCount/${fishCatalog.length}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    // Altın İlerleme Çubuğu
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: progress < 0.06 ? 0.06 : progress,
                        minHeight: 12,
                        backgroundColor: Colors.black26,
                        valueColor: const AlwaysStoppedAnimation(
                          Color(0xFFF59E0B),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Mevcut liste (Parça 2'de GridView yapacağız)
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 13,
                    mainAxisSpacing: 13,
                    childAspectRatio: 0.78,
                  ),
                  itemCount: fishCatalog.length,
                  itemBuilder: (context, index) {
                    final fish = fishCatalog[index];
                    final bestWeight = playerState.bestWeights[fish.id];
                    final isUnlocked = bestWeight != null;
                    final borderColor = isUnlocked
                        ? _rarityColor(fish.rarity)
                        : const Color(0xFFCBD5E1);

                    // 3D alt kenarlıklı oyun kartı
                    return Container(
                      padding: const EdgeInsets.fromLTRB(2, 2, 2, 5),
                      decoration: BoxDecoration(
                        color: borderColor,
                        borderRadius: BorderRadius.circular(22),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.06),
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: isUnlocked
                              ? Colors.white
                              : const Color(0xFFDCE5F0),
                          borderRadius: BorderRadius.circular(19),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // 1. Nadirlik Rozeti
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: _rarityColor(fish.rarity),
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                fish.rarity.name.toUpperCase(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ),

                            // 2. Balık Görsel Alanı (Parça 4'te gerçek çizimleri buraya koyacağız)
                          Container(
  width: 102,
  height: 68,
  padding: const EdgeInsets.all(6),
  decoration: BoxDecoration(
    color: isUnlocked
        ? const Color(0xFF0EA5E9).withValues(alpha: 0.10)
        : Colors.black.withValues(alpha: 0.06),
    borderRadius: BorderRadius.circular(16),
  ),
  child: Stack(
    alignment: Alignment.center,
    children: [
      SvgPicture.asset(
        fish.imagePath,
        fit: BoxFit.contain,
        colorFilter: isUnlocked
            ? null
            : const ColorFilter.mode(Color(0xFF94A3B8), BlendMode.srcIn),
      ),
      if (!isUnlocked)
        Positioned(
          bottom: 0,
          right: 0,
          child: Container(
            width: 22,
            height: 22,
            decoration: const BoxDecoration(
              color: Color(0xFF0F172A),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.lock, size: 12, color: Colors.white),
          ),
        ),
    ],
  ),
),

                            // 3. Balık İsmi
                            Text(
                              isUnlocked ? fish.name : '???',
                              style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.bold,
                                color: isUnlocked
                                    ? const Color(0xFF0F172A)
                                    : const Color(0xFF64748B),
                              ),
                            ),

                            // 4. Alt Etiketler (Rekor kg + Altın veya Kilitli yazısı)
                            if (isUnlocked)
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 7,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFE0F2FE),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      '${bestWeight.toStringAsFixed(2)} kg',
                                      style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF0369A1),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 7,
                                      vertical: 3,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFEF3C7),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      '🪙 ${fish.baseGold}',
                                      style: const TextStyle(
                                        fontSize: 11,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFFB45309),
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            else
                              const Text(
                                'Henüz yakalanmadı',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF64748B),
                                ),
                              ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
