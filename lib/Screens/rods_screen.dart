import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:oceafin/data/rod_catalog.dart';
import 'package:oceafin/models/fish.dart';
import 'package:oceafin/state/player_state.dart';

class RodsScreen extends StatelessWidget {
  final PlayerState playerState;

  const RodsScreen({super.key, required this.playerState});

  Color _rarityColor(FishRarity rarity) {
    switch (rarity) {
      case FishRarity.common:
        return const Color(0xFF64748B);
      case FishRarity.rare:
        return const Color(0xFF0284C7);
      case FishRarity.epic:
        return const Color(0xFF9333EA);
      case FishRarity.legendary:
        return const Color(0xFFF59E0B);
    }
  }

  Color _rarityBg(FishRarity rarity) {
    switch (rarity) {
      case FishRarity.common:
        return const Color(0xFFF1F5F9);
      case FishRarity.rare:
        return const Color(0xFFE0F2FE);
      case FishRarity.epic:
        return const Color(0xFFF3E8FF);
      case FishRarity.legendary:
        return const Color(0xFFFEF3C7);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: playerState,
      builder: (context, _) {
        final unlockedCount = playerState.unlockedRodIds.length;

        return Scaffold(
          backgroundColor: const Color(0xFFFBF5EA),
          body: Column(
            children: [
              // Koyu Ahşap Üst Bar
              Container(
                padding: const EdgeInsets.fromLTRB(16, 48, 16, 14),
                decoration: const BoxDecoration(
                  color: Color(0xFF3B2618),
                  border: Border(
                    bottom: BorderSide(color: Color(0xFFD97706), width: 3),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: Colors.white12,
                          borderRadius: BorderRadius.circular(11),
                        ),
                        child: const Icon(Icons.chevron_left, color: Color(0xFFFEF3C7)),
                      ),
                    ),
                    const Text(
                      'Oltalarım',
                      style: TextStyle(
                        color: Color(0xFFFEF3C7),
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD97706),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        '$unlockedCount/${rodCatalog.length}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Yatay Olta Kartları Listesi
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: rodCatalog.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final rod = rodCatalog[index];
                    final isUnlocked = playerState.unlockedRodIds.contains(rod.id);
                    final isEquipped = playerState.equippedRodId == rod.id;
                    final rColor = _rarityColor(rod.rarity);
                    final borderColor = isUnlocked ? rColor : const Color(0xFFCBBFA9);

                    return Container(
                      padding: const EdgeInsets.fromLTRB(2, 2, 2, 5),
                      decoration: BoxDecoration(
                        color: borderColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: isUnlocked
                              ? const Color(0xFFFFFDF8)
                              : const Color(0xFFEDE6D9),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          children: [
                            // Olta Görseli (Kilitliyse silüet + köşe kilit)
                            Container(
                              width: 66,
                              height: 66,
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: _rarityBg(rod.rarity),
                                borderRadius: BorderRadius.circular(15),
                              ),
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  SvgPicture.asset(
                                    rod.imagePath,
                                    fit: BoxFit.contain,
                                    colorFilter: isUnlocked
                                        ? null
                                        : const ColorFilter.mode(
                                            Color(0xFF94A3B8),
                                            BlendMode.srcIn,
                                          ),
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
                            const SizedBox(width: 12),

                            // İsim + Güç/Şans Hapları
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    rod.rarity.name.toUpperCase(),
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: isUnlocked ? rColor : const Color(0xFF94A3B8),
                                    ),
                                  ),
                                  Text(
                                    rod.name,
                                    style: const TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF291D14),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFE0F2FE),
                                          borderRadius: BorderRadius.circular(7),
                                        ),
                                        child: Text(
                                          '⚡ +${rod.powerBonus}%',
                                          style: const TextStyle(
                                            fontSize: 10.5,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFF0369A1),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 5),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFFEF3C7),
                                          borderRadius: BorderRadius.circular(7),
                                        ),
                                        child: Text(
                                          '🍀 +${rod.luckBonus}%',
                                          style: const TextStyle(
                                            fontSize: 10.5,
                                            fontWeight: FontWeight.bold,
                                            color: Color(0xFFB45309),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            // Sağ Buton (Aktif / Kuşan / Kilitli)
                            GestureDetector(
                              onTap: isUnlocked && !isEquipped
                                  ? () => playerState.equipRod(rod.id)
                                  : null,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  color: isEquipped
                                      ? const Color(0xFF10B981)
                                      : (isUnlocked ? rColor : const Color(0xFF64748B)),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  isEquipped
                                      ? 'Aktif'
                                      : (isUnlocked ? 'Kuşan' : '🔒 Kilitli'),
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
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