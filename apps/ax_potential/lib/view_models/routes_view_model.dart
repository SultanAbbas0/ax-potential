import 'package:ax_potential/screens/bottom_navigation_bar_screen.dart';
import 'package:ax_potential/screens/explore_plans_screen.dart';
import 'package:ax_potential/screens/login_screen.dart';
import 'package:ax_potential/screens/plan_not_found_screen.dart';
import 'package:ax_potential/screens/plan_screen.dart';
import 'package:ax_potential/screens/plans_screen.dart';
import 'package:ax_potential/screens/scanner_screen.dart';
import 'package:ax_potential/screens/user_qrcode_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:go_router/go_router.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'routes_view_model.freezed.dart';

@freezed
class RoutesViewModel with _$RoutesViewModel {
  static final router = GoRouter(
    routes: [
      GoRoute(
        path: '/Login',
        builder: (context, state) => const LoginScreen(),
        parentNavigatorKey: _rootNavigatorKey,
      ),
      ShellRoute(
        builder: (context, state, child) {
          return BottomNavigationBarScreen(child: child);
        },
        routes: [
          GoRoute(
            path: '/Dashboard',
            builder: (context, state) => Container(),
          ),
          GoRoute(path: '/Tasks', builder: (context, state) => Container()),
          GoRoute(
            path: '/Schedule',
            builder: (context, state) => Container(),
          ),
          GoRoute(
            path: '/Plans',
            builder: (context, state) => const PlansScreen(),
          ),
          GoRoute(path: '/Settings', builder: (context, state) => Container()),
        ],
        navigatorKey: _shellNavigatorKey,
      ),
      GoRoute(
        path: '/Explore',
        builder: (context, state) => const ExplorePlansScreen(),
        parentNavigatorKey: _rootNavigatorKey,
      ),
      GoRoute(
        path: '/Plan',
        builder: (context, state) => const PlanScreen(),
      ),
      GoRoute(
        path: '/PlanNotFound',
        builder: (context, state) => const PlanNotFoundScreen(),
      ),
      GoRoute(
        path: '/Scanner',
        builder: (context, state) => const ScannerScreen(),
      ),
      GoRoute(
        path: '/UserQRcode',
        builder: (context, state) => const UserQRcodeScreen(),
      ),
    ],
    redirect: (context, state) {
      final loggedIn = Supabase.instance.client.auth.currentSession != null;
      final loggingIn = state.subloc == '/Login';
      if (!loggedIn && !loggingIn) return '/Login';
      if (loggedIn && loggingIn) return '/Plans';
      return null;
    },
    initialLocation: '/Plans',
    navigatorKey: _rootNavigatorKey,
  );
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();
  const factory RoutesViewModel() = _RoutesViewModel;
}
