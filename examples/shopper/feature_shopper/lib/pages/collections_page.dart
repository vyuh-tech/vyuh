import 'package:flutter/material.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../api/shopper_api.dart';
import '../content/collection.dart';
import '../layouts/collection_layout.dart';
import '../layouts/collection_summary_layout.dart';

class CollectionsPage extends StatefulWidget {
  const CollectionsPage({super.key});

  @override
  State<CollectionsPage> createState() => _CollectionsPageState();
}

class _CollectionsPageState extends State<CollectionsPage> {
  late Future<List<Collection>?> _future;

  @override
  void initState() {
    super.initState();
    _future = vyuh.di.get<ShopperApi>().getCollections();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Collection>?>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return vyuh.widgetBuilder.contentLoader(context);
        }

        if (snapshot.hasError) {
          return vyuh.widgetBuilder.errorView(
            context,
            title: 'Failed to load collections',
            error: snapshot.error,
            stackTrace: snapshot.stackTrace,
            retryLabel: 'Retry',
            onRetry: () {
              setState(() {
                _future = vyuh.di.get<ShopperApi>().getCollections();
              });
            },
          );
        }

        final collections = snapshot.data ?? [];
        if (collections.isEmpty) {
          return const Center(
            child: Text('No collections found'),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: collections.length,
          itemBuilder: (context, index) {
            final item = collections[index];
            return vyuh.content.buildContent(
              context,
              item,
              layout: CollectionSummaryLayout(),
            );
          },
        );
      },
    );
  }
}

class CollectionPage extends StatefulWidget {
  final String slug;

  const CollectionPage({super.key, required this.slug});

  @override
  State<CollectionPage> createState() => _CollectionPageState();
}

class _CollectionPageState extends State<CollectionPage> {
  late Future<Collection?> _future;

  @override
  void initState() {
    super.initState();
    _future = vyuh.di.get<ShopperApi>().getCollection(widget.slug);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Collection?>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return vyuh.widgetBuilder.contentLoader(context);
        }

        if (snapshot.hasError) {
          return vyuh.widgetBuilder.errorView(
            context,
            title: 'Failed to load collection',
            error: snapshot.error,
            stackTrace: snapshot.stackTrace,
            retryLabel: 'Retry',
            onRetry: () {
              setState(() {
                _future = vyuh.di.get<ShopperApi>().getCollection(widget.slug);
              });
            },
          );
        }

        final collection = snapshot.data;
        if (collection == null) {
          return const Center(
            child: Text('Collection not found'),
          );
        }

        return vyuh.content.buildContent(
          context,
          collection,
          layout: CollectionLayout(),
        );
      },
    );
  }
}
