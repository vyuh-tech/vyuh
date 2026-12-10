import 'package:flutter/material.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../api/shopper_api.dart';
import '../content/product.dart';
import '../layouts/product_layout.dart';
import '../layouts/product_summary_layout.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  late Future<List<Product>?> _future;

  @override
  void initState() {
    super.initState();
    _future = vyuh.di.get<ShopperApi>().getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Product>?>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return vyuh.widgetBuilder.contentLoader(context);
        }

        if (snapshot.hasError) {
          return vyuh.widgetBuilder.errorView(
            context,
            title: 'Failed to load products',
            error: snapshot.error,
            stackTrace: snapshot.stackTrace,
            retryLabel: 'Retry',
            onRetry: () {
              setState(() {
                _future = vyuh.di.get<ShopperApi>().getProducts();
              });
            },
          );
        }

        final products = snapshot.data ?? [];
        if (products.isEmpty) {
          return const Center(
            child: Text('No products found'),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final item = products[index];
            return vyuh.content.buildContent(
              context,
              item,
              layout: ProductSummaryLayout(),
            );
          },
        );
      },
    );
  }
}

class ProductPage extends StatefulWidget {
  final String slug;

  const ProductPage({super.key, required this.slug});

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  late Future<Product?> _future;

  @override
  void initState() {
    super.initState();
    _future = vyuh.di.get<ShopperApi>().getProduct(widget.slug);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Product?>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return vyuh.widgetBuilder.contentLoader(context);
        }

        if (snapshot.hasError) {
          return vyuh.widgetBuilder.errorView(
            context,
            title: 'Failed to load product',
            error: snapshot.error,
            stackTrace: snapshot.stackTrace,
            retryLabel: 'Retry',
            onRetry: () {
              setState(() {
                _future = vyuh.di.get<ShopperApi>().getProduct(widget.slug);
              });
            },
          );
        }

        final product = snapshot.data;
        if (product == null) {
          return const Center(
            child: Text('Product not found'),
          );
        }

        return vyuh.content.buildContent(
          context,
          product,
          layout: ProductLayout(),
        );
      },
    );
  }
}
