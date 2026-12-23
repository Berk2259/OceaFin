import 'dart:math';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:oceafin/models/chest_reward.dart';
import 'package:oceafin/models/fish.dart';
import 'package:oceafin/widgets/animated_chest.dart';
import 'package:oceafin/widgets/game_button.dart';

Future<void> showChestOpenDialog(
  BuildContext context, {
  required ChestType chestType,
  required ChestReward reward,
}) {
  return showGeneralDialog(
    context: context,
    barrierDismissible: false,
    barrierColor: Colors.transparent,
    transitionDuration: const Duration(milliseconds: 280),
    pageBuilder: (_, __, ___) => ChestOpenDialog(
      chestType: chestType,
      reward: reward,
    ),
  );
}

class ChestOpenDialog extends StatefulWidget {
  final ChestType chestType;
  final ChestReward reward;

  const ChestOpenDialog({
    super.key,
    required this.chestType,
    required this.reward,
  });

  @override
  State<ChestOpenDialog> createState() => _ChestOpenDialogState();
}

class _ChestOpenDialogState extends State<ChestOpenDialog>
    with TickerProviderStateMixin {
  late final AnimationController _shakeCtrl;
  late final AnimationController _enterCtrl;

  bool _isOpen = false;
  bool _showFlash = false;
  bool _showButton = false;

  @override
  void initState() {
    super.initState();
    _enterCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    )..forward();

    _shakeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 950),
    );

    _runSequence();
  }

  Future<void> _runSequence() async {
    await Future.delayed(const Duration(milliseconds: 520));
    if (!mounted) return;
    HapticFeedback.lightImpact();
    await _shakeCtrl.forward();
    if (!mounted) return;

    // Kapak açılır + flaş + ödül yükselir!
    HapticFeedback.heavyImpact();
    setState(() {
      _isOpen = true;
      _showFlash = true;
    });

    await Future.delayed(const Duration(milliseconds: 140));
    if (mounted) setState(() => _showFlash = false);

    await Future.delayed(const Duration(milliseconds: 260));
    if (mounted) setState(() => _showButton = true);
  }

  @override
  void dispose() {
    _shakeCtrl.dispose();
    _enterCtrl.dispose();
    super.dispose();
  }

  Color _rewardColor() {
    if (widget.reward.type == RewardType.gold) return const Color(0xFFEAB308);
    if (widget.reward.type == RewardType.pearls) return const Color(0xFF38BDF8);
    switch (widget.reward.rod?.rarity) {
      case FishRarity.rare:
        return const Color(0xFF0284C7);
      case FishRarity.epic:
        return const Color(0xFF9333EA);
      case FishRarity.legendary:
        return const Color(0xFFF59E0B);
      default:
        return const Color(0xFF64748B);
    }
  }

  String _rewardBadge() {
    if (widget.reward.type == RewardType.gold) return 'ALTIN ÖDÜLÜ';
    if (widget.reward.type == RewardType.pearls) return 'ELMAS ÖDÜLÜ';
    if (widget.reward.isDuplicateRod) return 'TEKRAR OLTA • TELAFİ';
    return '${widget.reward.rod!.rarity.name.toUpperCase()} OLTA';
  }

  String _rewardTitle() {
    if (widget.reward.type == RewardType.gold) return '+${widget.reward.amount} Altın';
    if (widget.reward.type == RewardType.pearls) return '+${widget.reward.amount} Elmas';
    return widget.reward.rod!.name;
  }

  String _rewardSubtitle() {
    if (widget.reward.type == RewardType.gold) return 'Kasana eklendi!';
    if (widget.reward.type == RewardType.pearls) return 'Sandık açmak için harika!';
    if (widget.reward.isDuplicateRod) {
      return 'Zaten sende vardı → +${widget.reward.amount} Altın eklendi!';
    }
    final r = widget.reward.rod!;
    return '⚡ +${r.powerBonus}% Güç • 🍀 +${r.luckBonus}% Şans';
  }

  @override
  Widget build(BuildContext context) {
    final rColor = _rewardColor();

    return Material(
      color: Colors.transparent,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // 1. Bulanık & Kararan Arka Plan
          Positioned.fill(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
              child: Container(
                color: const Color(0xCC050814),
              ),
            ),
          ),

          // 2. Açık Sandıktan Yukarı Yükselen Parlak Işık Huzmesi
          Positioned(
            bottom: 205,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 320),
              opacity: _isOpen ? 1.0 : 0.0,
              child: AnimatedScale(
                duration: const Duration(milliseconds: 380),
                curve: Curves.easeOutBack,
                alignment: Alignment.bottomCenter,
                scale: _isOpen ? 1.0 : 0.1,
                child: ClipPath(
                  clipper: _LightBeamClipper(),
                  child: Container(
                    width: 260,
                    height: 380,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.white.withValues(alpha: 0.92),
                          rColor.withValues(alpha: 0.65),
                          rColor.withValues(alpha: 0.15),
                          Colors.transparent,
                        ],
                        stops: const [0.0, 0.35, 0.75, 1.0],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

                 // 3. Sandıktan Yükselen Kutusuz Ödül (Brawl Stars Tarzı)
          AnimatedPositioned(
            duration: const Duration(milliseconds: 520),
            curve: Curves.easeOutBack,
            top: _isOpen ? 120 : 300,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 300),
              opacity: _isOpen ? 1.0 : 0.0,
              child: AnimatedScale(
                duration: const Duration(milliseconds: 520),
                curve: Curves.easeOutBack,
                scale: _isOpen ? 1.0 : 0.25,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _rewardBadge(),
                      style: TextStyle(
                        color: rColor,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.5,
                        shadows: const [
                          Shadow(color: Colors.black87, blurRadius: 8),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      width: 145,
                      height: 135,
                      child: Center(
                        child: widget.reward.type == RewardType.rod &&
                                widget.reward.rod != null
                            ? SvgPicture.asset(
                                widget.reward.rod!.imagePath,
                                height: 125,
                              )
                            : SvgPicture.string(
                                widget.reward.type == RewardType.gold
                                    ? _goldCoinSvg
                                    : _pearlGemSvg,
                                height: 130,
                              ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    // Kalın konturlu dev oyun yazısı
                    Stack(
                      children: [
                        Text(
                          _rewardTitle(),
                          style: TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.w900,
                            foreground: Paint()
                              ..style = PaintingStyle.stroke
                              ..strokeWidth = 6
                              ..color = const Color(0xFF1E1B4B),
                          ),
                        ),
                        Text(
                          _rewardTitle(),
                          style: const TextStyle(
                            fontSize: 34,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            shadows: [
                              Shadow(
                                color: Color(0xFF1E1B4B),
                                offset: Offset(0, 4),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _rewardSubtitle(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFFEF3C7),
                        shadows: [
                          Shadow(color: Colors.black87, blurRadius: 8),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // 4. Kapağı Açılan Sandık (Hiç kaybolmaz, altta açık kalır!)
          AnimatedPositioned(
            duration: const Duration(milliseconds: 450),
            curve: Curves.easeOutBack,
            bottom: _isOpen ? 125 : 265,
            child: AnimatedBuilder(
              animation: Listenable.merge([_enterCtrl, _shakeCtrl]),
              builder: (context, child) {
                final enterT = Curves.easeOutBack.transform(_enterCtrl.value);
                final shakeT = _shakeCtrl.value;
                final angle = shakeT > 0 && !_isOpen
                    ? sin(shakeT * pi * 10) * 0.16 * (0.4 + shakeT)
                    : 0.0;
                final scale = _isOpen
                    ? 0.92
                    : (0.3 + 0.7 * enterT) * (1.0 + shakeT * 0.16);

                return Transform.rotate(
                  angle: angle,
                  child: Transform.scale(
                    scale: scale,
                    child: child,
                  ),
                );
              },
              child: AnimatedChest(
                type: widget.chestType,
                isOpen: _isOpen,
                size: 185,
              ),
            ),
          ),

          // 5. HARİKA! 3D Butonu
          Positioned(
            bottom: 42,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 280),
              opacity: _showButton ? 1.0 : 0.0,
              child: IgnorePointer(
                ignoring: !_showButton,
                child: GameButton(
                  borderColor: const Color(0xFF15803D),
                  borderRadius: 16,
                  depth: 5,
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 12),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF4ADE80), Color(0xFF16A34A)],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Text(
                      'HARİKA!',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // 6. Açılış Beyaz Işık Flaşı
          IgnorePointer(
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 350),
              opacity: _showFlash ? 0.8 : 0.0,
              child: Container(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
class _LightBeamClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    return Path()
      ..moveTo(size.width * 0.30, size.height)
      ..lineTo(size.width * 0.70, size.height)
      ..lineTo(size.width, 0)
      ..lineTo(0, 0)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
const String _goldCoinSvg = '''
<svg viewBox="0 0 120 110" xmlns="http://www.w3.org/2000/svg">
  <defs>
    <linearGradient id="cg1" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0%" stop-color="#fef08a"/><stop offset="50%" stop-color="#f59e0b"/><stop offset="100%" stop-color="#b45309"/>
    </linearGradient>
  </defs>
  <circle cx="34" cy="64" r="24" fill="#d97706" stroke="#78350f" stroke-width="3"/>
  <circle cx="34" cy="61" r="18" fill="#fbbf24"/>
  <circle cx="88" cy="66" r="22" fill="#d97706" stroke="#78350f" stroke-width="3"/>
  <circle cx="88" cy="63" r="16" fill="#fbbf24"/>
  <circle cx="60" cy="54" r="36" fill="url(#cg1)" stroke="#78350f" stroke-width="3.5"/>
  <circle cx="60" cy="54" r="27" fill="#fbbf24" stroke="#d97706" stroke-width="2.5"/>
  <path d="M60 34 L65.5 46 L78 47.5 L68.5 56 L71 69 L60 62.5 L49 69 L51.5 56 L42 47.5 L54.5 46 Z" fill="#fef08a" stroke="#b45309" stroke-width="2" stroke-linejoin="round"/>
  <path d="M96 20 L98 25 L103 27 L98 29 L96 34 L94 29 L89 27 L94 25 Z" fill="#fef08a"/>
  <path d="M20 26 L21.5 30 L25.5 31.5 L21.5 33 L20 37 L18.5 33 L14.5 31.5 L18.5 30 Z" fill="#ffffff"/>
</svg>
''';

const String _pearlGemSvg = '''
<svg viewBox="0 0 120 110" xmlns="http://www.w3.org/2000/svg">
  <defs>
    <linearGradient id="dg1" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0%" stop-color="#e0f2fe"/><stop offset="45%" stop-color="#38bdf8"/><stop offset="100%" stop-color="#0369a1"/>
    </linearGradient>
  </defs>
  <polygon points="60,16 96,46 60,96 24,46" fill="url(#dg1)" stroke="#0c4a6e" stroke-width="3.5" stroke-linejoin="round"/>
  <polygon points="60,16 78,46 60,54 42,46" fill="#e0f2fe" opacity="0.85"/>
  <polygon points="42,46 60,54 60,96 24,46" fill="#0284c7" opacity="0.45"/>
  <line x1="24" y1="46" x2="96" y2="46" stroke="#bae6fd" stroke-width="2"/>
  <path d="M92 18 L94 23 L99 25 L94 27 L92 32 L90 27 L85 25 L90 23 Z" fill="#e0f2fe"/>
</svg>
''';