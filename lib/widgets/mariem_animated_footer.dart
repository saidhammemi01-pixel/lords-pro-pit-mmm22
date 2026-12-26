import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../core/app_theme.dart';

/// Animated glowing gradient banner featuring the account name "Mariem22".
class MariemAnimatedFooter extends StatefulWidget {
  const MariemAnimatedFooter({
    super.key,
    required this.isArabic,
  });

  final bool isArabic;

  @override
  State<MariemAnimatedFooter> createState() => _MariemAnimatedFooterState();
}

class _MariemAnimatedFooterState extends State<MariemAnimatedFooter>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 4200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      clipBehavior: Clip.hardEdge,
      padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.background.withValues(alpha: 0.96),
        border: const Border(
          top: BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final t = _controller.value;
          final angle = t * 2 * math.pi;
          // Smooth gentle sway and subtle scale pulse
          final offsetX = math.sin(angle) * 14.0;
          final scale = 1.0 + math.sin(angle * 2) * 0.035;
          final glowAlpha = 0.22 + (math.sin(angle * 2) + 1) * 0.14;

          return Center(
            child: Transform.translate(
              offset: Offset(offsetX, 0),
              child: Transform.scale(
                scale: scale,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFFFF6EA8).withValues(alpha: 0.12),
                        const Color(0xFFA78BFA).withValues(alpha: 0.12),
                        AppColors.gold.withValues(alpha: 0.12),
                      ],
                    ),
                    border: Border.all(
                      color: const Color(0xFFFF7EB6).withValues(alpha: 0.35),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFF6EA8).withValues(alpha: glowAlpha),
                        blurRadius: 12,
                        spreadRadius: 0.5,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.auto_awesome_rounded,
                        size: 13,
                        color: Color(0xFFFF8EC7),
                      ),
                      const SizedBox(width: 6),
                      ShaderMask(
                        blendMode: BlendMode.srcIn,
                        shaderCallback: (bounds) {
                          final shift = -1.0 + t * 2.0;
                          return LinearGradient(
                            begin: Alignment(shift - 0.6, 0),
                            end: Alignment(shift + 0.6, 0),
                            colors: const [
                              Color(0xFFFF75B5), // Rose pink
                              Color(0xFFF7C948), // Royal gold
                              Color(0xFFC084FC), // Soft amethyst
                              Color(0xFFFF75B5), // Seamless loop
                            ],
                          ).createShader(bounds);
                        },
                        child: Text(
                          widget.isArabic ? 'Mariem22' : 'Mariem22',
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.1,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Icon(
                        Icons.favorite_rounded,
                        size: 12,
                        color: Color(0xFFF7C948),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
