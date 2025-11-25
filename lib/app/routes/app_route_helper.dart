import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:news_app/core/utils/app_enums.dart';
import 'package:news_app/features/dashboard/screen/dashboard_screen.dart';
import 'package:news_app/features/dashboard/screen/detail_screen.dart';
import 'package:news_app/features/splash/splash_screen.dart';

final GlobalKey<NavigatorState> rootNavigatorKey = GlobalKey<NavigatorState>();

class AppRouteHelper {
  GoRouter get router => GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/',
    routes: [
      GoRoute(
        name: AppRouteName.splash.name,
        path: '/',
        builder: (context, state) => SplashScreen(),
      ),
      GoRoute(
        name: AppRouteName.dashboard.name,
        path: '/dashboard',
        pageBuilder: (BuildContext context, GoRouterState state) =>
            FadeTransitionPage(key: state.pageKey, child: DashboardScreen()),
      ),
      GoRoute(
        name: AppRouteName.detail.name,
        path: '/detail',
        pageBuilder: (BuildContext context, GoRouterState state) {
          final indexData = state.extra as int;
          return FadeTransitionPage(
            key: state.pageKey,
            child: DetailScreen(index: indexData),
          );
        },
      ),
    ],
  );
}

class FadeTransitionPage extends CustomTransitionPage<void> {
  FadeTransitionPage({required LocalKey super.key, required super.child})
    : super(
        transitionsBuilder:
            (
              BuildContext context,
              Animation<double> animation,
              Animation<double> secondaryAnimation,
              Widget child,
            ) => FadeTransition(
              opacity: animation.drive(_curveTween),
              child: child,
            ),
      );

  static final CurveTween _curveTween = CurveTween(curve: Curves.easeIn);
}
