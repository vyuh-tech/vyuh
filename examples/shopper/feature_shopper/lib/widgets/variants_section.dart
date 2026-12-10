import 'package:flutter/material.dart';
import '../content/product.dart';

class VariantsSection extends StatelessWidget {
  final List<ProductVariant> variants;

  const VariantsSection({super.key, required this.variants});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Options', style: theme.textTheme.titleLarge),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: variants
              .map((v) => ChoiceChip(
                    label: Text(v.name),
                    selected: false,
                    onSelected: (_) {},
                  ))
              .toList(),
        ),
      ],
    );
  }
}
