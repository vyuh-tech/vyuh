import 'package:material_ui/material_ui.dart' hide Action;
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';
import 'package:vyuh_feature_auth/vyuh_feature_auth.dart';
import 'package:vyuh_feature_system/vyuh_feature_system.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final action = Action(
      configurations: [
        NavigationAction(
          url: '/waste/home',
          navigationType: NavigationType.go,
        ),
      ],
    );

    final emailPasswordContent = EmailPasswordForm(
      actionType: AuthActionType.signIn,
      showPasswordVisibilityToggle: true,
      action: action,
    );

    final oauthContent = OAuthSignIn(
      authTypes: [
        OAuthType.google,
        OAuthType.apple,
      ],
      action: action,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            vyuh.content.buildContent(context, emailPasswordContent),
            vyuh.content.buildContent(context, oauthContent),
          ],
        ),
      ),
    );
  }
}
