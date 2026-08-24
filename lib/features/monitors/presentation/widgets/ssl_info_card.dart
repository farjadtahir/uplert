import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/uplert_tokens.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/ssl_info.dart';

class SslInfoCard extends StatelessWidget {
  const SslInfoCard({required this.sslInfo, super.key});

  final SslInfo sslInfo;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.tokens;
    final theme = Theme.of(context);
    final days = sslInfo.daysRemaining ?? 0;
    final color = days <= 14
        ? tokens.statusDown
        : days <= 30
            ? tokens.statusDegraded
            : tokens.statusUp;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(tokens.space3),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(tokens.radiusMd),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.45),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.lock_outline, size: 18, color: color),
              SizedBox(width: tokens.space2),
              Text(
                l10n.sslCertificate,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: tokens.space2),
          if (sslInfo.issuer != null)
            Text(
              l10n.sslIssuer(sslInfo.issuer!),
              style: theme.textTheme.bodySmall,
            ),
          if (sslInfo.validTo != null)
            Text(
              l10n.sslExpires(
                DateFormat.yMMMd().format(sslInfo.validTo!.toLocal()),
              ),
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
          SizedBox(height: tokens.space1),
          Text(
            l10n.sslDaysRemaining(days),
            style: theme.textTheme.labelLarge?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
