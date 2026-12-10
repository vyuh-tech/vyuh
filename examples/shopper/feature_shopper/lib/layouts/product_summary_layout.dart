import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';
import 'package:vyuh_feature_system/vyuh_feature_system.dart' hide Card;

import '../content/product.dart';

part 'product_summary_layout.g.dart';

@JsonSerializable()
final class ProductSummaryLayout extends LayoutConfiguration<Product> {
  static const schemaName = '${Product.schemaName}.layout.summary';
  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    fromJson: ProductSummaryLayout.fromJson,
    title: 'Product Summary',
  );

  ProductSummaryLayout() : super(schemaType: schemaName);

  factory ProductSummaryLayout.fromJson(Map<String, dynamic> json) =>
      _$ProductSummaryLayoutFromJson(json);

  @override
  Widget build(BuildContext context, Product content) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          final path =
              '${GoRouterState.of(context).matchedLocation}/${content.slug}';
          context.go(path);
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (content.images.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: SizedBox(
                    width: 80,
                    height: 80,
                    child: ContentImage(
                      ref: content.images.first,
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
                    if (content.brand != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        content.brand!.name,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.primary,
                        ),
                      ),
                    ],
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          '\$${content.pricing.price}',
                          style: theme.textTheme.titleMedium,
                        ),
                        if (content.pricing.compareAtPrice != null) ...[
                          const SizedBox(width: 8),
                          Text(
                            '\$${content.pricing.compareAtPrice}',
                            style: theme.textTheme.titleMedium?.copyWith(
                              decoration: TextDecoration.lineThrough,
                              color: theme.colorScheme.outline,
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          content.inventory.inStock
                              ? Icons.check_circle
                              : Icons.error,
                          size: 16,
                          color: content.inventory.inStock
                              ? theme.colorScheme.primary
                              : theme.colorScheme.error,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          content.inventory.inStock
                              ? 'In Stock'
                              : 'Out of Stock',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: content.inventory.inStock
                                ? theme.colorScheme.primary
                                : theme.colorScheme.error,
                          ),
                        ),
                      ],
                    ),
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
