import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:cosmara/core/router/app_routes.dart';

// build_runner generates `app_router.g.dart` from the @riverpod annotation.
// Run: dart run build_runner watch -d
// Never hand-edit the generated file.
part 'app_router.g.dart';

/// Provides the app's [GoRouter] instance as a Riverpod-managed singleton.
///
/// Why a provider instead of a global constant?
///   - Testable: inject a test router with overrides in widget tests
///   - Reactive: later phases add a `redirect` callback that watches
///     an authStateProvider — impossible with a plain global
///   - Lifecycle: Riverpod disposes the router when the scope is destroyed
///
/// The `keepAlive: true` is intentional — the router must survive for the
/// entire app lifetime. Without it, GoRouter would be recreated on every
/// ref.invalidate(), dropping navigation history.
@Riverpod(keepAlive: true)
GoRouter appRouter(final Ref ref) {
  return GoRouter(
    initialLocation: AppRoutes.splash,

    // Prints route transitions to the debug console.
    // TODO(phase-6): Wrap in kDebugMode guard.
    debugLogDiagnostics: true,

    // TODO(phase-3): Add redirect callback watching authStateProvider
    // TODO(phase-3): Add observers list for analytics page tracking
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        name: 'splash',
        builder: (final BuildContext context, final GoRouterState state) {
          // Phase 3: replace with SplashScreen (animated logo → dashboard)
          return const _PlaceholderScreen(label: 'Cosmara — Splash');
        },
      ),
      GoRoute(
        path: AppRoutes.dashboard,
        name: 'dashboard',
        builder: (final BuildContext context, final GoRouterState state) {
          // Phase 3: replace with DashboardScreen (feature card grid)
          return const _PlaceholderScreen(label: 'Cosmara — Dashboard');
        },
      ),
      GoRoute(
        path: AppRoutes.apod,
        name: 'apod',
        builder: (final BuildContext context, final GoRouterState state) {
          // Phase 4: replace with ApodScreen
          return const _PlaceholderScreen(label: 'APOD');
        },
      ),
      GoRoute(
        path: AppRoutes.marsRover,
        name: 'marsRover',
        builder: (final BuildContext context, final GoRouterState state) {
          // Phase 4: replace with MarsRoverScreen
          return const _PlaceholderScreen(label: 'Mars Rover');
        },
      ),
      GoRoute(
        path: AppRoutes.nearEarthObjects,
        name: 'nearEarthObjects',
        builder: (final BuildContext context, final GoRouterState state) {
          // Phase 5: replace with NeoScreen
          return const _PlaceholderScreen(label: 'Near-Earth Objects');
        },
      ),
      GoRoute(
        path: AppRoutes.epicEarth,
        name: 'epicEarth',
        builder: (final BuildContext context, final GoRouterState state) {
          // Phase 5: replace with EpicEarthScreen
          return const _PlaceholderScreen(label: 'EPIC Earth');
        },
      ),
      GoRoute(
        path: AppRoutes.issTracker,
        name: 'issTracker',
        builder: (final BuildContext context, final GoRouterState state) {
          // Phase 5: replace with IssTrackerScreen
          return const _PlaceholderScreen(label: 'ISS Tracker');
        },
      ),
    ],

    // Shown when GoRouter cannot match a path. In production this is
    // replaced by a branded 404 screen (Phase 3).
    errorBuilder: (final BuildContext context, final GoRouterState state) {
      return _PlaceholderScreen(label: '404 — Route not found\n${state.uri}');
    },
  );
}

/// Temporary black-screen stub used until real screens are built.
///
/// Rules:
///   - Do NOT style this widget (it ships deleted in Phase 3)
///   - Do NOT add navigation to this widget
///   - It exists only so the app compiles and runs between phases
class _PlaceholderScreen extends StatelessWidget {
  const _PlaceholderScreen({required this.label});

  final String label;

  @override
  Widget build(final BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white38,
            fontSize: 14,
            letterSpacing: 1.2,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
