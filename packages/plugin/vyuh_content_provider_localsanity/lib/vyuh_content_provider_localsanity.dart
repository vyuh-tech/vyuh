library;

import 'dart:async';
import 'dart:convert';

import 'package:collection/collection.dart';
import 'package:flutter/widgets.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

final Map<String, String> fieldMap = {
  FieldName.id.name: '_id',
  FieldName.type.name: '_type',
  FieldName.key.name: '_key',
  FieldName.createdAt.name: '_createdAt',
  FieldName.updatedAt.name: '_updatedAt',
  FieldName.ref.name: '_ref',
};

/// A [ContentProvider] that fetches content from a local copy of the Sanity documents.
/// Note that there is no query support in this provider. It only supports fetching a single document by its ID.
final class LocalSanityContentProvider extends ContentProvider {
  final Future<String> Function() ndjsonLoader;
  final Map<String, FromJsonConverter> typeConverter;

  final Map<String, Map<String, dynamic>> _documents = {};

  final String imagePathPrefix;

  LocalSanityContentProvider({
    required this.ndjsonLoader,
    required this.typeConverter,
    required this.imagePathPrefix,
  }) : super(
            name: 'vyuh.content.provider.localSanity',
            title: 'Local Sanity Provider');

  @override
  Future<void> init() async {
    final ndjson = await ndjsonLoader();

    final documents = ndjson.split('\n');
    _processDocuments(documents);
  }

  void _processDocuments(List<String> documents) {
    // Pull everything into memory as JSON decoded Maps
    for (final doc in documents) {
      if (doc.trim().isEmpty) {
        continue;
      }

      final json = jsonDecode(doc);
      final id = fieldValue(FieldName.id.name, json);
      _documents[id] = json;
    }

    // Update Regions in Routes, which are originally references
    final routes = _documents.values.where((json) {
      final type = schemaType(json);
      return type == 'vyuh.route';
    });

    for (final routeJson in routes) {
      _processRoute(routeJson);
    }
  }

  void _processRoute(Map<String, dynamic> route) {
    route['regions'] = (route['regions'] as List?)?.map((r) {
      final regionId = r['region']['_ref'];
      final items = r['items'];
      final regionDoc = _documents[regionId];

      if (regionDoc == null) {
        return null;
      }

      // This matches the expected json input from the route-related GROQ
      return {
        'title': regionDoc['title'],
        'items': items,
        'identifier': regionDoc['identifier'],
      };
    }).toList(growable: false);

    final categoryId = route['category']?['_ref'];
    if (categoryId != null) {
      route['category'] = _documents[categoryId]?['title'];
    }
  }

  @override
  Future<void> dispose() async {
    _documents.clear();
  }

  @override
  Future<RouteBase?> fetchRoute(
      {String? path, String? routeId, bool useCache = true}) async {
    debugAssertOneOfPathOrRouteId(path, routeId);

    final docs = _documents.values.where((json) {
      final type = schemaType(json);
      if (type != 'vyuh.route' && type != 'vyuh.conditionalRoute') {
        return false;
      }

      final docId = fieldValue(FieldName.id.name, json);
      return json['path'] == path ||
          docId == routeId ||
          docId == 'drafts.$routeId';
    });

    if (docs.isEmpty) {
      return null;
    }

    // Ensure we pick up the vyuh.conditionalRoute before vyuh.route
    final doc = docs.sorted((a, b) {
      final aType = a['_type'];
      final String bType = b['_type'];

      return aType.compareTo(bType);
    }).first;

    return RouteBase.fromJson(doc);
  }

  @override
  ImageProvider? image(
    ImageReference imageRef, {
    int? width,
    int? height,
    int? devicePixelRatio,
    int? quality,
    String? format,
  }) {
    final ref = imageRef.sanityAsset;
    if (ref == null) {
      return null;
    }

    final fileName = ref.split('/').last;
    return AssetImage('$imagePathPrefix$fileName');
  }

  @override
  Uri? fileUrl(FileReference fileRef) {
    return null;
  }

  @override
  Future<List<T>?> fetchMultiple<T>(String query,
      {required FromJsonConverter<T> fromJson,
      Map<String, String>? queryParams,
      bool useCache = true}) {
    throw UnsupportedError(
        'Local Sanity Provider does not support fetchMultiple()');
  }

  @override
  Future<T?> fetchSingle<T>(String query,
      {required FromJsonConverter<T> fromJson,
      Map<String, String>? queryParams,
      bool useCache = true}) {
    throw UnsupportedError(
        'Local Sanity Provider does not support fetchSingle()');
  }

  @override
  String schemaType(Map<String, dynamic> json) =>
      fieldValue(FieldName.type.name, json);

  @override
  String fieldValue(String key, Map<String, dynamic> json) =>
      json[fieldMap[key]];

  @override
  Future<T?> fetchById<T>(String id,
      {required FromJsonConverter<T> fromJson, bool useCache = true}) {
    final json = _documents[id];
    if (json == null) {
      return Future.value(null);
    }

    final type = schemaType(json);
    final converter = typeConverter[type]!;

    return Future.value(converter(json));
  }
}
