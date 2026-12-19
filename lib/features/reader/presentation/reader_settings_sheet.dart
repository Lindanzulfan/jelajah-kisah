import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/strings/app_strings.dart';
import '../domain/reader_settings.dart';
import 'reader_settings_controller.dart';

/// Lembar pengaturan baca: mode (BCA-02), ukuran huruf dan kecepatan
/// narasi (BCA-07).
class ReaderSettingsSheet extends ConsumerWidget {
  const ReaderSettingsSheet({super.key});

  static Future<void> show(BuildContext context) => showModalBottomSheet<void>(
        context: context,
        showDragHandle: true,
        isScrollControlled: true,
        builder: (_) => const ReaderSettingsSheet(),
      );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(readerSettingsProvider);
    final controller = ref.read(readerSettingsProvider.notifier);
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            _Section<ReadingMode>(
              title: AppStrings.settingsMode,
              selected: settings.mode,
              onSelected: controller.setMode,
              options: const {
                ReadingMode.readAloud: (Icons.record_voice_over_rounded, AppStrings.modeReadAloud),
                ReadingMode.selfRead: (Icons.menu_book_rounded, AppStrings.modeSelfRead),
              },
            ),
            _Section<FontScaleLevel>(
              title: AppStrings.settingsFontSize,
              selected: settings.fontScale,
              onSelected: controller.setFontScale,
              options: const {
                FontScaleLevel.normal: (Icons.text_fields_rounded, AppStrings.fontNormal),
                FontScaleLevel.large: (Icons.text_fields_rounded, AppStrings.fontLarge),
                FontScaleLevel.larger: (Icons.text_fields_rounded, AppStrings.fontLarger),
              },
            ),
            _Section<NarrationSpeed>(
              title: AppStrings.settingsSpeed,
              selected: settings.speed,
              onSelected: controller.setSpeed,
              options: const {
                NarrationSpeed.slow: (Icons.slow_motion_video_rounded, AppStrings.speedSlow),
                NarrationSpeed.normal: (Icons.play_arrow_rounded, AppStrings.speedNormal),
                NarrationSpeed.fast: (Icons.fast_forward_rounded, AppStrings.speedFast),
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _Section<T extends Enum> extends StatelessWidget {
  const _Section({
    required this.title,
    required this.selected,
    required this.onSelected,
    required this.options,
  });

  final String title;
  final T selected;
  final ValueChanged<T> onSelected;
  final Map<T, (IconData, String)> options;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 8),
          SegmentedButton<T>(
            showSelectedIcon: false,
            style: SegmentedButton.styleFrom(minimumSize: const Size(0, 64)),
            segments: [
              for (final entry in options.entries)
                ButtonSegment<T>(
                  value: entry.key,
                  icon: Icon(entry.value.$1),
                  label: Text(entry.value.$2,
                      key: ValueKey('setting-${entry.key.name}')),
                ),
            ],
            selected: {selected},
            onSelectionChanged: (values) => onSelected(values.single),
          ),
        ],
      ),
    );
  }
}
