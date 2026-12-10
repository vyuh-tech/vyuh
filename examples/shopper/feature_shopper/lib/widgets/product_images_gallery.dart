import 'package:flutter/material.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';
import 'package:vyuh_feature_system/vyuh_feature_system.dart';

class ProductImagesGallery extends StatelessWidget {
  final List<ImageReference> images;

  const ProductImagesGallery({super.key, required this.images});

  @override
  Widget build(BuildContext context) {
    if (images.isEmpty) return const SizedBox.shrink();

    return SizedBox(
      height: 300,
      child: PageView.builder(
        itemCount: images.length,
        itemBuilder: (context, index) {
          return ContentImage(
            ref: images[index],
            fit: BoxFit.cover,
          );
        },
      ),
    );
  }
}
