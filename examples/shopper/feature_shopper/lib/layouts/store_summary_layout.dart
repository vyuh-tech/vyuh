import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';
import 'package:vyuh_feature_system/vyuh_feature_system.dart' hide Card;

import '../content/store.dart';

part 'store_summary_layout.g.dart';

@JsonSerializable()
final class StoreSummaryLayout extends LayoutConfiguration<Store> {
  static const schemaName = '${Store.schemaName}.layout.summary';
  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    fromJson: StoreSummaryLayout.fromJson,
    title: 'Store Summary',
  );

  StoreSummaryLayout() : super(schemaType: schemaName);

  factory StoreSummaryLayout.fromJson(Map<String, dynamic> json) =>
      _$StoreSummaryLayoutFromJson(json);

  @override
  Widget build(BuildContext context, Store content) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          final path =
              '${GoRouterState.of(context).matchedLocation}/${content.slug}';
          vyuh.router.go(path);
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (content.images?.isNotEmpty ?? false)
                Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: SizedBox(
                    width: 80,
                    height: 80,
                    child: ContentImage(
                      ref: content.images!.first,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      content.name,
                      style: theme.textTheme.titleLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      content.code,
                      style: theme.textTheme.bodySmall,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          size: 16,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            '${content.address.city}, ${content.address.state}',
                            style: theme.textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                    if (content.contact?.phone != null ||
                        content.contact?.email != null) ...[
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          if (content.contact?.phone != null) ...[
                            Icon(
                              Icons.phone,
                              size: 16,
                              color: theme.colorScheme.primary,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              content.contact!.phone!,
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                          if (content.contact?.email != null) ...[
                            const SizedBox(width: 16),
                            Icon(
                              Icons.email,
                              size: 16,
                              color: theme.colorScheme.primary,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              content.contact!.email!,
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
