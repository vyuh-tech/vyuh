library;

import 'package:flutter/widgets.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

typedef PluginResolver = String? Function({String? path, String? routeId});

final class MultiContentProvider extends ContentProvider {
  /// A map of name to a [ContentProvider].
  /// The [resolver] is used to determine the plugin to use at runtime
  final Map<String, ContentProvider> providers;

  /// Default plugin name to use in case there is no match or errors
  final String defaultName;

  /// Determines the name of the plugin to use based on path or routeId.
  /// This will be used when [fetchRoute] is invoked
  final PluginResolver resolver;

  MultiContentProvider({
    required this.providers,
    required this.defaultName,
    required this.resolver,
  }) : super(
         name: 'vyuh.content.provider.multi',
         title: 'Multi Content Provider',
       ) {
    assert(
      providers.containsKey(defaultName),
      'Plugins must include a key with the name: "$defaultName"',
    );
  }

  ContentProvider call([String? name]) {
    final pluginName = name ?? defaultName;
    return providers[pluginName]!;
  }

  @override
  Future<void> init() async {
    for (final entry in providers.values) {
      await entry.init();
    }
  }

  @override
  Future<void> dispose() async {
    for (final entry in providers.values) {
      await entry.dispose();
    }
  }

  @override
  Future<List<T>?> fetchMultiple<T>(
    String query, {
    required FromJsonConverter<T> fromJson,
    Map<String, String>? queryParams,
    bool useCache = true,
  }) => this().fetchMultiple(
    query,
    fromJson: fromJson,
    queryParams: queryParams,
    useCache: useCache,
  );

  @override
  Future<RouteBase?> fetchRoute({
    String? path,
    String? routeId,
    bool useCache = true,
  }) {
    final pluginName = resolver(path: path, routeId: routeId);
    final provider = providers[pluginName] ?? this();
    return provider.fetchRoute(
      path: path,
      routeId: routeId,
      useCache: useCache,
    );
  }

  @override
  Future<T?> fetchSingle<T>(
    String query, {
    required FromJsonConverter<T> fromJson,
    Map<String, String>? queryParams,
    bool useCache = true,
  }) => this().fetchSingle(
    query,
    fromJson: fromJson,
    queryParams: queryParams,
    useCache: useCache,
  );

  @override
  ImageProvider? image(
    ImageReference imageRef, {
    int? width,
    int? height,
    int? devicePixelRatio,
    int? quality,
    String? format,
  }) => this().image(
    imageRef,
    width: width,
    height: height,
    devicePixelRatio: devicePixelRatio,
    quality: quality,
    format: format,
  );

  @override
  Uri? fileUrl(FileReference fileRef) => this().fileUrl(fileRef);

  @override
  String schemaType(Map<String, dynamic> json) => this().schemaType(json);

  @override
  String fieldValue(String key, Map<String, dynamic> json) =>
      this().fieldValue(key, json);

  @override
  Future<T?> fetchById<T>(
    String id, {
    required FromJsonConverter<T> fromJson,
    bool useCache = true,
  }) => this().fetchById(id, fromJson: fromJson, useCache: useCache);
}
