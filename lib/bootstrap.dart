import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:cosmara/app.dart';

/// Orchestrates the full startup sequence before the first frame is drawn.
///
/// Order matters — each step unblocks the next:
///   1. Bind Flutter engine
///   2. Lock orientation
///   3. Configure system UI chrome
///   4. Pre-load fonts (eliminates FOUT on first render)
///   5. Install error handlers
///   6. Mount ProviderScope + app tree
///
/// Separating this from main.dart means we can call bootstrap() in
/// integration tests with a different ProviderScope (overrides injected).
Future<void> bootstrap() async {
  // Catches errors that escape the Flutter framework itself (e.g. async
  // errors in platform channels). Zone must wrap the entire lifecycle.
  await runZonedGuarded(
    () async {
      // Must be called before any Flutter service is used.
      WidgetsFlutterBinding.ensureInitialized();

      // ── Orientation ────────────────────────────────────────────────────
      // Cosmara's hero layouts are portrait-first. Landscape unlocked in
      // a later phase once responsive breakpoints are defined.
      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);

      // ── System UI ──────────────────────────────────────────────────────
      // Cosmara is full-bleed — content renders behind the status bar and
      // nav bar. Both bars are transparent; icons are light (dark bg).
      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark, // iOS
          systemNavigationBarColor: Colors.transparent,
          systemNavigationBarIconBrightness: Brightness.light,
          systemNavigationBarDividerColor: Colors.transparent,
        ),
      );

      // ── Typography Pre-load ────────────────────────────────────────────
      // Downloads Space Grotesk (UI copy) and Space Mono (data readouts)
      // before the first frame. Without this, Flutter renders with the
      // fallback font for ~200ms, causing a jarring flash.
      await GoogleFonts.pendingFonts([
        GoogleFonts.spaceGrotesk(),
        GoogleFonts.spaceMono(),
      ]);

      // ── Error Handling ─────────────────────────────────────────────────
      // Framework-level Flutter errors (widget build errors, RenderObject
      // overflows). In debug mode, Flutter prints the red screen —
      // presentError preserves that behaviour while allowing us to hook in.
      FlutterError.onError = (final FlutterErrorDetails details) {
        FlutterError.presentError(details);
        // TODO(phase-6): forward to crash analytics (e.g. Sentry / Firebase)
      };

      runApp(
        // ProviderScope is the root of the Riverpod graph.
        // Placement here (outside CosmaraApp) means:
        //   - Providers survive hot-reload
        //   - Test harness can inject overrides before the widget tree builds
        //   - No provider is created before Flutter is fully initialised
        const ProviderScope(child: CosmaraApp()),
      );
    },
    // Catches errors thrown in async callbacks that are NOT in a Flutter
    // frame (e.g. Timer, Future.delayed, isolate messages).
    (final Object error, final StackTrace stack) {
      // TODO(phase-6): forward to crash analytics
      debugPrint('⚠️  Unhandled async error: $error\n$stack');
    },
  );
}
