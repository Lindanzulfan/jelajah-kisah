import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/strings/app_strings.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/speaker_button.dart';
import '../../reader/data/narration/narration_providers.dart';
import '../data/active_profile_provider.dart';
import '../domain/profile.dart';
import 'avatar_view.dart';

/// Layar pilih profil di rute `/` (PRO-01). Jika belum ada profil, langsung
/// ke `/profile/new`.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  void _select(BuildContext context, WidgetRef ref, Profile profile) {
    ref.read(activeProfileIdProvider.notifier).select(profile.id);
    context.go('/map');
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profiles = ref.watch(profilesProvider);
    return Scaffold(
      body: SafeArea(
        child: switch (profiles) {
          AsyncData(:final value) when value.isEmpty => () {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                // Hanya jika layar ini masih tampil, supaya navigasi lain
                // yang terjadi lebih dulu tidak tertimpa.
                if (!context.mounted) return;
                final router = GoRouter.of(context);
                if (router.state.matchedLocation == '/') {
                  router.go('/profile/new');
                }
              });
              return const SizedBox.shrink();
            }(),
          AsyncData(:final value) => _list(context, ref, value),
          AsyncError(:final error, :final stackTrace) => () {
              debugPrint('Profil gagal dimuat: $error\n$stackTrace');
              return ErrorView(
                message: AppStrings.errorGeneric,
                actionLabel: AppStrings.retry,
                onAction: () => ref.invalidate(profilesProvider),
              );
            }(),
          _ => const Center(child: CircularProgressIndicator()),
        },
      ),
    );
  }

  Widget _list(BuildContext context, WidgetRef ref, List<Profile> profiles) {
    final canAdd = profiles.length < kMaxProfiles;
    final text = Theme.of(context).textTheme;
    return CustomScrollView(slivers: [
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
        sliver: SliverToBoxAdapter(
          child: Row(children: [
            Expanded(
              child: Text(AppStrings.profileTitle,
                  style: text.headlineMedium, textAlign: TextAlign.center),
            ),
            SpeakerButton(
              onPressed: () => ref.read(speechProvider).speak(AppStrings.profileTitle),
            ),
          ]),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.all(16),
        sliver: SliverGrid.builder(
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 200,
            childAspectRatio: 0.9,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
          ),
          itemCount: profiles.length + (canAdd ? 1 : 0),
          itemBuilder: (context, i) {
            if (i == profiles.length) {
              return _Tile(
                key: const ValueKey('profile-add'),
                label: AppStrings.profileAdd,
                semanticLabel: AppStrings.profileAdd,
                onTap: () => context.go('/profile/new'),
                child: Icon(Icons.add_circle_rounded,
                    size: 72, color: Theme.of(context).colorScheme.primary),
              );
            }
            final p = profiles[i];
            return _Tile(
              key: ValueKey('profile-${p.id}'),
              label: p.nickname,
              semanticLabel: AppStrings.profileSelect(p.nickname),
              onTap: () => _select(context, ref, p),
              child: AvatarView(avatarId: p.avatarId),
            );
          },
        ),
      ),
      if (!canAdd)
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          sliver: SliverToBoxAdapter(
            child: Text(AppStrings.profileFull,
                key: const ValueKey('profile-full'),
                textAlign: TextAlign.center,
                style: text.titleMedium),
          ),
        ),
    ]);
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    super.key,
    required this.label,
    required this.semanticLabel,
    required this.onTap,
    required this.child,
  });

  final String label;
  final String semanticLabel;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      excludeSemantics: true,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              child,
              const SizedBox(height: 12),
              Text(label,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleMedium),
            ]),
          ),
        ),
      ),
    );
  }
}
