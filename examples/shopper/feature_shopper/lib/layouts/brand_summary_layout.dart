import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';
import 'package:vyuh_feature_system/vyuh_feature_system.dart' hide Card;

import '../content/brand.dart';

part 'brand_summary_layout.g.dart';

@JsonSerializable()
final class BrandSummaryLayout extends LayoutConfiguration<Brand> {
  static const schemaName = '${Brand.schemaName}.layout.summary';
  static final typeDescriptor = TypeDescriptor(
    schemaType: schemaName,
    fromJson: BrandSummaryLayout.fromJson,
    title: 'Brand Summary Layout',
  );

  BrandSummaryLayout() : super(schemaType: schemaName);

  factory BrandSummaryLayout.fromJson(Map<String, dynamic> json) =>
      _$BrandSummaryLayoutFromJson(json);

  @override
  Widget build(BuildContext context, Brand content) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: () {
          final path =
              '${GoRouterState.of(context).matchedLocation}/${content.slug}';
          vyuh.router.go(path);
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              if (content.logo != null)
                Padding(
                  padding: const EdgeInsets.only(right: 16),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: SizedBox(
                      width: 80,
                      height: 80,
                      child: ContentImage(
                        ref: content.logo!,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      content.name,
                      style: theme.textTheme.titleMedium,
                    ),
                    if (content.description != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: vyuh.content.buildContent(
                          context,
                          content.description!,
                        ),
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
