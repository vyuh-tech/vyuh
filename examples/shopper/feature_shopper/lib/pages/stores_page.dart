import 'package:flutter/material.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import '../api/shopper_api.dart';
import '../content/store.dart';
import '../layouts/store_layout.dart';
import '../layouts/store_summary_layout.dart';

class StoresPage extends StatefulWidget {
  const StoresPage({super.key});

  @override
  State<StoresPage> createState() => _StoresPageState();
}

class _StoresPageState extends State<StoresPage> {
  late Future<List<Store>?> _future;

  @override
  void initState() {
    super.initState();
    _future = vyuh.di.get<ShopperApi>().getStores();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Store>?>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return vyuh.widgetBuilder.contentLoader(context);
        }

        if (snapshot.hasError) {
          return vyuh.widgetBuilder.errorView(
            context,
            title: 'Failed to load stores',
            error: snapshot.error,
            stackTrace: snapshot.stackTrace,
            retryLabel: 'Retry',
            onRetry: () {
              setState(() {
                _future = vyuh.di.get<ShopperApi>().getStores();
              });
            },
          );
        }

        final stores = snapshot.data ?? [];
        if (stores.isEmpty) {
          return const Center(
            child: Text('No stores found'),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: stores.length,
          itemBuilder: (context, index) {
            final item = stores[index];
            return vyuh.content.buildContent(
              context,
              item,
              layout: StoreSummaryLayout(),
            );
          },
        );
      },
    );
  }
}

class StorePage extends StatefulWidget {
  final String slug;

  const StorePage({super.key, required this.slug});

  @override
  State<StorePage> createState() => _StorePageState();
}

class _StorePageState extends State<StorePage> {
  late Future<Store?> _future;

  @override
  void initState() {
    super.initState();
    _future = vyuh.di.get<ShopperApi>().getStore(widget.slug);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Store?>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return vyuh.widgetBuilder.contentLoader(context);
        }

        if (snapshot.hasError) {
          return vyuh.widgetBuilder.errorView(
            context,
            title: 'Failed to load store',
            error: snapshot.error,
            stackTrace: snapshot.stackTrace,
            retryLabel: 'Retry',
            onRetry: () {
              setState(() {
                _future = vyuh.di.get<ShopperApi>().getStore(widget.slug);
              });
            },
          );
        }

        final store = snapshot.data;
        if (store == null) {
          return const Center(
            child: Text('Store not found'),
          );
        }

        return vyuh.content.buildContent(
          context,
          store,
          layout: StoreLayout(),
        );
      },
    );
  }
}
