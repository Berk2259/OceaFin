import 'package:flutter/material.dart';
import 'package:oceafin/state/player_state.dart';
import 'package:flutter_svg/flutter_svg.dart';

class StoreScreen extends StatelessWidget {
  final PlayerState playerState;

  const StoreScreen({super.key, required this.playerState});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: playerState,
      builder: (context, _) {
        return Container(
          color: const Color(0xFFFBF5EA),
          child: Column(
            children: [
              // 1. Kırmızı-Krem Çizgili Tente
              SizedBox(
                height: 54,
                child: Row(
                  children: List.generate(
                    9,
                    (i) => Expanded(
                      child: Container(
                        color: i.isEven
                            ? const Color(0xFFDC2626)
                            : const Color(0xFFFFFBEB),
                      ),
                    ),
                  ),
                ),
              ),

              // 2. Koyu Ahşap "Kaptan'ın Dükkanı" Barı
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                decoration: const BoxDecoration(
                  color: Color(0xFF3B2618),
                  border: Border(
                    bottom: BorderSide(color: Color(0xFFD97706), width: 3),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Kaptan'ın Dükkanı",
                      style: TextStyle(
                        color: Color(0xFFFEF3C7),
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          '🪙 ${playerState.gold}',
                          style: const TextStyle(
                            color: Color(0xFFFEF3C7),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Text(
                          '💎 ${playerState.pearls}',
                          style: const TextStyle(
                            color: Color(0xFFFEF3C7),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // İçerik buraya gelecek (Parça 2, 3, 4)
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                  children: [
                    // Parça 2: Günlük Ücretsiz Sandık
                    Container(
                      padding: const EdgeInsets.fromLTRB(2, 2, 2, 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF34D399),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFECFDF5), Color(0xFFD1FAE5)],
                          ),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                SvgPicture.asset(
                                  'assets/images/daily_chest.svg',
                                  height: 40,
                                ),
                                const SizedBox(width: 10),
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Günlük Ücretsiz Sandık',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF065F46),
                                      ),
                                    ),
                                    SizedBox(height: 2),
                                    Text(
                                      'Her gün gel, ücretsiz ödülünü al!',
                                      style: TextStyle(
                                        fontSize: 11.5,
                                        color: Color(0xFF047857),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.fromLTRB(0, 0, 0, 3),
                              decoration: BoxDecoration(
                                color: const Color(0xFF047857),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF10B981),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Text(
                                  'AL!',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12.5,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                                        const SizedBox(height: 14),

                    // Parça 3: Ahşap Olta Geliştirme Kartı
                    Container(
                      padding: const EdgeInsets.fromLTRB(2, 2, 2, 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD6C09D),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFFDF8),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 52,
                                  height: 52,
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFEF3C7),
                                    borderRadius: BorderRadius.circular(14),
                                  ),
                                  child: const Center(
                                    child: Text('🎣', style: TextStyle(fontSize: 28)),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Ahşap Olta • Sv. ${playerState.rodLevel}',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF291D14),
                                      ),
                                    ),
                                    const Text(
                                      'Geliştirerek daha ağır balık tut',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF785A3D),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            // Güç Barı
                            Row(
                              children: [
                                const SizedBox(
                                  width: 44,
                                  child: Text('Güç', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: Color(0xFF6B4F35))),
                                ),
                                Expanded(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(999),
                                    child: LinearProgressIndicator(
                                      value: (playerState.rodLevel * 0.15).clamp(0.15, 1.0),
                                      minHeight: 7,
                                      backgroundColor: const Color(0xFFE7DECB),
                                      valueColor: const AlwaysStoppedAnimation(Color(0xFF0284C7)),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text('+${playerState.rodLevel * 10}%', style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: Color(0xFF6B4F35))),
                              ],
                            ),
                            const SizedBox(height: 7),
                            // Şans Barı
                            Row(
                              children: [
                                const SizedBox(
                                  width: 44,
                                  child: Text('Şans', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: Color(0xFF6B4F35))),
                                ),
                                Expanded(
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(999),
                                    child: LinearProgressIndicator(
                                      value: (playerState.rodLevel * 0.1).clamp(0.1, 1.0),
                                      minHeight: 7,
                                      backgroundColor: const Color(0xFFE7DECB),
                                      valueColor: const AlwaysStoppedAnimation(Color(0xFFF59E0B)),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text('+${playerState.rodLevel * 5}%', style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold, color: Color(0xFF6B4F35))),
                              ],
                            ),
                            const SizedBox(height: 14),
                            // Yükselt Butonu
                            GestureDetector(
                              onTap: () {
                                final ok = playerState.upgradeRod();
                                if (!ok) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Yeterli altının yok!')),
                                  );
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.fromLTRB(0, 0, 0, 4),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFB45309),
                                  borderRadius: BorderRadius.circular(13),
                                ),
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(vertical: 10),
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [Color(0xFFF59E0B), Color(0xFFD97706)],
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                    ),
                                    borderRadius: BorderRadius.circular(13),
                                  ),
                                  child: Text(
                                    'Yükselt • 🪙 ${playerState.upgradeCost}',
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                                        const SizedBox(height: 14),

                    // Parça 4: Sandık Rafları
                    Row(
                      children: [
                        // Gümüş Sandık
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.fromLTRB(2, 2, 2, 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFFD6C09D),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFFDF8),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                children: [
                                  SvgPicture.asset('assets/images/silver_chest.svg', height: 54),
                                  const SizedBox(height: 6),
                                  const Text(
                                    'Gümüş Sandık',
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF291D14),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.symmetric(vertical: 6),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF3B2618),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Text(
                                      '💎 25',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Color(0xFFFDE68A),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Efsanevi Sandık
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.fromLTRB(2, 2, 2, 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF59E0B),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFFDF8),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Column(
                                children: [
                                  SvgPicture.asset('assets/images/legendary_chest.svg', height: 54),
                                  const SizedBox(height: 6),
                                  const Text(
                                    'Efsanevi Sandık',
                                    style: TextStyle(
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF291D14),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Container(
                                    width: double.infinity,
                                    padding: const EdgeInsets.symmetric(vertical: 6),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFD97706),
                                      borderRadius: BorderRadius.circular(10),
                                    ),
                                    child: const Text(
                                      '💎 80',
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}