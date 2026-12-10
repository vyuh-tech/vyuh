import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';
import 'package:vyuh_feature_system/vyuh_feature_system.dart' hide Card;

import '../content/player.dart';

part 'player_layout.g.dart';

@JsonSerializable()
final class PlayerLayout extends LayoutConfiguration<Player> {
  static const schemaName = '${Player.schemaName}.layout.default';
  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    fromJson: PlayerLayout.fromJson,
    title: 'Player Layout',
  );

  PlayerLayout() : super(schemaType: schemaName);

  factory PlayerLayout.fromJson(Map<String, dynamic> json) =>
      _$PlayerLayoutFromJson(json);

  @override
  Widget build(BuildContext context, Player content) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (content.photo != null)
              AspectRatio(
                aspectRatio: 16 / 9,
                child: ContentImage(
                  ref: content.photo!,
                ),
              ),
            const SizedBox(height: 16),
            Text(
              content.name,
              style: theme.textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainer,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    content.country,
                    style: theme.textTheme.labelMedium,
                  ),
                ),
                if (content.ranking != null) ...[
                  const SizedBox(width: 8),
                  Text(
                    'Rank: ${content.ranking}',
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ],
            ),
            if (content.dateOfBirth != null ||
                content.playingStyle != null ||
                content.handedness != null) ...[
              const SizedBox(height: 16),
              Wrap(
                spacing: 16,
                runSpacing: 8,
                children: [
                  if (content.dateOfBirth != null)
                    _InfoChip(
                      icon: Icons.cake,
                      label: DateFormat.yMMMd().format(content.dateOfBirth!),
                    ),
                  if (content.playingStyle != null)
                    _InfoChip(
                      icon: Icons.sports_tennis,
                      label: content.playingStyle!,
                    ),
                  if (content.handedness != null)
                    _InfoChip(
                      icon: Icons.front_hand,
                      label: content.handedness!,
                    ),
                ],
              ),
            ],
            if (content.biography != null) ...[
              const SizedBox(height: 16),
              Text(
                content.biography!,
                style: theme.textTheme.bodyMedium,
              ),
            ],
            if (content.equipment != null) ...[
              const SizedBox(height: 16),
              Text(
                'Equipment',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              if (content.equipment!.blade != null)
                _EquipmentItem(
                  label: 'Blade',
                  value: content.equipment!.blade!,
                ),
              if (content.equipment!.forehandRubber != null)
                _EquipmentItem(
                  label: 'Forehand Rubber',
                  value: content.equipment!.forehandRubber!,
                ),
              if (content.equipment!.backhandRubber != null)
                _EquipmentItem(
                  label: 'Backhand Rubber',
                  value: content.equipment!.backhandRubber!,
                ),
            ],
            if (content.achievements != null) ...[
              const SizedBox(height: 16),
              Text(
                'Achievements',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              ...content.achievements!.map(
                (achievement) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(
                    '• $achievement',
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
              ),
            ],
            if (content.coach != null) ...[
              const SizedBox(height: 16),
              Text(
                'Coach',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              ListTile(
                title: Text(content.coach!.name),
                subtitle: Text(content.coach!.country),
                leading: content.coach!.photo != null
                    ? ContentImage(
                        ref: content.coach!.photo!,
                        width: 40,
                        height: 40,
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
            ],
            if (content.socialMedia != null) ...[
              const SizedBox(height: 16),
              Text(
                'Social Media',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 16,
                children: [
                  if (content.socialMedia!.instagram != null)
                    _SocialLink(
                      icon: Icons.photo_camera,
                      url: content.socialMedia!.instagram!,
                    ),
                  if (content.socialMedia!.twitter != null)
                    _SocialLink(
                      icon: Icons.message,
                      url: content.socialMedia!.twitter!,
                    ),
                  if (content.socialMedia!.facebook != null)
                    _SocialLink(
                      icon: Icons.facebook,
                      url: content.socialMedia!.facebook!,
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoChip({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 16,
            color: theme.colorScheme.onSurface,
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: theme.textTheme.labelMedium,
          ),
        ],
      ),
    );
  }
}

class _EquipmentItem extends StatelessWidget {
  final String label;
  final String value;

  const _EquipmentItem({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(
            '$label:',
            style: theme.textTheme.labelMedium,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: theme.textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}

class _SocialLink extends StatelessWidget {
  final IconData icon;
  final String url;

  const _SocialLink({
    required this.icon,
    required this.url,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return IconButton(
      icon: Icon(icon),
      color: theme.colorScheme.primary,
      onPressed: () {
        // TODO: Implement URL launching
      },
    );
  }
}
