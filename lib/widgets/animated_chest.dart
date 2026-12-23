import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:oceafin/models/chest_reward.dart';

class AnimatedChest extends StatelessWidget {
  final ChestType type;
  final bool isOpen;
  final double size;

  const AnimatedChest({
    super.key,
    required this.type,
    required this.isOpen,
    this.size = 185,
  });

  Map<String, dynamic> _palette() {
    switch (type) {
      case ChestType.daily:
        return {'body': '#8b5a2b', 'lid': '#c08457', 'band': '#10b981', 'stroke': '#3b2314', 'gem': '#fde047', 'crown': false};
      case ChestType.wooden:
        return {'body': '#8b5a2b', 'lid': '#c08457', 'band': '#d97706', 'stroke': '#3b2314', 'gem': '#fef08a', 'crown': false};
      case ChestType.silver:
        return {'body': '#1d4ed8', 'lid': '#3b82f6', 'band': '#e2e8f0', 'stroke': '#1e293b', 'gem': '#38bdf8', 'crown': false};
      case ChestType.legendary:
        return {'body': '#6b21a8', 'lid': '#9333ea', 'band': '#fbbf24', 'stroke': '#3b0764', 'gem': '#ef4444', 'crown': true};
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = _palette();

    final backAndBaseSvg = '''
      <svg viewBox="0 0 110 100" xmlns="http://www.w3.org/2000/svg">
        <ellipse cx="55" cy="90" rx="40" ry="7" fill="#000000" opacity="0.35"/>
        <rect x="16" y="42" width="78" height="16" rx="4" fill="#1e1b4b"/>
        ${isOpen ? '<ellipse cx="55" cy="48" rx="34" ry="12" fill="#fef08a"/>' : ''}
        <rect x="15" y="48" width="80" height="40" rx="9" fill="${p['body']}" stroke="${p['stroke']}" stroke-width="3"/>
        <rect x="24" y="48" width="11" height="40" fill="${p['band']}" stroke="${p['stroke']}" stroke-width="2.2"/>
        <rect x="75" y="48" width="11" height="40" fill="${p['band']}" stroke="${p['stroke']}" stroke-width="2.2"/>
        <path d="M44 45 L66 45 L66 61 C66 67, 55 71, 55 71 C55 71, 44 67, 44 61 Z" fill="${p['band']}" stroke="${p['stroke']}" stroke-width="2.4" stroke-linejoin="round"/>
        <polygon points="55,50 60,57 55,64 50,57" fill="${p['gem']}" stroke="${p['stroke']}" stroke-width="1.5"/>
      </svg>
    ''';

    final lidSvg = '''
      <svg viewBox="0 0 110 100" xmlns="http://www.w3.org/2000/svg">
        ${p['crown'] ? '<path d="M40 22 L43 10 L50 17 L55 8 L60 17 L67 10 L70 22 Z" fill="${p['band']}" stroke="${p['stroke']}" stroke-width="2.3" stroke-linejoin="round"/>' : ''}
        <path d="M13 48 C13 24, 26 18, 55 18 C84 18, 97 24, 97 48 Z" fill="${p['lid']}" stroke="${p['stroke']}" stroke-width="3" stroke-linejoin="round"/>
        <path d="M25 27 C40 22, 70 22, 85 27" stroke="#ffffff" stroke-width="3" stroke-linecap="round" opacity="0.45" fill="none"/>
        <rect x="24" y="20" width="11" height="28" fill="${p['band']}" stroke="${p['stroke']}" stroke-width="2.2"/>
        <rect x="75" y="20" width="11" height="28" fill="${p['band']}" stroke="${p['stroke']}" stroke-width="2.2"/>
        <rect x="11" y="42" width="88" height="9" rx="3" fill="${p['band']}" stroke="${p['stroke']}" stroke-width="2.4"/>
      </svg>
    ''';

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Sabit alt gövde + açılınca parlayan iç ışık
          Positioned.fill(child: SvgPicture.string(backAndBaseSvg)),
          // Menteşeli kapak (açılınca geriye doğru -42° döner!)
          Positioned.fill(
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: isOpen ? 1.0 : 0.0),
              duration: const Duration(milliseconds: 380),
              curve: Curves.easeOutBack,
              builder: (context, t, child) {
                return Transform(
                  alignment: const Alignment(-0.65, -0.05),
                  transform: Matrix4.identity()
                    ..translate(0.0, -12.0 * t)
                    ..rotateZ(-0.72 * t),
                  child: child,
                );
              },
              child: SvgPicture.string(lidSvg),
            ),
          ),
        ],
      ),
    );
  }
}