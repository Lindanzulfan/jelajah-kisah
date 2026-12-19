import 'package:material_ui/material_ui.dart';

/// Pesan error yang menenangkan untuk anak, tanpa detail teknis.
/// Detail teknis dicatat pemanggil dengan debugPrint.
class ErrorView extends StatelessWidget {
  const ErrorView({
    super.key,
    required this.message,
    required this.actionLabel,
    required this.onAction,
  });

  final String message;
  final String actionLabel;
  final VoidCallback onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.auto_stories_rounded,
                size: 96, color: theme.colorScheme.primary),
            const SizedBox(height: 16),
            Text(message,
                style: theme.textTheme.titleLarge, textAlign: TextAlign.center),
            const SizedBox(height: 24),
            FilledButton(onPressed: onAction, child: Text(actionLabel)),
          ],
        ),
      ),
    );
  }
}
