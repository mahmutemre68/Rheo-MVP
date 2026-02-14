import 'package:flutter/material.dart';
import 'dart:ui';

/// Premium color palette for Rheo – Su Samuru (Otter) Mascot Theme 🦦
class RheoColors {
  // Primary brand colors (mascot teal/mint/aqua palette)
  static const Color primary = Color(0xFF4ECDC4);       // Teal
  static const Color secondary = Color(0xFF45B7AA);     // Emerald Teal
  static const Color accent = Color(0xFFA8E6CF);        // Mint Green
  
  // Background gradient colors (deep ocean)
  static const Color bgTop = Color(0xFF0A1628);         // Deep Navy
  static const Color bgBottom = Color(0xFF132238);      // Dark Blue

  // Surface colors (ocean depths)
  static const Color surface = Color(0xFF0F2035);
  static const Color surfaceLight = Color(0xFF1A3045);
  static const Color card = Color(0xFF162A3E);
  
  // Glass effect colors
  static const Color glassLight = Color(0x14FFFFFF);    // 8% white
  static const Color glassBorder = Color(0x1AFFFFFF);   // 10% white
  static const Color glassTeal = Color(0x184ECDC4);     // 9% teal tint
  
  // Rank colors
  static const Color bronze = Color(0xFFCD7F32);
  static const Color silver = Color(0xFFC0C0C0);
  static const Color gold = Color(0xFFFFD700);
  static const Color platinum = Color(0xFFE5E4E2);
  static const Color diamond = Color(0xFFB9F2FF);
  
  // Status colors
  static const Color success = Color(0xFF2ECC71);
  static const Color error = Color(0xFFE74C3C);
  static const Color warning = Color(0xFFF39C12);
  
  // Text colors
  static const Color textPrimary = Colors.white;
  static const Color textSecondary = Color(0xFFB0BEC5);
  static const Color textMuted = Color(0xFF78909C);

  // Mascot glow colors
  static const Color mascotGlow = Color(0xFF4ECDC4);
  static const Color mascotAura = Color(0x304ECDC4);
}

/// Premium gradient backgrounds
class RheoGradients {
  static const LinearGradient background = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [RheoColors.bgTop, RheoColors.bgBottom],
  );

  // Premium teal gradient with multi-stop
  static const LinearGradient backgroundPremium = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF0A1628),
      Color(0xFF0E1D30),
      Color(0xFF132238),
    ],
    stops: [0.0, 0.5, 1.0],
  );
  
  static const LinearGradient primaryButton = LinearGradient(
    colors: [Color(0xFF4ECDC4), Color(0xFF45B7AA)],
  );

  static const LinearGradient mintButton = LinearGradient(
    colors: [Color(0xFFA8E6CF), Color(0xFF88D8A8)],
  );
  
  static const LinearGradient accentButton = LinearGradient(
    colors: [Color(0xFF56E4C4), Color(0xFF36D4B4)],
  );

  // Mascot themed shimmer gradient
  static const LinearGradient mascotShimmer = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF4ECDC4),
      Color(0xFFA8E6CF),
      Color(0xFF4ECDC4),
    ],
  );
  
  static LinearGradient cardGlow(Color color) => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      color.withAlpha(30),
      color.withAlpha(10),
    ],
  );

  // Teal aura glow gradient (radial)
  static RadialGradient mascotAura(Color color) => RadialGradient(
    colors: [
      color.withAlpha(40),
      color.withAlpha(15),
      Colors.transparent,
    ],
    stops: const [0.0, 0.5, 1.0],
  );
}

/// Glass morphism card widget with premium teal tint
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final BorderRadius? borderRadius;
  final Color? borderColor;
  final double blur;
  final bool tealTint;

  const GlassCard({
    super.key,
    required this.child,
    this.padding,
    this.borderRadius,
    this.borderColor,
    this.blur = 10,
    this.tealTint = false,
  });

  @override
  Widget build(BuildContext context) {
    final radius = borderRadius ?? BorderRadius.circular(16);
    
    return ClipRRect(
      borderRadius: radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          padding: padding ?? const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: tealTint ? RheoColors.glassTeal : RheoColors.glassLight,
            borderRadius: radius,
            border: Border.all(
              color: borderColor ?? RheoColors.glassBorder,
              width: 1,
            ),
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Gradient background widget
class GradientBackground extends StatelessWidget {
  final Widget child;

  const GradientBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: RheoGradients.background,
      ),
      child: child,
    );
  }
}

/// Animated gradient button
class GradientButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final Gradient gradient;
  final IconData? icon;

  const GradientButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.gradient = RheoGradients.primaryButton,
    this.icon,
  });

  @override
  State<GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<GradientButton> 
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 100),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _controller.forward(),
      onTapUp: (_) {
        _controller.reverse();
        widget.onPressed();
      },
      onTapCancel: () => _controller.reverse(),
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: child,
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
          decoration: BoxDecoration(
            gradient: widget.gradient,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: RheoColors.primary.withAlpha(80),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.icon != null) ...[
                Icon(widget.icon, color: Colors.black, size: 20),
                const SizedBox(width: 8),
              ],
              Text(
                widget.label,
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Shimmer loading placeholder
class ShimmerLoading extends StatelessWidget {
  final double width;
  final double height;
  final BorderRadius? borderRadius;

  const ShimmerLoading({
    super.key,
    this.width = double.infinity,
    this.height = 20,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: RheoColors.surfaceLight,
        borderRadius: borderRadius ?? BorderRadius.circular(8),
      ),
    );
  }
}
