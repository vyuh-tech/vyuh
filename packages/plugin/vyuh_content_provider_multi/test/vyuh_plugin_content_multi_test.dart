import 'package:flutter_test/flutter_test.dart';
import 'package:vyuh_content_provider_multi/vyuh_content_provider_multi.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

void main() {
  test('resolves routes and forwards every cache and query option', () async {
    final primary = _Provider('primary');
    final preview = _Provider('preview');
    final multi = MultiContentProvider(
      providers: {'primary': primary, 'preview': preview},
      defaultName: 'primary',
      resolver: ({path, routeId}) => path == '/preview'
          ? 'preview'
          : routeId == 'fall-back'
          ? 'unregistered'
          : null,
    );
    await multi.init();
    addTearDown(multi.dispose);
    expect([primary.inits, preview.inits], [1, 1]);

    await multi.fetchRoute(path: '/preview', useCache: false);
    await multi.fetchRoute(routeId: 'fall-back', useCache: false);
    expect(preview.calls, [('route', '/preview', false, null)]);
    expect(primary.calls, [('route', 'fall-back', false, null)]);

    String title(Map<String, dynamic> json) => json['title'] as String;
    expect(await multi.fetchById('a', fromJson: title, useCache: false), 'a');
    const queryParams = {'only': 'sample'};
    expect(
      await multi.fetchSingle(
        'one',
        fromJson: title,
        queryParams: queryParams,
        useCache: false,
      ),
      'one',
    );
    expect(
      await multi.fetchMultiple(
        'many',
        fromJson: title,
        queryParams: queryParams,
        useCache: false,
      ),
      ['many'],
    );
    expect(primary.calls.skip(1), [
      ('id', 'a', false, null),
      ('single', 'one', false, queryParams),
      ('multiple', 'many', false, queryParams),
    ]);
    expect(preview.calls, hasLength(1));
  });
}

class _Provider extends Fake implements ContentProvider {
  @override
  final String name;
  final calls = <(String, String, bool, Map<String, String>?)>[];
  int inits = 0;

  _Provider(this.name);

  @override
  Future<void> init() async => inits++;

  @override
  Future<void> dispose() async {}

  @override
  Future<RouteBase?> fetchRoute({
    String? path,
    String? routeId,
    bool useCache = true,
  }) async {
    calls.add(('route', path ?? routeId!, useCache, null));
    return null;
  }

  @override
  Future<T?> fetchById<T>(
    String id, {
    required FromJsonConverter<T> fromJson,
    bool useCache = true,
  }) async {
    calls.add(('id', id, useCache, null));
    return fromJson({'title': id});
  }

  @override
  Future<T?> fetchSingle<T>(
    String query, {
    required FromJsonConverter<T> fromJson,
    Map<String, String>? queryParams,
    bool useCache = true,
  }) async {
    calls.add(('single', query, useCache, queryParams));
    return fromJson({'title': query});
  }

  @override
  Future<List<T>?> fetchMultiple<T>(
    String query, {
    required FromJsonConverter<T> fromJson,
    Map<String, String>? queryParams,
    bool useCache = true,
  }) async {
    calls.add(('multiple', query, useCache, queryParams));
    final value = fromJson({'title': query});
    return value == null ? null : [value];
  }
}
