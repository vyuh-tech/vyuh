import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'pages/coach_details_page.dart';
import 'pages/coaches_page.dart';
import 'pages/match_details_page.dart';
import 'pages/matches_page.dart';
import 'pages/player_details_page.dart';
import 'pages/players_page.dart';
import 'pages/tournament_details_page.dart';
import 'pages/tournaments_page.dart';
import 'pages/umpire_details_page.dart';
import 'pages/umpires_page.dart';

final _tournamentsNavigatorKey = GlobalKey<NavigatorState>();
final _matchesNavigatorKey = GlobalKey<NavigatorState>();
final _playersNavigatorKey = GlobalKey<NavigatorState>();
final _coachesNavigatorKey = GlobalKey<NavigatorState>();
final _umpiresNavigatorKey = GlobalKey<NavigatorState>();

Future<List<RouteBase>> routes() async {
  return [
    GoRoute(
      path: '/wtt',
      redirect: (context, state) {
        final pathSegments = state.uri.pathSegments;
        final lastSegment = pathSegments.last;
        final secondLastSegment = pathSegments.length > 1
            ? pathSegments.elementAtOrNull(pathSegments.length - 2)
            : null;

        final tabNames = [
          'tournaments',
          'matches',
          'players',
        ];
        if (!tabNames.contains(lastSegment) &&
            !tabNames.contains(secondLastSegment)) {
          return '/wtt/tournaments';
        }

        return state.uri.toString();
      },
      routes: [
        StatefulShellRoute.indexedStack(
          builder: (context, state, navigationShell) {
            return Scaffold(
              body: navigationShell,
              bottomNavigationBar: NavigationBar(
                selectedIndex: navigationShell.currentIndex,
                onDestinationSelected: (index) => navigationShell.goBranch(
                    index,
                    initialLocation: index == navigationShell.currentIndex),
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.emoji_events_outlined),
                    selectedIcon: Icon(Icons.emoji_events),
                    label: 'Tournaments',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.sports_tennis_outlined),
                    selectedIcon: Icon(Icons.sports_tennis),
                    label: 'Matches',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.person_outlined),
                    selectedIcon: Icon(Icons.person),
                    label: 'Players',
                  ),
                ],
              ),
            );
          },
          branches: [
            StatefulShellBranch(
              navigatorKey: _tournamentsNavigatorKey,
              routes: [
                GoRoute(
                  path: 'tournaments',
                  builder: (context, state) => const TournamentsPage(),
                  routes: [
                    GoRoute(
                      path: ':id',
                      builder: (context, state) {
                        final id = state.pathParameters['id']!;
                        return TournamentDetailsPage(id: id);
                      },
                    ),
                  ],
                ),
              ],
            ),
            StatefulShellBranch(
              navigatorKey: _matchesNavigatorKey,
              routes: [
                GoRoute(
                  path: 'matches',
                  builder: (context, state) => const MatchesPage(),
                  routes: [
                    GoRoute(
                      path: ':id',
                      builder: (context, state) {
                        final id = state.pathParameters['id']!;
                        return MatchDetailsPage(id: id);
                      },
                    ),
                  ],
                ),
              ],
            ),
            StatefulShellBranch(
              navigatorKey: _playersNavigatorKey,
              routes: [
                GoRoute(
                  path: 'players',
                  builder: (context, state) => const PlayersPage(),
                  routes: [
                    GoRoute(
                      path: ':id',
                      builder: (context, state) {
                        final id = state.pathParameters['id']!;
                        return PlayerDetailsPage(id: id);
                      },
                    ),
                  ],
                ),
              ],
            ),
            StatefulShellBranch(
              navigatorKey: _coachesNavigatorKey,
              routes: [
                GoRoute(
                  path: 'coaches',
                  builder: (context, state) => const CoachesPage(),
                  routes: [
                    GoRoute(
                      path: ':id',
                      builder: (context, state) {
                        final id = state.pathParameters['id']!;
                        return CoachDetailsPage(id: id);
                      },
                    ),
                  ],
                ),
              ],
            ),
            StatefulShellBranch(
              navigatorKey: _umpiresNavigatorKey,
              routes: [
                GoRoute(
                  path: 'umpires',
                  builder: (context, state) => const UmpiresPage(),
                  routes: [
                    GoRoute(
                      path: ':id',
                      builder: (context, state) {
                        final id = state.pathParameters['id']!;
                        return UmpireDetailsPage(id: id);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ];
}
