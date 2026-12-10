import 'package:firebase_auth/firebase_auth.dart' as firebase;
import 'package:flutter_test/flutter_test.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_plugin_auth_firebase/vyuh_plugin_auth_firebase.dart';

void main() {
  test(
    'bridges anonymous auth and clears synthetic credentials on logout',
    () async {
      final client = _Auth();
      final plugin = FirebaseAuthPlugin(firebaseAuth: client);
      expect(plugin.token, isEmpty);
      expect(plugin.currentUser, User.unknown);

      await plugin.loginAnonymously();
      expect(plugin.token, 'synthetic-token');
      expect(plugin.currentUser.id, 'synthetic-user');
      expect(plugin.currentUser.loginMethod, LoginMethod.anonymous);

      await plugin.logout();
      expect(client.signOuts, 1);
      expect((plugin.token, plugin.refreshToken), ('', ''));
      expect(plugin.currentUser, User.unknown);
    },
  );

  test('maps Firebase login failures to Vyuh login errors', () async {
    final client = _Auth()..fail = true;
    final plugin = FirebaseAuthPlugin(firebaseAuth: client);

    await expectLater(
      plugin.loginAnonymously(),
      throwsA(isA<LoginMethodFailure>()),
    );
    expect(plugin.token, isEmpty);
  });
}

class _Auth extends Fake implements firebase.FirebaseAuth {
  firebase.User? _user;
  int signOuts = 0;
  bool fail = false;

  @override
  firebase.User? get currentUser => _user;

  @override
  Future<firebase.UserCredential> signInAnonymously() async {
    if (fail) throw firebase.FirebaseAuthException(code: 'disabled');
    final user = _User();
    _user = user;
    return _Credential(user);
  }

  @override
  Future<void> signOut() async {
    signOuts++;
    _user = null;
  }
}

class _Credential extends Fake implements firebase.UserCredential {
  @override
  final firebase.User user;
  _Credential(this.user);
}

class _User extends Fake implements firebase.User {
  @override
  String get uid => 'synthetic-user';
  @override
  String? get email => null;
  @override
  String? get displayName => null;
  @override
  String? get photoURL => null;
  @override
  String? get phoneNumber => null;
  @override
  List<firebase.UserInfo> get providerData => [];
  @override
  firebase.UserMetadata get metadata => firebase.UserMetadata(null, null);
  @override
  Future<String?> getIdToken([bool forceRefresh = false]) async =>
      'synthetic-token';
}
