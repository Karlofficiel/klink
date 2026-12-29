import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

class KarlinkBackground extends StatelessWidget {
  const KarlinkBackground({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final bool dark = Theme.of(context).brightness == Brightness.dark;
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        Image.asset(
          'assets/images/karlink_background_official.jpeg',
          fit: BoxFit.cover,
          alignment: Alignment.topCenter,
        ),
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 1.5, sigmaY: 1.5),
          child: ColoredBox(
            color: dark
                ? const Color(0xFF07101F).withOpacity(0.84)
                : Colors.white.withOpacity(0.30),
          ),
        ),
        child,
      ],
    );
  }
}

/// Horizontal logo for the main application pages.
class KarlinkLogo extends StatelessWidget {
  const KarlinkLogo({super.key, this.compact = false});
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final bool dark = Theme.of(context).brightness == Brightness.dark;
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        _OfficialLogoImage(size: compact ? 58 : 76),
        const SizedBox(width: 10),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              'Karlink',
              style: TextStyle(
                color: dark ? Colors.white : KColors.navy,
                fontSize: compact ? 28 : 38,
                fontWeight: FontWeight.w800,
                height: 1,
                letterSpacing: -1.2,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              'D r i v e   T o g e t h e r',
              style: TextStyle(
                color: dark ? Colors.white70 : const Color(0xFF66708E),
                fontSize: compact ? 8 : 10,
                letterSpacing: 1.1,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// Vertical logo for Welcome/Login/Signup to reproduce the V3 mockups:
/// icon first, then "Karlink", then "Drive Together".
class KarlinkAuthLogo extends StatelessWidget {
  const KarlinkAuthLogo({super.key, this.compact = false});
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final bool dark = Theme.of(context).brightness == Brightness.dark;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        _OfficialLogoImage(size: compact ? 92 : 118),
        SizedBox(height: compact ? 7 : 9),
        Text(
          'Karlink',
          style: TextStyle(
            color: dark ? Colors.white : KColors.navy,
            fontSize: compact ? 38 : 48,
            fontWeight: FontWeight.w800,
            height: 0.95,
            letterSpacing: -2,
          ),
        ),
        SizedBox(height: compact ? 7 : 9),
        Text(
          'D r i v e   T o g e t h e r',
          style: TextStyle(
            color: dark ? Colors.white70 : const Color(0xFF66708E),
            fontSize: compact ? 9 : 11,
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }
}

class _OfficialLogoImage extends StatelessWidget {
  const _OfficialLogoImage({required this.size});
  final double size;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(size * .22),
      child: Image.asset(
        'assets/images/karlink_logo_official.jpeg',
        width: size,
        height: size,
        fit: BoxFit.cover,
      ),
    );
  }
}

class GradientButton extends StatelessWidget {
  const GradientButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
  });
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: onPressed == null ? 0.55 : 1,
      child: Container(
        height: 58,
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: KColors.gradient,
          borderRadius: BorderRadius.circular(999),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: KColors.purple.withOpacity(.16),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(999),
            onTap: onPressed,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                if (icon != null) ...<Widget>[
                  Icon(icon, color: Colors.white),
                  const SizedBox(width: 8),
                ],
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class GradientIconButton extends StatelessWidget {
  const GradientIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.tooltip,
    this.size = 52,
  });
  final IconData icon;
  final VoidCallback onPressed;
  final String? tooltip;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip ?? '',
      child: Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          gradient: KColors.gradient,
          shape: BoxShape.circle,
        ),
        child: IconButton(
          onPressed: onPressed,
          icon: Icon(icon, color: Colors.white),
        ),
      ),
    );
  }
}

class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
  });
  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Theme.of(context).dividerColor),
      ),
      child: child,
    );
  }
}
