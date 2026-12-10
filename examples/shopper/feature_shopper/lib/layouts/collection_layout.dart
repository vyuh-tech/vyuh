import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';
import 'package:vyuh_feature_system/vyuh_feature_system.dart' hide Card;
import '../content/collection.dart';

part 'collection_layout.g.dart';

@JsonSerializable()
final class CollectionLayout extends LayoutConfiguration<Collection> {
  static const schemaName = '${Collection.schemaName}.layout.default';

  static final typeDescriptor = TypeDescriptor<LayoutConfiguration<Collection>>(
    schemaType: schemaName,
    title: 'Collection Layout',
    fromJson: CollectionLayout.fromJson,
  );

  CollectionLayout() : super(schemaType: schemaName);

  factory CollectionLayout.fromJson(Map<String, dynamic> json) =>
      _$CollectionLayoutFromJson(json);

  @override
  Widget build(BuildContext context, Collection content) {
    final theme = Theme.of(context);

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cover Image
          if (content.coverImage != null)
            Stack(
              children: [
                ContentImage(
                  ref: content.coverImage!,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                ),
                // Gradient overlay for better text visibility
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.7),
                      ],
                    ),
                  ),
                ),
                // Featured badge
                if (content.isFeatured)
                  Positioned(
                    top: 16,
                    right: 16,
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

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  content.name,
                  style: theme.textTheme.titleLarge,
                ),

                const SizedBox(height: 8),

                // Description
                if (content.description != null)
                  vyuh.content.buildContent(context, content.description!),

                const SizedBox(height: 16),

                // Date Range
                if (content.startDate != null || content.endDate != null)
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        size: 16,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _formatDateRange(content.startDate, content.endDate),
                        style: theme.textTheme.bodyMedium,
                      ),
                    ],
                  ),

                const SizedBox(height: 16),

                // Products
                if (content.products != null && content.products!.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Products',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 120,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: content.products!.length,
                          itemBuilder: (context, index) {
                            final product = content.products![index];
                            return Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child:
                                  vyuh.content.buildContent(context, product),
                            );
                          },
                        ),
                      ),
                    ],
                  ),

                const SizedBox(height: 16),

                // Categories
                if (content.categories != null &&
                    content.categories!.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Categories',
                        style: theme.textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: content.categories!
                            .map((category) => Chip(
                                  label: Text(category.name),
                                  backgroundColor:
                                      theme.colorScheme.surfaceContainer,
                                ))
                            .toList(),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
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
