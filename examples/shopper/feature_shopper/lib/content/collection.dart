import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart'
    hide Category;
import 'package:vyuh_feature_system/vyuh_feature_system.dart';

import '../layouts/collection_layout.dart';
import 'category.dart';
import 'product.dart';

part 'collection.g.dart';

@JsonSerializable()
final class Collection extends ContentItem {
  static const schemaName = 'shopper.collection';

  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    fromJson: Collection.fromJson,
    title: 'Collection',
  );

  static final contentBuilder = ContentBuilder(
    content: typeDescriptor,
    defaultLayout: CollectionLayout(),
    defaultLayoutDescriptor: CollectionLayout.typeDescriptor,
  );

  @JsonKey(name: '_id')
  final String id;
  final String name;
  final String slug;
  final PortableTextContent? description;
  final ImageReference? coverImage;
  final List<Product>? products;
  final List<Category>? categories;
  final DateTime? startDate;
  final DateTime? endDate;
  final bool isFeatured;

  Collection({
    required this.id,
    required this.name,
    required this.slug,
    this.description,
    this.coverImage,
    this.products,
    this.categories,
    this.startDate,
    this.endDate,
    this.isFeatured = false,
    super.layout,
    super.modifiers = const [],
  }) : super(schemaType: schemaName);

  factory Collection.fromJson(Map<String, dynamic> json) =>
      _$CollectionFromJson(json);
}
