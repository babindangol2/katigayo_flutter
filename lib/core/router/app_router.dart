import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:katigayo_flutter/features/add_account/domain/entity/add_account_arg.dart';
import 'package:katigayo_flutter/features/add_account/presentation/page/add_account_page.dart';
import 'package:katigayo_flutter/features/bottom_nav/presentation/page/bottom_nav_page.dart';
import 'package:logarte/logarte.dart';

import '../../features/transaction/presentation/page/transaction_page.dart';
import '../../features/transaction/domain/entity/transaction_arg.dart';
import '../../features/dashboard/domain/entity/dashboard_arg.dart';
import '../../features/dashboard/presentation/page/dashboard_page.dart';
import '../../features/login/presentation/page/login_page.dart';
import '../../features/login/domain/entity/login_arg.dart';
import '../../features/splash/domain/entity/splash_arg.dart';
import '../../features/splash/presentation/page/splash_page.dart';
import '../utils/logarte_util.dart';
import '../utils/utils.dart';
import 'app_routes.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();
final shellNavigatorKey = GlobalKey<NavigatorState>();

class AppRouter {
  GoRouter get router => _router;

  static final GoRouter _router = GoRouter(
    initialLocation: AppRoutes.initialPath,
    navigatorKey: rootNavigatorKey,
    observers: [LogarteNavigatorObserver(logarte)],
    routes: [
      GoRoute(
        name: AppRoutes.bottomNavRoute,
        path: AppRoutes.bottomNavPath,
        redirect: (context, state) {
          SUtils.logPrint('Route: ${state.uri}');
          return null;
        },
        pageBuilder: (context, state) {
          final query = state.uri.queryParameters;
          final arg = SplashArg.fromMap(query);

          return pageTransitionBuilder(state: state, child: BottomNavPage());
        },
      ),

      GoRoute(
        name: AppRoutes.splashRoute,
        path: AppRoutes.splashPath,
        redirect: (context, state) {
          SUtils.logPrint('Route: ${state.uri}');
          return null;
        },
        pageBuilder: (context, state) {
          final query = state.uri.queryParameters;
          final arg = SplashArg.fromMap(query);

          return pageTransitionBuilder(
            state: state,
            child: SplashPage(arg: arg),
          );
        },
      ),

      GoRoute(
        name: AppRoutes.loginRoute,
        path: AppRoutes.loginPath,
        redirect: (context, state) {
          SUtils.logPrint('Route: ${state.uri}');
          return null;
        },
        pageBuilder: (context, state) {
          final query = state.uri.queryParameters;
          final arg = LoginArg.fromMap(query);

          return pageTransitionBuilder(
            state: state,
            child: LoginPage(arg: arg),
          );
        },
      ),

      GoRoute(
        name: AppRoutes.dashboardRoute,
        path: AppRoutes.dashboardPath,
        redirect: (context, state) {
          SUtils.logPrint('Route: ${state.uri}');
          return null;
        },
        pageBuilder: (context, state) {
          final query = state.uri.queryParameters;
          final arg = DashboardArg.fromMap(query);

          return pageTransitionBuilder(
            state: state,
            child: DashboardPage(arg: arg),
          );
        },
      ),

      GoRoute(
        name: AppRoutes.transactionRoute,
        path: AppRoutes.transactionPath,
        redirect: (context, state) {
          SUtils.logPrint('Route: ${state.uri}');
          return null;
        },
        pageBuilder: (context, state) {
          final query = state.uri.queryParameters;
          final arg = TransactionArg.fromMap(query);

          return pageTransitionBuilder(
            state: state,
            child: TransactionPage(arg: arg),
          );
        },
      ),
      GoRoute(
        name: AppRoutes.addAccountRoute,
        path: AppRoutes.addAccountPath,
        redirect: (context, state) {
          SUtils.logPrint('Route: ${state.uri}');
          return null;
        },
        pageBuilder: (context, state) {
          final query = state.uri.queryParameters;
          final arg = AddAccountArg.fromMap(query);

          return pageTransitionBuilder(
            state: state,
            child: AddAccountPage(arg: arg),
          );
        },
      ),
    ],
  );

  static CustomTransitionPage<dynamic> pageTransitionBuilder({
    required Widget child,
    required GoRouterState state,
    bool isTransition = false,
  }) {
    return CustomTransitionPage(
      child: child,
      key: state.pageKey,
      name: state.name,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        // NOTE: You can customize your page transition animation here
        if (!isTransition) {
          return child;
        }
        final slideAnimation = Tween<Offset>(
          begin: const Offset(1.0, 0.0),
          end: Offset.zero,
        ).animate(animation);
        return SlideTransition(position: slideAnimation, child: child);
      },
    );
  }
}
