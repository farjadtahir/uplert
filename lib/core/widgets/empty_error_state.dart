import 'package:flutter/material.dart';

import '../theme/uplert_tokens.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({
    required this.title,
    required this.body,
    this.actionLabel,
    this.onAction,
    this.icon = Icons.inbox_outlined,
    super.key,
  });

  final String title;
  final String body;
  final String? actionLabel;
  final VoidCallback? onAction;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: EdgeInsets.all(tokens.space5),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: theme.colorScheme.outline),
            SizedBox(height: tokens.space4),
            Text(title, style: theme.textTheme.titleLarge, textAlign: TextAlign.center),
            SizedBox(height: tokens.space2),
            Text(
              body,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (actionLabel != null && onAction != null) ...[
              SizedBox(height: tokens.space5),
              FilledButton(onPressed: onAction, child: Text(actionLabel!)),
            ],
          ],
        ),
      ),
    );
  }
}

class ErrorState extends StatelessWidget {
  const ErrorState({
    required this.title,
    required this.body,
    required this.onRetry,
    required this.retryLabel,
    super.key,
  });

  final String title;
  final String body;
  final VoidCallback onRetry;
  final String retryLabel;

  @override
  Widget build(BuildContext context) {
    return EmptyState(
      title: title,
      body: body,
      actionLabel: retryLabel,
      onAction: onRetry,
      icon: Icons.error_outline,
    );
  }
}
