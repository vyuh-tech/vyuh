import 'package:flutter/material.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart'
    hide Category;

import 'api/shopper_api.dart';
import 'content/brand.dart';
import 'content/category.dart';
import 'content/collection.dart';
import 'content/product.dart';
import 'content/store.dart';
import 'routes.dart';

final feature = FeatureDescriptor(
  name: 'shopper',
  title: 'Shopper',
  description:
      'A complete e-commerce feature with categories, collections, products, stores, and brands.',
  icon: Icons.shopping_cart,
  init: () async {
    // Register feature dependencies
    vyuh.di.register(ShopperApi(vyuh.content.provider));
  },
  extensions: [
    ContentExtensionDescriptor(
      contentBuilders: [
        Category.contentBuilder,
        Collection.contentBuilder,
        Product.contentBuilder,
        Store.contentBuilder,
        Brand.contentBuilder,
      ],
    ),
  ],
  routes: () async => routes,
);
