import 'package:flutter_test/flutter_test.dart';
import 'package:vyuh_content_provider_localsanity/vyuh_content_provider_localsanity.dart';

void main() {
  test('reads a typed Studio document from local NDJSON', () async {
    String? readTitle(Map<String, dynamic> document) =>
        document['title'] as String?;

    final provider = LocalSanityContentProvider(
      ndjsonLoader: () async => '{"_id":"sample","_type":"demo.article","title":"A synthetic article"}\n',
      typeConverter: {'demo.article': readTitle},
      imagePathPrefix: 'assets/demo/',
    );
    addTearDown(provider.dispose);

    await provider.init();

    expect(
      await provider.fetchById<String>('sample', fromJson: readTitle),
      'A synthetic article',
    );
    expect(
      await provider.fetchById<String>('missing', fromJson: readTitle),
      isNull,
    );
  });
}
