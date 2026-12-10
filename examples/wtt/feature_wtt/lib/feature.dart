import 'package:feature_wtt/content/score.dart';
import 'package:flutter/material.dart';
import 'package:vyuh_core/vyuh_core.dart';
import 'package:vyuh_extension_content/vyuh_extension_content.dart';

import 'api/wtt_api.dart';
import 'content/coach.dart';
import 'content/match.dart';
import 'content/player.dart';
import 'content/team.dart';
import 'content/tournament.dart';
import 'content/umpire.dart';
import 'routes.dart';

final feature = FeatureDescriptor(
  name: 'wtt',
  title: 'Table Tennis',
  description: 'Table Tennis tournament management system',
  icon: Icons.sports_tennis,
  init: () async {
    // Register feature dependencies
    vyuh.di.register(WttApi(vyuh.content.provider));
  },
  extensions: [
    ContentExtensionDescriptor(contentBuilders: [
      Tournament.contentBuilder,
      Player.contentBuilder,
      Match.contentBuilder,
      Team.contentBuilder,
      Coach.contentBuilder,
      Umpire.contentBuilder,
      Score.contentBuilder,
    ]),
  ],
  routes: routes,
);
