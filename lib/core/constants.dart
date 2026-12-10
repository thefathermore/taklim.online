/// Central application constants.
///
/// Working app name and Gemini model identifier live in ONE place so they can
/// be updated cleanly without hunting across the codebase.
class AppConstants {
  AppConstants._();

  /// Working display name of the app.
  static const String appName = 'Tiny Streak';

  /// Latest Flash-class Gemini model for plain REST generateContent calls.
  static const String geminiModel = 'gemini-3.8-flash';

  /// Base URL for Gemini REST API v1beta.
  static const String geminiApiBaseUrl =
      'https://generativelanguage.googleapis.com/v1beta';

  /// Hard chunk duration limit (15:00).
  static const int maxChunkSec = 900;

  /// Preferred chunk duration window (8:00 - 14:00).
  static const int preferredMinChunkSec = 480;
  static const int preferredMaxChunkSec = 840;

  /// Minimum chunk duration except the final chunk of a video (2:00).
  static const int minChunkSec = 120;

  /// Videos longer than 90 minutes are processed in 45-minute windows.
  static const int longVideoThresholdSec = 5400;
  static const int ingestionWindowSec = 2700;

  /// Fixed fallback slice length (12:00) if AI chunking fails twice.
  static const int fallbackSliceSec = 720;

  /// Target number of upcoming lesson days to prepare ahead.
  static const int lookaheadLessonDays = 14;

  /// Free-tier YouTube video processing limit per day (~8 hours).
  static const int maxDailyFreeVideoSeconds = 28800;

  /// Default schedule settings: 04:30 - 07:00, 30m reminder, Sat quiz, Sun rest.
  static const int defaultWindowStartMin = 4 * 60 + 30;
  static const int defaultWindowEndMin = 7 * 60;
  static const int defaultReminderLeadMin = 30;
  static const int defaultQuizWeekday = DateTime.saturday; // 6
  static const int defaultHolidayWeekday = DateTime.sunday; // 7
  static const int minWindowDurationMin = 30;

  /// Default weekly quiz question count (allowed range: 4..6).
  static const int defaultWeeklyQuizCount = 5;

  /// Interval in seconds for persisting playback position.
  static const int positionSaveIntervalSec = 5;

  /// Google AI Studio link for obtaining a free Gemini API key.
  static const String geminiApiKeyHelpUrl =
      'https://aistudio.google.com/apikey';
}
