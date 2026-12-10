// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Product _$ProductFromJson(Map<String, dynamic> json) => Product(
      name: json['name'] as String,
      slug: json['slug'] as String,
      seo: json['seo'] == null
          ? null
          : SEO.fromJson(json['seo'] as Map<String, dynamic>),
      pricing: Pricing.fromJson(json['pricing'] as Map<String, dynamic>),
      description: json['description'] == null
          ? null
          : PortableTextContent.fromJson(
              json['description'] as Map<String, dynamic>),
      highlights: (json['highlights'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      details: json['details'] == null
          ? null
          : PortableTextContent.fromJson(
              json['details'] as Map<String, dynamic>),
      materials: json['materials'] == null
          ? null
          : PortableTextContent.fromJson(
              json['materials'] as Map<String, dynamic>),
      brand: json['brand'] == null
          ? null
          : Brand.fromJson(json['brand'] as Map<String, dynamic>),
      category: json['category'] == null
          ? null
          : Category.fromJson(json['category'] as Map<String, dynamic>),
      images: (json['images'] as List<dynamic>)
          .map((e) => ImageReference.fromJson(e as Map<String, dynamic>))
          .toList(),
      variants: (json['variants'] as List<dynamic>?)
          ?.map((e) => ProductVariant.fromJson(e as Map<String, dynamic>))
          .toList(),
      inventory:
          ProductInventory.fromJson(json['inventory'] as Map<String, dynamic>),
      shipping: Shipping.fromJson(json['shipping'] as Map<String, dynamic>),
      relatedContent: json['relatedContent'] == null
          ? null
          : RelatedContent.fromJson(
              json['relatedContent'] as Map<String, dynamic>),
      layout: typeFromFirstOfListJson(json['layout']),
      modifiers: ContentItem.modifierList(json['modifiers']),
    );

ProductVariant _$ProductVariantFromJson(Map<String, dynamic> json) =>
    ProductVariant(
      name: json['name'] as String,
      value: json['value'] as String,
      sku: json['sku'] as String?,
      pricing: json['pricing'] == null
          ? null
          : Pricing.fromJson(json['pricing'] as Map<String, dynamic>),
      inventory: json['inventory'] == null
          ? null
          : ProductInventory.fromJson(
              json['inventory'] as Map<String, dynamic>),
    );

Pricing _$PricingFromJson(Map<String, dynamic> json) => Pricing(
      price: (json['price'] as num).toDouble(),
      salePrice: (json['salePrice'] as num?)?.toDouble(),
      compareAtPrice: (json['compareAtPrice'] as num?)?.toDouble(),
    );

ProductInventory _$ProductInventoryFromJson(Map<String, dynamic> json) =>
    ProductInventory(
      inStock: json['inStock'] as bool,
      quantity: (json['quantity'] as num).toInt(),
      minOrderQuantity: (json['minOrderQuantity'] as num?)?.toInt(),
      maxOrderQuantity: (json['maxOrderQuantity'] as num?)?.toInt(),
      restockDate: json['restockDate'] as String?,
    );

Shipping _$ShippingFromJson(Map<String, dynamic> json) => Shipping(
      weight: (json['weight'] as num?)?.toDouble(),
      height: (json['height'] as num?)?.toDouble(),
      width: (json['width'] as num?)?.toDouble(),
      length: (json['length'] as num?)?.toDouble(),
      freeShipping: json['freeShipping'] as bool?,
      shippingClass: json['shippingClass'] as String?,
    );

RelatedContent _$RelatedContentFromJson(Map<String, dynamic> json) =>
    RelatedContent(
      relatedProducts: (json['relatedProducts'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      collections: (json['collections'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

SEO _$SEOFromJson(Map<String, dynamic> json) => SEO(
      title: json['title'] as String?,
      description: json['description'] as String?,
      keywords: (json['keywords'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );
