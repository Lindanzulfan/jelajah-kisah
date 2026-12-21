import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../app/theme/app_theme.dart';
import '../../../core/strings/app_strings.dart';
import '../../../core/widgets/speaker_button.dart';
import '../../reader/data/narration/narration_providers.dart';
import '../data/active_profile_provider.dart';
import '../data/drift_profile_repository.dart';
import '../domain/profile.dart';
import '../domain/reading_level.dart';
import 'avatar_view.dart';

/// Layar buat profil di `/profile/new`: nama panggilan, avatar, kelas
/// (PRO-01). Jenjang awal dihitung dari kelas (PRO-02).
class NewProfileScreen extends ConsumerStatefulWidget {
  const NewProfileScreen({super.key});

  @override
  ConsumerState<NewProfileScreen> createState() => _NewProfileScreenState();
}

class _NewProfileScreenState extends ConsumerState<NewProfileScreen> {
  final _nickname = TextEditingController();
  String _avatarId = avatarIds.first;
  int? _grade;
  bool _saving = false;
  bool _full = false;

  bool get _valid => normalizeNickname(_nickname.text) != null && _grade != null;

  @override
  void initState() {
    super.initState();
    _nickname.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _nickname.dispose();
    super.dispose();
  }

  void _speak(String text) => ref.read(speechProvider).speak(text);

  Future<void> _save() async {
    if (!_valid || _saving) return;
    setState(() => _saving = true);
    try {
      final profile = await ref.read(profileRepositoryProvider).create(
          nickname: _nickname.text, avatarId: _avatarId, grade: _grade!);
      ref.read(activeProfileIdProvider.notifier).select(profile.id);
      if (mounted) context.go('/map');
    } on ProfileLimitException {
      if (mounted) setState(() => _full = true);
    } catch (e, st) {
      debugPrint('Profil gagal dibuat: $e\n$st');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasProfiles = ref.watch(profilesProvider).value?.isNotEmpty ?? false;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(AppStrings.profileNewTitle),
        actions: [
          if (hasProfiles)
            TextButton(
              key: const ValueKey('profile-cancel'),
              onPressed: () => context.go('/'),
              child: const Text(AppStrings.profileCancel),
            ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(padding: const EdgeInsets.all(24), children: [
              _heading(AppStrings.profileNickname, text),
              TextField(
                key: const ValueKey('profile-nickname'),
                controller: _nickname,
                maxLength: kMaxNicknameLength,
                textCapitalization: TextCapitalization.words,
                style: text.headlineSmall,
                decoration: const InputDecoration(
                  hintText: AppStrings.profileNicknameHint,
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              _heading(AppStrings.profileAvatar, text),
              Wrap(spacing: 12, runSpacing: 12, children: [
                for (final (i, id) in avatarIds.indexed)
                  _choice(
                    key: 'avatar-$id',
                    label: AppStrings.profileAvatarLabel(i + 1),
                    selected: id == _avatarId,
                    onTap: () => setState(() => _avatarId = id),
                    child: AvatarView(avatarId: id, size: 64),
                  ),
              ]),
              const SizedBox(height: 24),
              _heading(AppStrings.profileGrade, text),
              Wrap(spacing: 12, runSpacing: 12, children: [
                for (var g = kMinGrade; g <= kMaxGrade; g++)
                  ChoiceChip(
                    key: ValueKey('grade-$g'),
                    label: Text(AppStrings.gradeLabel(g), style: text.titleLarge),
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    selected: _grade == g,
                    onSelected: (_) => setState(() => _grade = g),
                  ),
              ]),
              if (_full) ...[
                const SizedBox(height: 16),
                Text(AppStrings.profileFull,
                    key: const ValueKey('profile-full'), style: text.titleMedium),
              ],
              const SizedBox(height: 32),
              FilledButton.icon(
                key: const ValueKey('profile-save'),
                style: FilledButton.styleFrom(
                    minimumSize: const Size.fromHeight(kPrimaryButtonMinHeight)),
                onPressed: _valid && !_saving && !_full ? _save : null,
                icon: const Icon(Icons.check_rounded, size: 32),
                label: const Text(AppStrings.profileSave),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  Widget _heading(String label, TextTheme text) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(children: [
          Expanded(child: Text(label, style: text.titleLarge)),
          SpeakerButton(onPressed: () => _speak(label)),
        ]),
      );

  Widget _choice({
    required String key,
    required String label,
    required bool selected,
    required VoidCallback onTap,
    required Widget child,
  }) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      key: ValueKey(key),
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              width: 4,
              color: selected ? scheme.primary : Colors.transparent,
            ),
          ),
          child: Stack(alignment: Alignment.bottomRight, children: [
            child,
            // Tanda centang supaya pilihan tidak hanya ditandai warna.
            if (selected)
              Icon(Icons.check_circle_rounded, size: 24, color: scheme.primary),
          ]),
        ),
      ),
    );
  }
}
