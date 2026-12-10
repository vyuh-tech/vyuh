import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../content/product.dart';
import '../widgets/highlight_item.dart';
import '../widgets/product_images_gallery.dart';
import '../widgets/related_products_section.dart';
import '../widgets/shipping_info.dart';
import '../widgets/variants_section.dart';

part 'product_layout.g.dart';

@JsonSerializable()
final class ProductLayout extends LayoutConfiguration<Product> {
  static const schemaName = 'retail.product.layout.default';

  static final typeDescriptor = TypeDescriptor<LayoutConfiguration<Product>>(
    schemaType: schemaName,
    title: 'Product Layout',
    fromJson: ProductLayout.fromJson,
  );

  ProductLayout() : super(schemaType: schemaName);

  factory ProductLayout.fromJson(Map<String, dynamic> json) =>
      _$ProductLayoutFromJson(json);

  @override
  Widget build(BuildContext context, Product content) {
    final theme = Theme.of(context);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Images Gallery
          ProductImagesGallery(images: content.images),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Title & Brand
                if (content.brand != null)
                  Text(
                    content.brand!.name,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: theme.colorScheme.primary,
                    ),
                  ),
                Text(
                  content.name,
                  style: theme.textTheme.headlineMedium,
                ),

                const SizedBox(height: 16),

                // Pricing
                PricingWidget(pricing: content.pricing),

                const SizedBox(height: 24),

                // Highlights
                if (content.highlights != null) ...[
                  Text('Highlights', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 8),
                  ...content.highlights!.map((h) => HighlightItem(text: h)),
                  const SizedBox(height: 24),
                ],

                // Description
                if (content.description != null) ...[
                  Text('Description', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 8),
                  vyuh.content.buildContent(context, content.description!),
                  const SizedBox(height: 24),
                ],

                // Product Details
                if (content.details != null) ...[
                  Text('Product Details', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 8),
                  vyuh.content.buildContent(context, content.details!),
                  const SizedBox(height: 24),
                ],

                // Materials & Care
                if (content.materials != null) ...[
                  Text('Materials & Care', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 8),
                  vyuh.content.buildContent(context, content.materials!),
                  const SizedBox(height: 24),
                ],

                // Variants
                if (content.variants != null)
                  VariantsSection(variants: content.variants!),

                const SizedBox(height: 24),

                // Shipping Info
                ShippingInfo(shipping: content.shipping),

                const SizedBox(height: 24),

                // Related Products
                if (content.relatedContent?.relatedProducts != null)
                  RelatedProductsSection(
                    productIds: content.relatedContent!.relatedProducts!,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Helper Widgets
class PricingWidget extends StatelessWidget {
  final Pricing pricing;

  const PricingWidget({super.key, required this.pricing});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      children: [
        Text(
          '\$${pricing.price}',
          style: theme.textTheme.headlineSmall,
        ),
        if (pricing.compareAtPrice != null) ...[
          const SizedBox(width: 8),
          Text(
            '\$${pricing.compareAtPrice}',
            style: theme.textTheme.titleMedium?.copyWith(
              decoration: TextDecoration.lineThrough,
              color: theme.colorScheme.outline,
            ),
          ),
        ],
      ],
    );
  }
}

// ... Add other helper widgets ...
