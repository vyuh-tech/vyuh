// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Category _$CategoryFromJson(Map<String, dynamic> json) => Category(
      id: json['_id'] as String,
      name: json['name'] as String,
      slug: json['slug'] as String,
      description: json['description'] == null
          ? null
          : PortableTextContent.fromJson(
              json['description'] as Map<String, dynamic>),
      image: json['image'] == null
          ? null
          : ImageReference.fromJson(json['image'] as Map<String, dynamic>),
      icon: json['icon'] == null
          ? null
          : ImageReference.fromJson(json['icon'] as Map<String, dynamic>),
      isFeatured: json['isFeatured'] as bool? ?? false,
      seo: json['seo'] == null
          ? null
          : SEO.fromJson(json['seo'] as Map<String, dynamic>),
      parentCategory: json['parent'] == null
          ? null
          : ObjectReference.fromJson(json['parent'] as Map<String, dynamic>),
      layout: typeFromFirstOfListJson(json['layout']),
      modifiers: json['modifiers'] == null
          ? const []
          : ContentItem.modifierList(json['modifiers']),
    );
