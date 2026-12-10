import 'package:material_ui/material_ui.dart' hide Action;
import 'package:flutter_sanity_portable_text/flutter_sanity_portable_text.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';
import 'package:vyuh_feature_onboarding/vyuh_feature_onboarding.dart';
import 'package:vyuh_feature_system/vyuh_feature_system.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final content = OnboardingContent(
      doneAction: Action(
        configurations: [
          NavigationAction(
            url: '/waste/login',
            navigationType: NavigationType.go,
          ),
        ],
      ),
      steps: [
        OnboardingStep(
          title: 'Welcome to Waste Management',
          description: PortableTextContent(blocks: [
            TextBlockItem(
              children: [
                Span(
                  text:
                      'Manage your waste collection efficiently and responsibly.',
                  marks: [],
                ),
              ],
              style: 'normal',
            ),
          ]),
          icon: const Icon(
            Icons.delete_outline,
            size: 80,
            color: Colors.blue,
          ),
        ),
        OnboardingStep(
          title: 'Schedule Pickups',
          description: PortableTextContent(blocks: [
            TextBlockItem(
              children: [
                Span(
                  text: 'Schedule waste pickups at your convenience.',
                  marks: [],
                ),
              ],
              style: 'normal',
            ),
          ]),
          icon: const Icon(
            Icons.schedule,
            size: 80,
            color: Colors.green,
          ),
        ),
        OnboardingStep(
          title: 'Track Progress',
          description: PortableTextContent(blocks: [
            TextBlockItem(
              children: [
                Span(
                  text:
                      'Monitor your recycling efforts and environmental impact.',
                  marks: [],
                ),
              ],
              style: 'normal',
            ),
          ]),
          icon: const Icon(
            Icons.bar_chart,
            size: 80,
            color: Colors.purple,
          ),
        ),
        OnboardingStep(
          title: 'Stay Informed',
          description: PortableTextContent(blocks: [
            TextBlockItem(
              children: [
                Span(
                  text: 'Get recycling guidelines and best practices.',
                  marks: [],
                ),
              ],
              style: 'normal',
            ),
          ]),
          icon: const Icon(
            Icons.info_outline,
            size: 80,
            color: Colors.orange,
          ),
        ),
      ],
    );

    return Scaffold(body: vyuh.content.buildContent(context, content));
  }
}
