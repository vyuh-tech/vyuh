import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vyuh_content_provider_localsanity/vyuh_content_provider_localsanity.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

void main() {
  test(
    'reads typed local NDJSON, resolves local assets and releases data',
    () async {
      String readTitle(Map<String, dynamic> document) =>
          document['title'] as String;
      const ndjson = '''
{"_id":"sample","_type":"demo.article","title":"A synthetic article"}

{"_id":"drafts.sample","_type":"demo.article","title":"A synthetic draft"}
''';
      final provider = LocalSanityContentProvider(
        ndjsonLoader: () async => ndjson,
        typeConverter: {'demo.article': readTitle},
        imagePathPrefix: 'assets/demo/',
      );

      await provider.init();
      expect(
        await provider.fetchById('sample', fromJson: readTitle),
        'A synthetic article',
      );
      expect(
        await provider.fetchById('drafts.sample', fromJson: readTitle),
        'A synthetic draft',
      );
      expect(await provider.fetchById('missing', fromJson: readTitle), isNull);
      expect(
        provider.image(
          ImageReference(
            type: 'image',
            asset: null,
            sanityAsset: 'folder/card.png',
          ),
        ),
        isA<AssetImage>().having(
          (image) => image.assetName,
          'asset',
          'assets/demo/card.png',
        ),
      );
      expect(
        provider.image(ImageReference(type: 'image', asset: null)),
        isNull,
      );
      expect(
        () => provider.fetchSingle('unsupported', fromJson: readTitle),
        throwsUnsupportedError,
      );

      await provider.dispose();
      expect(await provider.fetchById('sample', fromJson: readTitle), isNull);
    },
  );
}
