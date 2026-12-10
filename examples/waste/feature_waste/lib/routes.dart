import 'package:go_router/go_router.dart';

import 'layouts/scaffold_with_nested_navigation.dart';
import 'pages/admin_dashboard_page.dart';
import 'pages/analytics_dashboard_page.dart';
import 'pages/community_page.dart';
import 'pages/corporate_dashboard_page.dart';
import 'pages/educational_hub_page.dart';
import 'pages/infrastructure_map_page.dart';
import 'pages/login_page.dart';
import 'pages/my_pickups_page.dart';
import 'pages/onboarding_page.dart';
import 'pages/profile_page.dart';
import 'pages/recycling_guidelines_page.dart';
import 'pages/rewards_page.dart';
import 'pages/schedule_pickup_page.dart';
import 'pages/settings_page.dart';
import 'pages/waste_home_page.dart';
import 'pages/waste_scanner_page.dart';

final routes = [
  GoRoute(
    path: '/waste',
    redirect: (context, state) async {
      return state.uri.pathSegments.last == 'waste'
          ? '/waste/onboarding'
          : state.uri.toString();
    },
    routes: [
      GoRoute(
        path: 'onboarding',
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ScaffoldWithNestedNavigation(
            navigationShell: navigationShell,
          );
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: 'home',
                builder: (context, state) => const WasteHomePage(),
                routes: [
                  GoRoute(
                    path: 'schedule',
                    builder: (context, state) => const SchedulePickupPage(),
                  ),
                  GoRoute(
                    path: 'pickups',
                    builder: (context, state) => const MyPickupsPage(),
                  ),
                  GoRoute(
                    path: 'analytics',
                    builder: (context, state) => const AnalyticsDashboardPage(),
                  ),
                  GoRoute(
                    path: 'guidelines',
                    builder: (context, state) =>
                        const RecyclingGuidelinesPage(),
                  ),
                  GoRoute(
                    path: 'scanner',
                    builder: (context, state) => const WasteScannerPage(),
                  ),
                  GoRoute(
                    path: 'learn',
                    builder: (context, state) => const EducationalHubPage(),
                  ),
                  GoRoute(
                    path: 'community',
                    builder: (context, state) => const CommunityPage(),
                  ),
                  GoRoute(
                    path: 'rewards',
                    builder: (context, state) => const RewardsPage(),
                  ),
                  GoRoute(
                    path: 'infrastructure',
                    builder: (context, state) => const InfrastructureMapPage(),
                  ),
                  GoRoute(
                    path: 'corporate',
                    builder: (context, state) => const CorporateDashboardPage(),
                  ),
                  GoRoute(
                    path: 'admin',
                    builder: (context, state) => const AdminDashboardPage(),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: 'profile',
                builder: (context, state) => const ProfilePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: 'settings',
                builder: (context, state) => const SettingsPage(),
              ),
            ],
          ),
        ],
      ),
    ],
  ),
];
