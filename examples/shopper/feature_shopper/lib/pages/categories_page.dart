import 'package:flutter/material.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart'
    hide Category;

import '../api/shopper_api.dart';
import '../content/category.dart';
import '../layouts/category_layout.dart';
import '../layouts/category_summary_layout.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  late Future<List<Category>?> _future;

  @override
  void initState() {
    super.initState();
    _future = vyuh.di.get<ShopperApi>().getCategories();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Category>?>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return vyuh.widgetBuilder.contentLoader(context);
        }

        if (snapshot.hasError) {
          return vyuh.widgetBuilder.errorView(
            context,
            title: 'Failed to load categories',
            error: snapshot.error,
            stackTrace: snapshot.stackTrace,
            retryLabel: 'Retry',
            onRetry: () {
              setState(() {
                _future = vyuh.di.get<ShopperApi>().getCategories();
              });
            },
          );
        }

        final categories = snapshot.data ?? [];
        if (categories.isEmpty) {
          return const Center(
            child: Text('No categories found'),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final item = categories[index];
            return vyuh.content.buildContent(
              context,
              item,
              layout: CategorySummaryLayout(),
            );
          },
        );
      },
    );
  }
}

class CategoryPage extends StatefulWidget {
  final String slug;

  const CategoryPage({super.key, required this.slug});

  @override
  State<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  late Future<Category?> _future;

  @override
  void initState() {
    super.initState();
    _future = vyuh.di.get<ShopperApi>().getCategory(widget.slug);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Category?>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return vyuh.widgetBuilder.contentLoader(context);
        }

        if (snapshot.hasError) {
          return vyuh.widgetBuilder.errorView(
            context,
            title: 'Failed to load category',
            error: snapshot.error,
            stackTrace: snapshot.stackTrace,
            retryLabel: 'Retry',
            onRetry: () {
              setState(() {
                _future = vyuh.di.get<ShopperApi>().getCategory(widget.slug);
              });
            },
          );
        }

        final category = snapshot.data;
        if (category == null) {
          return const Center(
            child: Text('Category not found'),
          );
        }

        return vyuh.content.buildContent(
          context,
          category,
          layout: CategoryLayout(),
        );
      },
    );
  }
}
