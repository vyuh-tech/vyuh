import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';
import 'package:vyuh_feature_system/vyuh_feature_system.dart' hide Card;

import '../content/collection.dart';

part 'collection_summary_layout.g.dart';

@JsonSerializable()
final class CollectionSummaryLayout extends LayoutConfiguration<Collection> {
  static const schemaName = '${Collection.schemaName}.layout.summary';
  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    fromJson: CollectionSummaryLayout.fromJson,
    title: 'Collection Summary Layout',
  );

  CollectionSummaryLayout() : super(schemaType: schemaName);

  factory CollectionSummaryLayout.fromJson(Map<String, dynamic> json) =>
      _$CollectionSummaryLayoutFromJson(json);

  @override
  Widget build(BuildContext context, Collection content) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          final path =
              '${GoRouterState.of(context).matchedLocation}/${content.slug}';
          vyuh.router.go(path);
        },
        child: Column(
          children: [
            // Cover Image with Featured Badge
            if (content.coverImage != null)
              Stack(
                children: [
                  AspectRatio(
                    aspectRatio: 16 / 9,
                    child: ContentImage(
                      ref: content.coverImage!,
                      fit: BoxFit.cover,
                    ),
                  ),
                  if (content.isFeatured)
                    Positioned(
                      top: 12,
                      right: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          'Featured',
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: theme.colorScheme.onPrimary,
                          ),
                        ),
                      ),
                    ),
                ],
              ),

            // Content
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title
                  Text(
                    content.name,
                    style: theme.textTheme.titleMedium,
                  ),

                  // Description
                  if (content.description != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: vyuh.content.buildContent(
                        context,
                        content.description!,
                      ),
                    ),

                  const SizedBox(height: 12),

                  // Metadata Row
                  Row(
                    children: [
                      // Date Range
                      if (content.startDate != null || content.endDate != null)
                        Row(
                          children: [
                            Icon(
                              Icons.calendar_today,
                              size: 16,
                              color: theme.colorScheme.primary,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              _formatDateRange(content.startDate, content.endDate),
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),

                      const SizedBox(width: 16),

                      // Products Count
                      if (content.products != null && content.products!.isNotEmpty)
                        Row(
                          children: [
                            Icon(
                              Icons.shopping_bag_outlined,
                              size: 16,
                              color: theme.colorScheme.primary,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              '${content.products!.length} Products',
                              style: theme.textTheme.bodySmall,
                            ),
                          ],
                        ),
                    ],
                  ),

                  // Categories
                  if (content.categories != null && content.categories!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: content.categories!
                            .map((category) => Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: theme.colorScheme.surfaceContainer,
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    category.name,
                                    style: theme.textTheme.labelSmall,
                                  ),
                                ))
                            .toList(),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDateRange(DateTime? start, DateTime? end) {
    if (start == null && end == null) return 'No dates set';
    if (start == null) return 'Until ${_formatDate(end!)}';
    if (end == null) return 'From ${_formatDate(start)}';
    return '${_formatDate(start)} - ${_formatDate(end)}';
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
