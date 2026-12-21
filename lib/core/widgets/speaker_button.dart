import 'package:material_ui/material_ui.dart';

import '../strings/app_strings.dart';

/// Tombol speaker untuk membacakan instruksi. Pemanggil yang menentukan
/// suaranya, karena `core/` tidak boleh meng-import `features/`.
class SpeakerButton extends StatelessWidget {
  const SpeakerButton({super.key, required this.onPressed, this.label = AppStrings.listen});

  final VoidCallback onPressed;
  final String label;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      iconSize: 32,
      constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
      tooltip: label,
      icon: const Icon(Icons.volume_up_rounded),
      onPressed: onPressed,
    );
  }
}
