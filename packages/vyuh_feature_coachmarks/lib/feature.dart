import 'package:flutter/material.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import 'modifier/coachmark_container_modifier.dart';
import 'modifier/coachmark_modifier.dart';
import 'store/coachmark_store.dart';

final feature = FeatureDescriptor(
  name: 'coachmarks',
  title: 'Coach Marks',
  description: 'Add interactive coach marks to your app',
  icon: Icons.help_outline,
  init: () async {
    vyuh.di.register(CoachMarkStore());
  },
  routes: () => [],
  extensions: [
    ContentExtensionDescriptor(
      contentModifiers: [
        CoachMarkModifier.typeDescriptor,
        CoachMarkContainerModifier.typeDescriptor,
      ],
    ),
  ],
);
