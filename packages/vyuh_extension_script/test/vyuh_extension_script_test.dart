import 'package:flutter_test/flutter_test.dart';
import 'package:vyuh_extension_script/vyuh_extension_script.dart';

void main() {
  test('script configs retain their schema type, code and async choice', () {
    final action = JavaScriptAction.fromJson({
      '_type': JavaScriptAction.schemaName,
      'script': '40 + 2',
      'isAsync': true,
    });

    expect(action.schemaType, 'vyuh.action.javascript');
    expect(action.script, '40 + 2');
    expect(action.isAsync, isTrue);
    expect(JavaScriptAction.fromJson({}).script, isEmpty);
    expect(JavaScriptAction.fromJson({}).isAsync, isFalse);
  });

  test('extension descriptors preserve a local async function', () async {
    final descriptor = ScriptExtensionDescriptor(
      name: 'echo',
      function: (value) async => 'received:$value',
    );

    expect(descriptor.runtime, 'javascript');
    expect(await descriptor.function('synthetic'), 'received:synthetic');
  });
}
