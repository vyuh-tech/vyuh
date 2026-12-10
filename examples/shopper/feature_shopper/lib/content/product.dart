import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart'
    hide Category;
import 'package:vyuh_feature_system/vyuh_feature_system.dart';

import '../layouts/product_layout.dart';
import 'brand.dart';
import 'category.dart';

part 'product.g.dart';

@JsonSerializable()
final class Product extends ContentItem {
  static const schemaName = 'shopper.product';

  static final typeDescriptor = TypeDescriptor<Product>(
    schemaType: schemaName,
    title: 'Product',
    fromJson: Product.fromJson,
  );

  static final contentBuilder = ContentBuilder<Product>(
    content: typeDescriptor,
    defaultLayout: ProductLayout(),
    defaultLayoutDescriptor: ProductLayout.typeDescriptor,
  );

  final String name;
  final String slug;
  final SEO? seo;
  final Pricing pricing;
  final PortableTextContent? description;
  final List<String>? highlights;
  final PortableTextContent? details;
  final PortableTextContent? materials;
  final Brand? brand;
  final Category? category;
  final List<ImageReference> images;
  final List<ProductVariant>? variants;
  final ProductInventory inventory;
  final Shipping shipping;
  final RelatedContent? relatedContent;

  Product({
    required this.name,
    required this.slug,
    this.seo,
    required this.pricing,
    this.description,
    this.highlights,
    this.details,
    this.materials,
    this.brand,
    this.category,
    required this.images,
    this.variants,
    required this.inventory,
    required this.shipping,
    this.relatedContent,
    super.layout,
    super.modifiers,
  }) : super(schemaType: schemaName);

  factory Product.fromJson(Map<String, dynamic> json) =>
      _$ProductFromJson(json);
}

@JsonSerializable()
final class ProductVariant {
  final String name;
  final String value;
  final String? sku;
  final Pricing? pricing;
  final ProductInventory? inventory;

  ProductVariant({
    required this.name,
    required this.value,
    this.sku,
    this.pricing,
    this.inventory,
  });

  factory ProductVariant.fromJson(Map<String, dynamic> json) =>
      _$ProductVariantFromJson(json);
}

@JsonSerializable()
final class Pricing {
  final double price;
  final double? salePrice;
  final double? compareAtPrice;

  Pricing({
    required this.price,
    this.salePrice,
    this.compareAtPrice,
  });

  factory Pricing.fromJson(Map<String, dynamic> json) =>
      _$PricingFromJson(json);
}

@JsonSerializable()
final class ProductInventory {
  final bool inStock;
  final int quantity;
  final int? minOrderQuantity;
  final int? maxOrderQuantity;
  final String? restockDate;

  ProductInventory({
    required this.inStock,
    required this.quantity,
    this.minOrderQuantity,
    this.maxOrderQuantity,
    this.restockDate,
  });

  factory ProductInventory.fromJson(Map<String, dynamic> json) =>
      _$ProductInventoryFromJson(json);
}

@JsonSerializable()
final class Shipping {
  final double? weight;
  final double? height;
  final double? width;
  final double? length;
  final bool? freeShipping;
  final String? shippingClass;

  Shipping({
    this.weight,
    this.height,
    this.width,
    this.length,
    this.freeShipping,
    this.shippingClass,
  });

  factory Shipping.fromJson(Map<String, dynamic> json) =>
      _$ShippingFromJson(json);
}

@JsonSerializable()
final class RelatedContent {
  final List<String>? relatedProducts;
  final List<String>? collections;

  RelatedContent({this.relatedProducts, this.collections});

  factory RelatedContent.fromJson(Map<String, dynamic> json) =>
      _$RelatedContentFromJson(json);
}

@JsonSerializable()
final class SEO {
  final String? title;
  final String? description;
  final List<String>? keywords;

  SEO({this.title, this.description, this.keywords});

  factory SEO.fromJson(Map<String, dynamic> json) => _$SEOFromJson(json);
}
