/// Application-wide constants and string literals
class AppConstants {
  // Prevent instantiation
  AppConstants._();

  // App info
  static const String appName = 'Notes App';
  static const String appTitle = 'My Notes';

  // SharedPreferences keys
  static const String notesStorageKey = 'notes';

  // UI strings
  static const String noNotesTitle = 'No notes yet';
  static const String noNotesSubtitle =
      'Tap the + button to create your first note';
  static const String untitledNote = 'Untitled';
  static const String noContent = 'No content';
  static const String newNotePage = 'New Note';
  static const String editNotePage = 'Edit Note';
  static const String saveButton = 'Save';
  static const String deleteButton = 'Delete';
  static const String cancelButton = 'Cancel';
  static const String titleHint = 'Note Title';
  static const String contentHint = 'Start typing...';

  // Dialog messages
  static const String deleteConfirmTitle = 'Delete Note';
  static const String deleteConfirmMessage =
      'Are you sure you want to delete this note?';
  static const String emptyNoteError = 'Please enter a title or content';
  static const String savingError = 'Error saving note: ';
  static const String genericError = 'Error: ';

  // UI dimensions
  static const double defaultPadding = 16.0;
  static const double defaultBorderRadius = 12.0;
  static const double emptyStateIconSize = 64.0;
  static const double minNoteContentLines = 10;
  static const double contentPadding = 16.0;
  static const double cardUndoSpeed = 1.5;

  // Common gap sizes
  static const double gapSmall = 8.0;
  static const double gapMedium = 16.0;
  static const double gapLarge = 24.0;

  // Loading indicator
  static const double loadingIndicatorSize = 24.0;
  static const double loadingStrokeWidth = 2.0;
}
