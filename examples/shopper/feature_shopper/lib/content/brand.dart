import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';
import 'package:vyuh_feature_system/vyuh_feature_system.dart';

import '../layouts/brand_layout.dart';

part 'brand.g.dart';

@JsonSerializable()
final class SocialMedia {
  final String? facebook;
  final String? instagram;
  final String? twitter;
  final String? linkedin;

  SocialMedia({
    this.facebook,
    this.instagram,
    this.twitter,
    this.linkedin,
  });

  factory SocialMedia.fromJson(Map<String, dynamic> json) =>
      _$SocialMediaFromJson(json);
}

@JsonSerializable()
final class Brand extends ContentItem {
  static const schemaName = 'shopper.brand';

  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    fromJson: Brand.fromJson,
    title: 'Brand',
  );

  static final contentBuilder = ContentBuilder(
    content: typeDescriptor,
    defaultLayout: BrandLayout(),
    defaultLayoutDescriptor: BrandLayout.typeDescriptor,
  );

  @JsonKey(name: '_id')
  final String id;
  final String name;
  final String slug;
  final PortableTextContent? description;
  final ImageReference? logo;
  final String? website;
  final SocialMedia? socialMedia;
  final bool isFeatured;

  Brand({
    required this.id,
    required this.name,
    required this.slug,
    this.description,
    this.logo,
    this.website,
    this.socialMedia,
    this.isFeatured = false,
    super.layout,
    super.modifiers = const [],
  }) : super(schemaType: schemaName);

  factory Brand.fromJson(Map<String, dynamic> json) => _$BrandFromJson(json);
}
