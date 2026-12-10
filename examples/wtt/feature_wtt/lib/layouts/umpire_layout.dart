import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';
import 'package:vyuh_feature_system/vyuh_feature_system.dart' hide Card;

import '../content/umpire.dart';

part 'umpire_layout.g.dart';

@JsonSerializable()
final class UmpireLayout extends LayoutConfiguration<Umpire> {
  static const schemaName = '${Umpire.schemaName}.layout.default';
  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    fromJson: UmpireLayout.fromJson,
    title: 'Umpire Layout',
  );

  UmpireLayout() : super(schemaType: schemaName);

  factory UmpireLayout.fromJson(Map<String, dynamic> json) =>
      _$UmpireLayoutFromJson(json);

  @override
  Widget build(BuildContext context, Umpire content) {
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
                if (content.certification != null)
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
                      content.certification!,
                      style: theme.textTheme.labelMedium,
                    ),
                  ),
                const SizedBox(width: 8),
                Text(
                  content.country,
                  style: theme.textTheme.bodyLarge,
                ),
              ],
            ),
            if (content.experience != null) ...[
              const SizedBox(height: 16),
              Text(
                '${content.experience} years of experience',
                style: theme.textTheme.bodyMedium,
              ),
            ],
            if (content.languages != null) ...[
              const SizedBox(height: 16),
              Text(
                'Languages',
                style: theme.textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: content.languages!
                    .map((language) => Chip(
                          label: Text(language),
                          backgroundColor: theme.colorScheme.surfaceContainer,
                        ))
                    .toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
