import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/router/routes.dart';
import '../../../core/session/session_providers.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/date_x.dart';
import '../../../core/widgets/common.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../data/capsules_repository.dart';
import '../domain/capsule.dart';

String remainingLabel(AppLocalizations l, Duration d) {
  if (d.isNegative) return l.opened;
  if (d.inDays >= 1) return l.opensInDays(d.inDays);
  if (d.inHours >= 1) return l.opensInHours(d.inHours);
  return l.opensInMinutes(d.inMinutes + 1);
}

class CapsulesScreen extends ConsumerStatefulWidget {
  const CapsulesScreen({super.key});

  @override
  ConsumerState<CapsulesScreen> createState() => _CapsulesScreenState();
}

class _CapsulesScreenState extends ConsumerState<CapsulesScreen> {
  Timer? _tick;

  @override
  void initState() {
    super.initState();
    _tick = Timer.periodic(const Duration(minutes: 1), (_) => setState(() {}));
  }

  @override
  void dispose() {
    _tick?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final uid = ref.watch(currentUidProvider) ?? '';
    final partner = ref.watch(partnerNameProvider);
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context).memoryCapsule)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(Routes.capsuleNew),
        backgroundColor: context.isDark ? AppColors.rose : AppColors.midnight,
        foregroundColor: context.isDark ? AppColors.midnight : AppColors.ivory,
        icon: const Icon(Icons.lock_clock_outlined),
        label: Text(AppLocalizations.of(context).createCapsule),
      ),
      body: AsyncView(
        value: ref.watch(capsulesProvider),
        data: (capsules) {
          if (capsules.isEmpty) {
            return EmptyState(
              icon: Icons.hourglass_bottom_rounded,
              emoji: '⏳',
              title: AppLocalizations.of(context).capsuleEmptyTitle,
              message: AppLocalizations.of(context).capsuleEmptyBody(partner),
            );
          }
          final forMe = capsules.where((c) => c.recipientId == uid).toList();
          final fromMe = capsules.where((c) => c.createdBy == uid).toList();
          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 110),
            children: [
              if (forMe.isNotEmpty) ...[
                SectionHeader(title: AppLocalizations.of(context).forYouHeader),
                for (final c in forMe)
                  _CapsuleTile(capsule: c, subtitle: AppLocalizations.of(context).fromPartner(partner)),
                const SizedBox(height: 18),
              ],
              if (fromMe.isNotEmpty) ...[
                SectionHeader(title: AppLocalizations.of(context).forPartnerHeader(partner)),
                for (final c in fromMe) _CapsuleTile(capsule: c, subtitle: AppLocalizations.of(context).youLeft),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _CapsuleTile extends StatelessWidget {
  const _CapsuleTile({required this.capsule, required this.subtitle});

  final Capsule capsule;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final open = capsule.isOpen;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: VisalCard(
        gradient: open ? AppColors.roseTile : AppColors.chatPlumTile,
        onTap: () => context.push(Routes.capsule(capsule.id)),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.15),
              ),
              child: Icon(open ? Icons.lock_open_rounded : Icons.lock_rounded, color: Colors.white),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    capsule.title.isEmpty ? AppLocalizations.of(context).memoryCapsule : capsule.title,
                    style: context.text.titleMedium?.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '$subtitle · ${capsule.openAt.dMMMMy}',
                    style: context.text.bodySmall?.copyWith(color: Colors.white70),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    remainingLabel(AppLocalizations.of(context), capsule.remaining),
                    style: context.text.labelMedium?.copyWith(color: open ? AppColors.midnight : AppColors.rose),
                  ),
                ],
              ),
            ),
            Row(
              children: [
                if (capsule.hasPhoto) const Icon(Icons.photo_outlined, color: Colors.white70, size: 16),
                if (capsule.hasVideo) const Icon(Icons.videocam_outlined, color: Colors.white70, size: 16),
                if (capsule.hasAudio) const Icon(Icons.mic_none_rounded, color: Colors.white70, size: 16),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
