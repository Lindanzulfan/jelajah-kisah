import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_theme.dart';
import '../../story/domain/story.dart';

/// Pilihan cabang: 2–3 kartu besar yang menggantikan tombol Lanjut (BCA-05).
/// Pembacaan pilihan oleh narasi ditambah di M3.
class ChoicePanel extends StatelessWidget {
  const ChoicePanel({super.key, required this.choice, required this.onChoose});

  final Choice choice;
  final ValueChanged<int> onChoose;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(choice.prompt,
            style: theme.textTheme.titleLarge, textAlign: TextAlign.center),
        const SizedBox(height: 12),
        for (var i = 0; i < choice.options.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Semantics(
              button: true,
              label: choice.options[i].label,
              excludeSemantics: true,
              child: FilledButton.tonal(
                key: ValueKey('choice-$i'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(kPrimaryButtonMinHeight),
                ),
                onPressed: () => onChoose(i),
                child: Text(choice.options[i].label,
                    textAlign: TextAlign.center),
              ),
            ),
          ),
      ],
    );
  }
}
