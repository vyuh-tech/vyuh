import 'package:content_widget_demo/example.dart';
import 'package:content_widget_demo/examples/hello_world.dart';
import 'package:flutter/semantics.dart';
import 'package:go_router/go_router.dart' hide RouteBase;
import 'package:material_ui/material_ui.dart';
import 'package:vyuh_content_widget/vyuh_content_widget.dart';
import 'package:vyuh_core/vyuh_core.dart' show PluginDescriptor;
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SemanticsBinding.instance.ensureSemantics();
  initFixtureContent();
  runApp(const UpgradeSmokeApp());
}

void initFixtureContent() {
  VyuhContentBinding.init(
    plugins: PluginDescriptor(
      others: [DefaultContentPlugin(provider: _FixtureProvider())],
    ),
  );
}

/// A local-only host for the real Hello World content example.
final class UpgradeSmokeApp extends StatefulWidget {
  const UpgradeSmokeApp({super.key});

  @override
  State<UpgradeSmokeApp> createState() => _UpgradeSmokeAppState();
}

final class _UpgradeSmokeAppState extends State<UpgradeSmokeApp> {
  static const _example = HelloWorldExample();
  late final _router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, _) => Scaffold(
          appBar: AppBar(title: const Text('Content-driven UI')),
          body: ListTile(
            title: Text(_example.title),
            subtitle: Text(_example.description),
            onTap: () => context.push('/0'),
          ),
        ),
      ),
      GoRoute(
        path: '/0',
        builder: (_, _) => const ExampleContent(example: _example),
      ),
    ],
  );

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp.router(
    routerConfig: _router,
    debugShowCheckedModeBanner: false,
  );
}

final class _FixtureProvider extends ContentProvider {
  _FixtureProvider()
    : super(name: 'upgrade_smoke', title: 'Upgrade smoke fixture');

  @override
  Future<void> init() async {}

  @override
  Future<void> dispose() async {}

  @override
  String fieldValue(String key, Map<String, dynamic> json) =>
      json[key] as String? ?? '';

  @override
  String schemaType(Map<String, dynamic> json) => fieldValue('_type', json);

  @override
  Future<T?> fetchSingle<T>(
    String query, {
    required FromJsonConverter<T> fromJson,
    Map<String, String>? queryParams,
    bool useCache = true,
  }) async {
    if (queryParams?['identifier'] != 'hello-world') {
      throw StateError('Unexpected fixture query: $queryParams');
    }
    return fromJson({
      '_type': Document.schemaName,
      'title': 'Synthetic upgrade smoke document',
      'description': 'Loaded through the real content widget.',
    });
  }

  @override
  ImageProvider? image(
    ImageReference imageRef, {
    int? width,
    int? height,
    int? devicePixelRatio,
    int? quality,
    String? format,
  }) => throw UnsupportedError('Image not expected in smoke test');

  @override
  Uri? fileUrl(FileReference fileRef) =>
      throw UnsupportedError('File not expected in smoke test');

  @override
  Future<T?> fetchById<T>(
    String id, {
    required FromJsonConverter<T> fromJson,
    bool useCache = true,
  }) => throw UnsupportedError('Fetch by ID not expected in smoke test');

  @override
  Future<List<T>?> fetchMultiple<T>(
    String query, {
    required FromJsonConverter<T> fromJson,
    Map<String, String>? queryParams,
    bool useCache = true,
  }) => throw UnsupportedError('Fetch multiple not expected in smoke test');

  @override
  Future<RouteBase?> fetchRoute({
    String? path,
    String? routeId,
    bool useCache = true,
  }) => throw UnsupportedError('CMS route not expected in smoke test');
}
