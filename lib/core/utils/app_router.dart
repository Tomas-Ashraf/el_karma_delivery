// ignore_for_file: unused_field

import 'package:el_karma_delivery/features/current_orders_view/presentation/view/current_orders_view.dart';
import 'package:el_karma_delivery/features/dashboard_view/presentation/view/dashboard_view.dart';
import 'package:el_karma_delivery/features/finished_orders_view/presentation/view/finished_orders_view.dart';
import 'package:el_karma_delivery/features/inactive_account_view/presentation/view/inactive_account_view.dart';
import 'package:el_karma_delivery/features/login_view/presentation/view/login_view.dart';
import 'package:el_karma_delivery/features/orders_recording_view/presentation/view/orders_recording_view.dart';
import 'package:el_karma_delivery/features/reset_email_sent_view/presentation/view/reset_email_sent_view.dart';
import 'package:el_karma_delivery/features/reset_pass_view/presentation/view/reset_pass_view.dart';
import 'package:el_karma_delivery/features/settings_view/presentation/view/about_view.dart';
import 'package:el_karma_delivery/features/settings_view/presentation/view/settings_view.dart';
import 'package:el_karma_delivery/features/splash_view/presentation/views/splash_view.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static const kDashboardView = '/dashboardView';
  static const kLoginView = '/loginView';
  static const kResetPassView = '/resetPassView';
  static const kResetEmailSentView = '/resetEmailSentView';
  static const kInactiveAccountView = '/inactiveAccountView';
  static const kSettingsView = '/settingsView';
  static const kOrdersRecordingView = '/ordersRecordingView';
  static const kCurrentOrdersView = '/currentOrdersView';
  static const kFinishedOrdersView = '/finishedOrdersView';
  static const kAboutView = '/aboutView';

  static final router = GoRouter(
    routes: <RouteBase>[
      GoRoute(path: '/', builder: (context, state) => const SplashView()),
      GoRoute(
        path: kDashboardView,
        name: kDashboardView,
        builder: (context, state) => const HomeView(),
      ),
      GoRoute(
        path: kLoginView,
        name: kLoginView,
        builder: (context, state) => const LoginView(),
      ),
      GoRoute(
        path: kResetPassView,
        name: kResetPassView,
        builder: (context, state) => const ForgotPasswordView(),
      ),
      GoRoute(
        path: kResetEmailSentView,
        name: kResetEmailSentView,
        builder: (context, state) =>
            ResetEmailSentView(email: state.extra as String? ?? ''),
      ),
      GoRoute(
        path: kInactiveAccountView,
        name: kInactiveAccountView,
        builder: (context, state) => InactiveAccountView(),
      ),
      GoRoute(
        path: kSettingsView,
        name: kSettingsView,
        builder: (context, state) => const SettingsView(),
      ),

      GoRoute(
        path: kOrdersRecordingView,
        name: kOrdersRecordingView,
        builder: (context, state) => const OrdersRecordingView(),
      ),

      GoRoute(
        path: kCurrentOrdersView,
        name: kCurrentOrdersView,
        builder: (context, state) => const CurrentOrdersView(),
      ),
      GoRoute(
        path: kFinishedOrdersView,
        name: kFinishedOrdersView,
        builder: (context, state) => const FinishedOrdersView(),
      ),

      GoRoute(
        path: kAboutView,
        name: kAboutView,
        builder: (context, state) => const AboutView(),
      ),
    ],
  );
}
