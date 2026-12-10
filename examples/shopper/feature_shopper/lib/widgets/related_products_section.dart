import 'package:flutter/material.dart';

class RelatedProductsSection extends StatelessWidget {
  final List<String> productIds;

  const RelatedProductsSection({super.key, required this.productIds});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Related Products', style: theme.textTheme.titleLarge),
        const SizedBox(height: 16),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: productIds.length,
            itemBuilder: (context, index) {
              // TODO: Implement related product card
              return const Card(
                child: SizedBox(width: 160),
              );
            },
          ),
        ),
      ],
    );
  }
}
