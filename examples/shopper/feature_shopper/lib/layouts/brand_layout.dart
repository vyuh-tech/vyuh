import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';
import 'package:vyuh_feature_system/vyuh_feature_system.dart' hide Card;
import '../content/brand.dart';

part 'brand_layout.g.dart';

@JsonSerializable()
final class BrandLayout extends LayoutConfiguration<Brand> {
  static const schemaName = 'retail.brand.layout.default';

  static final typeDescriptor = TypeDescriptor<LayoutConfiguration<Brand>>(
    schemaType: schemaName,
    title: 'Brand Layout',
    fromJson: BrandLayout.fromJson,
  );

  BrandLayout() : super(schemaType: schemaName);

  factory BrandLayout.fromJson(Map<String, dynamic> json) =>
      _$BrandLayoutFromJson(json);

  @override
  Widget build(BuildContext context, Brand content) {
    final theme = Theme.of(context);

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Brand Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                // Brand Logo
                if (content.logo != null)
                  Container(
                    width: 80,
                    height: 80,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color:
                              theme.colorScheme.shadow.withValues(alpha: 0.1),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Builder(
                      builder: (context) {
                        if (content.logo != null) {
                          return ContentImage(
                            ref: content.logo!,
                            width: 100,
                            height: 100,
                            fit: BoxFit.contain,
                          );
                        }
                        return const SizedBox(
                          width: 100,
                          height: 100,
                          child: Placeholder(),
                        );
                      },
                    ),
                  ),
                const SizedBox(width: 16),

                // Brand Name and Origin
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        content.name,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                // Featured Badge
                if (content.isFeatured)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.tertiaryContainer,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.star,
                          size: 16,
                          color: theme.colorScheme.onTertiaryContainer,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Featured',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onTertiaryContainer,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Description
                if (content.description != null)
                  vyuh.content.buildContent(context, content.description!),

                // Website
                if (content.website != null) ...[
                  _buildInfoRow(
                    theme,
                    Icons.language,
                    'Website',
                    content.website!,
                  ),
                  const SizedBox(height: 16),
                ],

                // Social Media Links
                if (content.socialMedia != null) ...[
                  Text(
                    'Social Media',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      if (content.socialMedia!.facebook != null)
                        _buildSocialButton(
                          theme,
                          Icons.facebook,
                          'Facebook',
                          content.socialMedia!.facebook!,
                        ),
                      if (content.socialMedia!.twitter != null)
                        _buildSocialButton(
                          theme,
                          Icons.text_snippet, // X (Twitter) icon
                          'Twitter',
                          content.socialMedia!.twitter!,
                        ),
                      if (content.socialMedia!.instagram != null)
                        _buildSocialButton(
                          theme,
                          Icons.photo_camera, // Instagram icon
                          'Instagram',
                          content.socialMedia!.instagram!,
                        ),
                      if (content.socialMedia!.linkedin != null)
                        _buildSocialButton(
                          theme,
                          Icons.link, // LinkedIn icon
                          'LinkedIn',
                          content.socialMedia!.linkedin!,
                        ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow(
      ThemeData theme, IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: theme.colorScheme.primary,
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.outline,
              ),
            ),
            Text(
              value,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSocialButton(
      ThemeData theme, IconData icon, String platform, String url) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 16,
            color: theme.colorScheme.onSecondaryContainer,
          ),
          const SizedBox(width: 8),
          Text(
            platform,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSecondaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}
