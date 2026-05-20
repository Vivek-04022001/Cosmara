/// Single source of truth for every route in Cosmara.
///
/// Rules (enforced by convention — add a lint in Phase 6):
///   - All path strings are kebab-case: `/mars-rover`
///   - Route name constants are camelCase: `marsRover`
///   - NEVER hardcode a path string outside this file
///   - Nested routes use sub-paths, not full absolute paths
///
/// `abstract final` prevents instantiation and subclassing — this class
/// is purely a namespace for compile-time constants.
abstract final class AppRoutes {
  // ── Root ───────────────────────────────────────────────────────────────
  /// Initial route. Hosts the animated splash → dashboard transition (Phase 3).
  static const String splash = '/';

  /// Main hub. Card grid of all NASA data features (Phase 3).
  static const String dashboard = '/dashboard';

  // ── Feature Routes ─────────────────────────────────────────────────────
  // Stubbed here so all navigation code is written once.
  // GoRoute builders wired up phase-by-phase as screens are built.

  /// NASA APOD — full-screen hero image viewer (Phase 4).
  static const String apod = '/apod';

  /// Mars Rover photo gallery — filterable by rover & sol (Phase 4).
  static const String marsRover = '/mars-rover';

  /// Near-Earth Objects — asteroid threat visualiser (Phase 5).
  static const String nearEarthObjects = '/near-earth-objects';

  /// EPIC Earth imagery — daily full-disc Earth photos (Phase 5).
  static const String epicEarth = '/epic-earth';

  /// ISS live position — real-time orbital tracker (Phase 5).
  static const String issTracker = '/iss-tracker';
}
