import 'package:flutter/material.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';
import 'package:vyuh_feature_system/vyuh_feature_system.dart' hide Card;
import '../content/store.dart';

part 'store_layout.g.dart';

@JsonSerializable()
final class StoreLayout extends LayoutConfiguration<Store> {
  static const schemaName = 'retail.store.layout.default';

  static final typeDescriptor = TypeDescriptor<LayoutConfiguration<Store>>(
    schemaType: schemaName,
    title: 'Store Layout',
    fromJson: StoreLayout.fromJson,
  );

  StoreLayout() : super(schemaType: schemaName);

  factory StoreLayout.fromJson(Map<String, dynamic> json) =>
      _$StoreLayoutFromJson(json);

  @override
  Widget build(BuildContext context, Store content) {
    final theme = Theme.of(context);

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Store Images
          if (content.images != null && content.images!.isNotEmpty)
            SizedBox(
              height: 200,
              child: PageView.builder(
                itemCount: content.images!.length,
                itemBuilder: (context, index) {
                  final image = content.images![index];
                  return ContentImage(
                    ref: image,
                    width: double.infinity,
                    height: 200,
                    fit: BoxFit.cover,
                  );
                },
              ),
            ),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Store Name and Code
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        content.name,
                        style: theme.textTheme.titleLarge,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.secondaryContainer,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        content.code,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSecondaryContainer,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Address
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.location_on,
                      size: 16,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '${content.address.street}\n${content.address.city}, ${content.address.state} ${content.address.postalCode}\n${content.address.country}',
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Contact Information
                if (content.contact != null) ...[
                  Text(
                    'Contact',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  if (content.contact!.phone != null)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        Icons.phone,
                        size: 20,
                        color: theme.colorScheme.primary,
                      ),
                      title: Text(
                        content.contact!.phone!,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  if (content.contact!.email != null)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        Icons.email,
                        size: 20,
                        color: theme.colorScheme.primary,
                      ),
                      title: Text(
                        content.contact!.email!,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                  if (content.contact!.website != null)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        Icons.language,
                        size: 20,
                        color: theme.colorScheme.primary,
                      ),
                      title: Text(
                        content.contact!.website!,
                        style: theme.textTheme.bodyMedium,
                      ),
                    ),
                ],

                const SizedBox(height: 16),

                // Operating Hours
                if (content.operatingHours != null &&
                    content.operatingHours!.isNotEmpty) ...[
                  Text(
                    'Operating Hours',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  ...content.operatingHours!.map((hours) {
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        hours.day,
                        style: theme.textTheme.bodyMedium,
                      ),
                      trailing: hours.closed
                          ? Text(
                              'CLOSED',
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: theme.colorScheme.error,
                              ),
                            )
                          : Text(
                              '${hours.open} - ${hours.close}',
                              style: theme.textTheme.bodyMedium,
                            ),
                    );
                  }),
                ],

                const SizedBox(height: 16),

                // Services
                if (content.services != null &&
                    content.services!.isNotEmpty) ...[
                  Text(
                    'Services',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  ...content.services!.map((service) {
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        service.available ? Icons.check_circle : Icons.cancel,
                        color: service.available
                            ? Colors.green
                            : theme.colorScheme.error,
                      ),
                      title: Text(
                        service.name,
                        style: theme.textTheme.bodyMedium,
                      ),
                      subtitle: service.description != null
                          ? Text(
                              service.description!,
                              style: theme.textTheme.bodySmall,
                            )
                          : null,
                    );
                  }),
                ],

                const SizedBox(height: 16),

                // Facilities
                if (content.facilities != null &&
                    content.facilities!.isNotEmpty) ...[
                  Text(
                    'Facilities',
                    style: theme.textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: content.facilities!.map((facility) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.secondaryContainer,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Text(
                          facility,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: theme.colorScheme.onSecondaryContainer,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ],

                const SizedBox(height: 16),

                // Status Badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _getStatusColor(content.status),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    content.status.toUpperCase(),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: theme.colorScheme.onPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'active':
        return Colors.green;
      case 'inactive':
        return Colors.grey;
      case 'maintenance':
        return Colors.orange;
      default:
        return Colors.blue;
    }
  }
}
