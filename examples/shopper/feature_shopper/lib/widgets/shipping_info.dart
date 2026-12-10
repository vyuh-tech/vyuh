import 'package:flutter/material.dart';
import '../content/product.dart';

class ShippingInfo extends StatelessWidget {
  final Shipping shipping;

  const ShippingInfo({super.key, required this.shipping});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Shipping', style: theme.textTheme.titleLarge),
        const SizedBox(height: 8),
        ListTile(
          leading: const Icon(Icons.local_shipping),
          title: Text(shipping.shippingClass ?? ''),
          subtitle: Text(shipping.freeShipping == true
              ? 'Free Shipping'
              : 'Not Free Shipping'),
        ),
      ],
    );
  }
}
