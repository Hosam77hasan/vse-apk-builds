/// The ONE home for every secret, key, URL, endpoint and token the app needs.
///
/// The VSE agent generates the app code against these constants, so the
/// project compiles and runs 100% while you fill the real values later from
/// your own consoles (Firebase, Supabase, a payment gateway, a REST API, ...).
/// Replace each 'YOUR_...' with the real value — nothing else needs to
/// change, and every network call is guarded to show a friendly
/// "not configured" state instead of crashing while a key is still missing.
class AppConfig {
  AppConfig._();

  // ── Network / REST API ────────────────────────────────────────────
  static const String apiBaseUrl = 'YOUR_API_BASE_URL';
  static const String apiKey = 'YOUR_API_KEY';

  // ── Firebase ──────────────────────────────────────────────────────
  static const String firebaseApiKey = 'YOUR_FIREBASE_API_KEY';
  static const String firebaseAuthDomain = 'YOUR_FIREBASE_AUTH_DOMAIN';
  static const String firebaseProjectId = 'YOUR_FIREBASE_PROJECT_ID';
  static const String firebaseStorageBucket = 'YOUR_FIREBASE_STORAGE_BUCKET';
  static const String firebaseMessagingSenderId = 'YOUR_FIREBASE_SENDER_ID';
  static const String firebaseAppId = 'YOUR_FIREBASE_APP_ID';

  // ── Supabase ──────────────────────────────────────────────────────
  static const String supabaseUrl = 'YOUR_SUPABASE_URL';
  static const String supabaseAnonKey = 'YOUR_SUPABASE_ANON_KEY';

  // ── Payments ──────────────────────────────────────────────────────
  static const String paymentPublicKey = 'YOUR_PAYMENT_PUBLIC_KEY';
  static const String paymentSecretKey = 'YOUR_PAYMENT_SECRET_KEY';

  /// True once [value] holds a real value (the user replaced the placeholder).
  static bool isConfigured(String value) =>
      value.isNotEmpty && !value.startsWith('YOUR_');
}
