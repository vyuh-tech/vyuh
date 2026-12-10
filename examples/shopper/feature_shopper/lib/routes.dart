import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'pages/brands_page.dart';
import 'pages/categories_page.dart';
import 'pages/collections_page.dart';
import 'pages/products_page.dart';
import 'pages/stores_page.dart';

final _categoriesNavigatorKey = GlobalKey<NavigatorState>();
final _collectionsNavigatorKey = GlobalKey<NavigatorState>();
final _productsNavigatorKey = GlobalKey<NavigatorState>();
final _storesNavigatorKey = GlobalKey<NavigatorState>();
final _brandsNavigatorKey = GlobalKey<NavigatorState>();

final routes = [
  GoRoute(
    path: '/shopper',
    redirect: (context, state) {
      final pathSegments = state.uri.pathSegments;
      final lastSegment = pathSegments.last;
      final tabNames = [
        'categories',
        'collections',
        'products',
        'stores',
        'brands',
      ];
      if (!tabNames.contains(lastSegment)) {
        return '/shopper/stores';
      }

      return state.uri.toString();
    },
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Shopper'),
            ),
            body: navigationShell,
            bottomNavigationBar: NavigationBar(
              selectedIndex: navigationShell.currentIndex,
              onDestinationSelected: navigationShell.goBranch,
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.category),
                  label: 'Categories',
                ),
                NavigationDestination(
                  icon: Icon(Icons.collections),
                  label: 'Collections',
                ),
                NavigationDestination(
                  icon: Icon(Icons.shopping_bag),
                  label: 'Products',
                ),
                NavigationDestination(
                  icon: Icon(Icons.store),
                  label: 'Stores',
                ),
                NavigationDestination(
                  icon: Icon(Icons.branding_watermark),
                  label: 'Brands',
                ),
              ],
            ),
          );
        },
        branches: [
          // Categories Branch
          StatefulShellBranch(
            navigatorKey: _categoriesNavigatorKey,
            routes: [
              GoRoute(
                path: 'categories',
                builder: (context, state) => CategoriesPage(),
                routes: [
                  GoRoute(
                    path: ':slug',
                    builder: (context, state) {
                      final slug = state.pathParameters['slug']!;
                      return CategoryPage(slug: slug);
                    },
                  ),
                ],
              ),
            ],
          ),

          // Collections Branch
          StatefulShellBranch(
            navigatorKey: _collectionsNavigatorKey,
            routes: [
              GoRoute(
                path: 'collections',
                builder: (context, state) => CollectionsPage(),
                routes: [
                  GoRoute(
                    path: ':slug',
                    builder: (context, state) {
                      final slug = state.pathParameters['slug']!;
                      return CollectionPage(slug: slug);
                    },
                  ),
                ],
              ),
            ],
          ),

          // Products Branch
          StatefulShellBranch(
            navigatorKey: _productsNavigatorKey,
            routes: [
              GoRoute(
                path: 'products',
                builder: (context, state) => ProductsPage(),
                routes: [
                  GoRoute(
                    path: ':slug',
                    builder: (context, state) {
                      final slug = state.pathParameters['slug']!;
                      return ProductPage(slug: slug);
                    },
                  ),
                ],
              ),
            ],
          ),

          // Stores Branch
          StatefulShellBranch(
            navigatorKey: _storesNavigatorKey,
            routes: [
              GoRoute(
                path: 'stores',
                builder: (context, state) => StoresPage(),
                routes: [
                  GoRoute(
                    path: ':slug',
                    builder: (context, state) {
                      final slug = state.pathParameters['slug']!;
                      return StorePage(slug: slug);
                    },
                  ),
                ],
              ),
            ],
          ),

          // Brands Branch
          StatefulShellBranch(
            navigatorKey: _brandsNavigatorKey,
            routes: [
              GoRoute(
                path: 'brands',
                builder: (context, state) => BrandsPage(),
                routes: [
                  GoRoute(
                    path: ':slug',
                    builder: (context, state) {
                      final slug = state.pathParameters['slug']!;
                      return BrandPage(slug: slug);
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
