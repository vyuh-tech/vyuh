import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart'
    hide Category;
import 'package:vyuh_feature_system/vyuh_feature_system.dart';

import '../layouts/category_layout.dart';
import '../types/common.dart';

part 'category.g.dart';

@JsonSerializable()
final class Category extends ContentItem {
  static const schemaName = 'shopper.category';

  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    fromJson: Category.fromJson,
    title: 'Category',
  );

  static final contentBuilder = ContentBuilder(
    content: typeDescriptor,
    defaultLayout: CategoryLayout(),
    defaultLayoutDescriptor: CategoryLayout.typeDescriptor,
  );

  @JsonKey(name: '_id')
  final String id;
  final String name;
  final String slug;
  final PortableTextContent? description;
  final ImageReference? image;
  final ImageReference? icon;
  final bool isFeatured;
  final SEO? seo;

  @JsonKey(name: 'parent')
  final ObjectReference? parentCategory;

  Category({
    required this.id,
    required this.name,
    required this.slug,
    this.description,
    this.image,
    this.icon,
    this.isFeatured = false,
    this.seo,
    this.parentCategory,
    super.layout,
    super.modifiers = const [],
  }) : super(schemaType: schemaName);

  factory Category.fromJson(Map<String, dynamic> json) =>
      _$CategoryFromJson(json);
}
