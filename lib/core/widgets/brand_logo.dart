import 'package:flutter/material.dart';

import '../theme/uplert_tokens.dart';

/// Uplert brand mark for splash, settings, and empty states.
class BrandLogo extends StatelessWidget {
  const BrandLogo({
    this.size = 96,
    this.variant = BrandLogoVariant.light,
    super.key,
  });

  final double size;
  final BrandLogoVariant variant;

  @override
  Widget build(BuildContext context) {
    final asset = switch (variant) {
      BrandLogoVariant.light => 'assets/branding/logo_mark_light.png',
      BrandLogoVariant.color => 'assets/branding/logo_mark.png',
    };

    return Semantics(
      label: 'Uplert',
      image: true,
      child: Image.asset(
        asset,
        width: size,
        height: size,
        fit: BoxFit.contain,
        errorBuilder: (_, _, _) => Icon(
          Icons.monitor_heart_outlined,
          size: size * 0.75,
          color: variant == BrandLogoVariant.light
              ? Colors.white
              : Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}

enum BrandLogoVariant { light, color }

/// Brand background used on splash and native shells.
const Color kUplertBrandGreen = Color(0xFF0D4A3F);

/// Branded header row with logo + title.
class BrandHeader extends StatelessWidget {
  const BrandHeader({
    required this.title,
    this.subtitle,
    this.logoSize = 40,
    this.light = false,
    super.key,
  });

  final String title;
  final String? subtitle;
  final double logoSize;
  final bool light;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final titleColor = light ? Colors.white : theme.colorScheme.onSurface;
    final subtitleColor = light
        ? Colors.white.withValues(alpha: 0.88)
        : theme.colorScheme.onSurfaceVariant;

    return Row(
      children: [
        BrandLogo(
          size: logoSize,
          variant: light ? BrandLogoVariant.light : BrandLogoVariant.color,
        ),
        SizedBox(width: tokens.space3),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: titleColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (subtitle != null) ...[
                SizedBox(height: tokens.space1),
                Text(
                  subtitle!,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: subtitleColor,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
