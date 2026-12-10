import 'package:flutter/material.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../api/shopper_api.dart';
import '../content/brand.dart';
import '../layouts/brand_layout.dart';
import '../layouts/brand_summary_layout.dart';

class BrandsPage extends StatefulWidget {
  const BrandsPage({super.key});

  @override
  State<BrandsPage> createState() => _BrandsPageState();
}

class _BrandsPageState extends State<BrandsPage> {
  late Future<List<Brand>?> _future;

  @override
  void initState() {
    super.initState();
    _future = vyuh.di.get<ShopperApi>().getBrands();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Brand>?>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return vyuh.widgetBuilder.contentLoader(context);
        }

        if (snapshot.hasError) {
          return vyuh.widgetBuilder.errorView(
            context,
            title: 'Failed to load brands',
            error: snapshot.error,
            stackTrace: snapshot.stackTrace,
            retryLabel: 'Retry',
            onRetry: () {
              setState(() {
                _future = vyuh.di.get<ShopperApi>().getBrands();
              });
            },
          );
        }

        final brands = snapshot.data ?? [];
        if (brands.isEmpty) {
          return const Center(
            child: Text('No brands found'),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: brands.length,
          itemBuilder: (context, index) {
            final item = brands[index];
            return vyuh.content.buildContent(
              context,
              item,
              layout: BrandSummaryLayout(),
            );
          },
        );
      },
    );
  }
}

class BrandPage extends StatefulWidget {
  final String slug;

  const BrandPage({super.key, required this.slug});

  @override
  State<BrandPage> createState() => _BrandPageState();
}

class _BrandPageState extends State<BrandPage> {
  late Future<Brand?> _future;

  @override
  void initState() {
    super.initState();
    _future = vyuh.di.get<ShopperApi>().getBrand(widget.slug);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Brand?>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return vyuh.widgetBuilder.contentLoader(context);
        }

        if (snapshot.hasError) {
          return vyuh.widgetBuilder.errorView(
            context,
            title: 'Failed to load brand',
            error: snapshot.error,
            stackTrace: snapshot.stackTrace,
            retryLabel: 'Retry',
            onRetry: () {
              setState(() {
                _future = vyuh.di.get<ShopperApi>().getBrand(widget.slug);
              });
            },
          );
        }

        final brand = snapshot.data;
        if (brand == null) {
          return const Center(
            child: Text('Brand not found'),
          );
        }

        return vyuh.content.buildContent(
          context,
          brand,
          layout: BrandLayout(),
        );
      },
    );
  }
}
