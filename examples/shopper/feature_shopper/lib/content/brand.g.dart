// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'brand.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SocialMedia _$SocialMediaFromJson(Map<String, dynamic> json) => SocialMedia(
      facebook: json['facebook'] as String?,
      instagram: json['instagram'] as String?,
      twitter: json['twitter'] as String?,
      linkedin: json['linkedin'] as String?,
    );

Brand _$BrandFromJson(Map<String, dynamic> json) => Brand(
      id: json['_id'] as String,
      name: json['name'] as String,
      slug: json['slug'] as String,
      description: json['description'] == null
          ? null
          : PortableTextContent.fromJson(
              json['description'] as Map<String, dynamic>),
      logo: json['logo'] == null
          ? null
          : ImageReference.fromJson(json['logo'] as Map<String, dynamic>),
      website: json['website'] as String?,
      socialMedia: json['socialMedia'] == null
          ? null
          : SocialMedia.fromJson(json['socialMedia'] as Map<String, dynamic>),
      isFeatured: json['isFeatured'] as bool? ?? false,
      layout: typeFromFirstOfListJson(json['layout']),
      modifiers: json['modifiers'] == null
          ? const []
          : ContentItem.modifierList(json['modifiers']),
    );
