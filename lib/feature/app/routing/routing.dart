import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:weather1/feature/app/routing/routing_path.dart';



import '../../charts_page/charts_page.dart';
import '../../detail_weather_page/data/ui/page/detail_weather_page.dart';
import '../../home_page/ui/page/home_page.dart';
import '../../init_page/init_page.dart';
import '../../profile_page/profile_page.dart';
import 'custom_navigation_bar.dart';

final GlobalKey<NavigatorState> _homePageKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _detailWeatherPageKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _chartsPageKey = GlobalKey<NavigatorState>();
final GlobalKey<NavigatorState> _profilePageKey = GlobalKey<NavigatorState>();

final List<StatefulShellBranch> _bottomNavBranches = <StatefulShellBranch>[
  StatefulShellBranch(
    navigatorKey: _homePageKey,
    restorationScopeId: 'homePage',
    routes: [
      GoRoute(
        path: RoutePath.homePage,
        builder: (context, state) => HomePage(),
      ),
    ],
  ),
  StatefulShellBranch(
    navigatorKey: _detailWeatherPageKey,
    restorationScopeId: 'detailWeatherPageKey',
    routes: [
      GoRoute(
        path: RoutePath.detailWeatherPage,
        builder: (context, state) => DetailWeatherPage(),
      ),
    ],
  ),
  StatefulShellBranch(
    navigatorKey: _chartsPageKey,
    restorationScopeId: 'chartsPage',
    routes: [
      GoRoute(
        path: RoutePath.chartsPage,
        builder: (context, state) => ChartsPage(),
      ),
    ],
  ),
  StatefulShellBranch(
    navigatorKey: _profilePageKey,
    restorationScopeId: 'profilePage',
    routes: [
      GoRoute(
        path: RoutePath.profilePage,
        builder: (context, state) => ProfilePage(),
      ),
    ],
  ),
];

class RoutesInit {
  factory RoutesInit() {
    return _instance ??= RoutesInit._();
  }

  RoutesInit._();

  static RoutesInit? _instance;
  final GoRouter router = GoRouter(
    initialLocation: RoutePath.initPath,
    routes: [
      GoRoute(
        path: RoutePath.initPath,
        builder: (context, state) => InitPage(),
      ),
      StatefulShellRoute.indexedStack(
        restorationScopeId: 'shell_route',
        builder: (context, state, child) {
          return CustomNavigationBar(index: child.currentIndex, child: child);
        },
        branches: _bottomNavBranches,
      ),
    ],
  );
}
