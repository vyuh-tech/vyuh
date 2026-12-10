library;

import 'package:firebase_auth/firebase_auth.dart' as fb;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:vyuh_core/vyuh_core.dart' as vc;
import 'package:vyuh_core/vyuh_core.dart';

final class FirebaseAuthPlugin extends AuthPlugin {
  final fb.FirebaseAuth _firebaseAuth;
  String? _accessToken;
  String? _refreshToken;

  FirebaseAuthPlugin({fb.FirebaseAuth? firebaseAuth})
      : _firebaseAuth = firebaseAuth ?? fb.FirebaseAuth.instance,
        super(title: 'Firebase Auth Plugin', name: 'vyuh.plugin.auth.firebase');

  @override
  String get token => _accessToken ?? '';

  @override
  String get refreshToken => _refreshToken ?? '';

  @override
  Stream<vc.User> get userChanges => _firebaseAuth
      .authStateChanges()
      .map((user) => user?.toVyuhUser() ?? vc.User.unknown);

  @override
  vc.User get currentUser =>
      _firebaseAuth.currentUser?.toVyuhUser() ?? vc.User.unknown;

  @override
  Future<void> loginWithEmailPassword(
      {required String email, required String password}) async {
    try {
      final credential = await _firebaseAuth.signInWithEmailAndPassword(
          email: email, password: password);
      final tokenResult = await credential.user?.getIdToken();
      _accessToken = tokenResult;
      _refreshToken = tokenResult;
    } on fb.FirebaseAuthException catch (error, stackTrace) {
      Error.throwWithStackTrace(
          LoginMethodFailure(LoginMethod.emailPassword, '${error.message}'),
          stackTrace);
    }
  }

  @override
  registerWithEmailPassword(
      {required String email, required String password}) async {
    try {
      final credential = await _firebaseAuth.createUserWithEmailAndPassword(
          email: email, password: password);
      if (credential.user == null) {
        throw CreateUserFailure('Failed to create User with email: $email');
      }
      final tokenResult = await credential.user?.getIdToken();
      _accessToken = tokenResult;
      _refreshToken = tokenResult;
    } on fb.FirebaseAuthException catch (error, stackTrace) {
      Error.throwWithStackTrace(
          CreateUserFailure('(${error.code}) ${error.message}'), stackTrace);
    }
  }

  @override
  Future<void> sendEmailLink(
      {required String email, required String clientId}) async {
    try {
      await _firebaseAuth.sendSignInLinkToEmail(
          email: email, actionCodeSettings: ActionCodeSettings(url: clientId));
    } on fb.FirebaseAuthException catch (error, stackTrace) {
      Error.throwWithStackTrace(SendEmailLinkFailure(error), stackTrace);
    }
  }

  @override
  Future<void> sendPasswordResetEmail({required String email}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
    } on fb.FirebaseAuthException catch (error, stackTrace) {
      Error.throwWithStackTrace(
          SendPasswordResetEmailFailure(error), stackTrace);
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(
          SendPasswordResetEmailFailure(error), stackTrace);
    }
  }

  @override
  Future<void> loginWithOAuth(vc.OAuthType type) async {
    switch (type) {
      case vc.OAuthType.google:
        return _loginWithGoogle();

      case vc.OAuthType.apple:
        return _loginWithApple();

      case vc.OAuthType.github:
        return _loginWithGithub();

      default:
        throw LoginMethodFailure(
            LoginMethod.unknown, 'Unsupported OAuth type: $type');
    }
  }

  Future<void> _loginWithGoogle() async {
    try {
      final provider = fb.GoogleAuthProvider();
      
      final fb.UserCredential credential;
      if (kIsWeb) {
        credential = await _firebaseAuth.signInWithPopup(provider);
      } else {
        credential = await _firebaseAuth.signInWithProvider(provider);
      }

      final tokenResult = await credential.user?.getIdToken();
      _accessToken = tokenResult;
      _refreshToken = tokenResult;
    } on LoginMethodCanceled {
      rethrow;
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(
          LoginMethodFailure(LoginMethod.google, error), stackTrace);
    }
  }

  Future<void> _loginWithApple() async {
    try {
      final provider = fb.AppleAuthProvider();
      provider.addScope('email');
      provider.addScope('name');

      if (kIsWeb) {
        await _firebaseAuth.signInWithPopup(provider);
      } else {
        await _firebaseAuth.signInWithProvider(provider);
      }
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(
          LoginMethodFailure(LoginMethod.apple, error), stackTrace);
    }
  }

  Future<void> _loginWithGithub() async {
    try {
      final provider = fb.GithubAuthProvider();
      provider.addScope('email');
      provider.addScope('name');

      if (kIsWeb) {
        await _firebaseAuth.signInWithPopup(provider);
      } else {
        await _firebaseAuth.signInWithProvider(provider);
      }
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(
          LoginMethodFailure(LoginMethod.github, error), stackTrace);
    }
  }

  @override
  Future<void> loginAnonymously() async {
    try {
      final credential = await _firebaseAuth.signInAnonymously();
      final tokenResult = await credential.user?.getIdToken();
      _accessToken = tokenResult;
      _refreshToken = tokenResult;
    } on fb.FirebaseAuthException catch (error, stackTrace) {
      Error.throwWithStackTrace(
          LoginMethodFailure(
              LoginMethod.anonymous, '(${error.code}) ${error.message}'),
          stackTrace);
    }
  }

  @override
  Future<void> logout() async {
    try {
      await _firebaseAuth.signOut();
      _accessToken = null;
      _refreshToken = null;
    } catch (error, stackTrace) {
      Error.throwWithStackTrace(LogoutFailure(error), stackTrace);
    }
  }
}

extension on fb.User {
  vc.User toVyuhUser() {
    return vc.User(
      loginMethod: _loginMethod(),
      id: uid,
      email: email,
      name: displayName,
      photoUrl: photoURL,
      phoneNumber: phoneNumber,
      lastSignInTime: metadata.lastSignInTime,
      creationTime: metadata.creationTime,
    );
  }

  static final providerIdMap = {
    GoogleAuthProvider.PROVIDER_ID: LoginMethod.google,
    AppleAuthProvider.PROVIDER_ID: LoginMethod.apple,
    FacebookAuthProvider.PROVIDER_ID: LoginMethod.facebook,
    GithubAuthProvider.PROVIDER_ID: LoginMethod.github,
    EmailAuthProvider.PROVIDER_ID: LoginMethod.emailPassword,
    PhoneAuthProvider.PROVIDER_ID: LoginMethod.phoneOtp,
    MicrosoftAuthProvider.PROVIDER_ID: LoginMethod.microsoft,
    TwitterAuthProvider.PROVIDER_ID: LoginMethod.twitter,
  };

  LoginMethod _loginMethod() {
    if (providerData.isEmpty) {
      return LoginMethod.anonymous;
    }

    final provider = providerData.first.providerId;
    return providerIdMap[provider] ?? LoginMethod.unknown;
  }
}
