import 'package:flutter/material.dart';
import 'package:oceafin/state/player_state.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:oceafin/Screens/rods_screen.dart';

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
                    // 1. Kaptan Başlangıç Paketi (-%70)
                    Container(
                      padding: const EdgeInsets.fromLTRB(2, 2, 2, 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFBBF24),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFDC2626), Color(0xFFEA580C)],
                          ),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFDE047),
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: const Text(
                                    '🔥 -%70 TEK SEFERLİK',
                                    style: TextStyle(
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF713F12),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 5),
                                const Text(
                                  'Kaptan Başlangıç Paketi',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 15.5,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                const Text(
                                  '1x Efsanevi Sandık + 100 💎',
                                  style: TextStyle(color: Colors.white70, fontSize: 11.5),
                                ),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.fromLTRB(0, 0, 0, 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFF15803D),
                                borderRadius: BorderRadius.circular(13),
                              ),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [Color(0xFF4ADE80), Color(0xFF16A34A)],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                  ),
                                  borderRadius: BorderRadius.circular(13),
                                ),
                                child: const Text(
                                  '₺49,99',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // 2. Aktif Olta Şeridi
                    Container(
                      padding: const EdgeInsets.fromLTRB(2, 2, 2, 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD6C09D),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Material(
                        color: const Color(0xFFFFFDF8),
                        borderRadius: BorderRadius.circular(14),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => RodsScreen(playerState: playerState),
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                            child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 40,
                                    height: 40,
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFEF3C7),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: SvgPicture.asset(
                                      playerState.equippedRod.imagePath,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Aktif: ${playerState.equippedRod.name}',
                                        style: const TextStyle(
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF291D14),
                                        ),
                                      ),
                                      Text(
                                        '${playerState.equippedRod.rarity.name.toUpperCase()} • +${playerState.equippedRod.powerBonus}% Güç',
                                        style: const TextStyle(fontSize: 11, color: Color(0xFF785A3D)),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const Text(
                                'Oltalarım ›',
                                style: TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFB45309),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                    const SizedBox(height: 16),

                    // 3. Olta Sandıkları Başlık
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '🎁 Olta Sandıkları',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF5C4028),
                          ),
                        ),
                        Text(
                          'Nadir olta çıkar!',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF9A7B5C),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // 4. 3'lü Sandık Rafı (Ahşap • Gümüş • Efsanevi)
                    Row(
                      children: [
                        Expanded(
                          child: _buildChestCard(
                            svgPath: 'assets/images/daily_chest.svg',
                            title: 'Ahşap',
                            price: '🪙 100',
                            borderColor: const Color(0xFFB45309),
                            btnColor: const Color(0xFFB45309),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _buildChestCard(
                            svgPath: 'assets/images/silver_chest.svg',
                            title: 'Gümüş',
                            price: '💎 25',
                            borderColor: const Color(0xFF2563EB),
                            btnColor: const Color(0xFF2563EB),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _buildChestCard(
                            svgPath: 'assets/images/legendary_chest.svg',
                            title: 'Efsanevi',
                            price: '💎 80',
                            borderColor: const Color(0xFFF59E0B),
                            btnColor: const Color(0xFFD97706),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 14),

                    // 5. Günlük Ücretsiz Sandık
                    Container(
                      padding: const EdgeInsets.fromLTRB(2, 2, 2, 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF34D399),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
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
                                SvgPicture.asset('assets/images/daily_chest.svg', height: 40),
                                const SizedBox(width: 10),
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Günlük Ücretsiz Sandık',
                                      style: TextStyle(
                                        fontSize: 13.5,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF065F46),
                                      ),
                                    ),
                                    Text(
                                      'Bugünkü hakkın hazır!',
                                      style: TextStyle(fontSize: 11, color: Color(0xFF047857)),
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
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
    Widget _buildChestCard({
    required String svgPath,
    required String title,
    required String price,
    required Color borderColor,
    required Color btnColor,
  }) {
    return Container(
      padding: const EdgeInsets.fromLTRB(2, 2, 2, 5),
      decoration: BoxDecoration(
        color: borderColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFFFFFDF8),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            SvgPicture.asset(svgPath, height: 48),
            const SizedBox(height: 6),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.bold,
                color: Color(0xFF291D14),
              ),
            ),
            const SizedBox(height: 7),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 5),
              decoration: BoxDecoration(
                color: btnColor,
                borderRadius: BorderRadius.circular(9),
              ),
              child: Text(
                price,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 11.5,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}