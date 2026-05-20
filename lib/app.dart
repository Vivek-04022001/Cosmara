import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:cosmara/core/router/app_router.dart';
import 'package:go_router/go_router.dart';

/// Root of the widget tree.
///
/// Responsibilities (and only these):
///   - Provide MaterialApp.router configuration
///   - Watch the router provider
///   - Apply the top-level theme (full CosmicTheme arrives in Phase 2)
///
/// CosmaraApp is a [ConsumerWidget] — NOT a [StatefulWidget] — because
/// all state lives in Riverpod. The router itself is a provider so it
/// can be overridden in tests and react to auth state in later phases.
class CosmaraApp extends ConsumerWidget {
  const CosmaraApp({super.key});

  @override
  Widget build(final BuildContext context, final WidgetRef ref) {
    // ref.watch inside build() is correct — updates the widget when the
    // router provider changes (e.g. auth state triggers route redirect).
    final GoRouter router = ref.watch(appRouterProvider);

    return MaterialApp.router(
      title: 'Cosmara',
      debugShowCheckedModeBanner: false,

      // ── Router ─────────────────────────────────────────────────────────
      routerConfig: router,

      // ── Theme ──────────────────────────────────────────────────────────
      // Phase 1 uses a seed-generated dark theme as a placeholder.
      // Phase 2 replaces this entirely with CosmicTheme (3-tier token system).
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(
            0xFF7B2FBE,
          ), // nebulaPrimary primitive (preview)
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        // TODO(phase-2): Replace with context.cosmic token extension
      ),

      // Force dark theme — Cosmara is dark-only. Light mode is out of scope.
      themeMode: ThemeMode.dark,
    );
  }
}
