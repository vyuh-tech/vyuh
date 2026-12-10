import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart'
    hide Category;
import 'package:vyuh_feature_system/vyuh_feature_system.dart' hide Card;
import '../content/category.dart';

part 'category_layout.g.dart';

@JsonSerializable()
final class CategoryLayout extends LayoutConfiguration<Category> {
  static const schemaName = 'retail.category.layout.default';

  static final typeDescriptor = TypeDescriptor<LayoutConfiguration<Category>>(
    schemaType: schemaName,
    title: 'Category Layout',
    fromJson: CategoryLayout.fromJson,
  );

  CategoryLayout() : super(schemaType: schemaName);

  factory CategoryLayout.fromJson(Map<String, dynamic> json) =>
      _$CategoryLayoutFromJson(json);

  @override
  Widget build(BuildContext context, Category content) {
    final theme = Theme.of(context);

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category Image
          if (content.icon != null)
            AspectRatio(
              aspectRatio: 16 / 9,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ContentImage(
                    ref: content.icon!,
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                  // Gradient overlay
                  Container(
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
                ],
              ),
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

                // Parent Category
                if (content.parentCategory != null)
                  Text(
                    'Parent Category: ${content.parentCategory!.ref}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),

                const SizedBox(height: 8),

                const SizedBox(height: 8),

                // Featured Badge
                if (content.isFeatured)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      'Featured',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onPrimary,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
