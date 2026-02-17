import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/app_constants.dart';
import '../models/note.dart';

/// Service for managing note persistence using SharedPreferences.
///
/// This service handles all CRUD operations for notes in local storage.
/// Uses lazy initialization to ensure SharedPreferences is initialized before use.
class NotesService {
  /// Private constructor to prevent instantiation
  NotesService._();

  static SharedPreferences? _prefsInstance;
  static Future<SharedPreferences>? _initializationFuture;

  /// Gets or initializes the SharedPreferences instance.
  ///
  /// Ensures that initialization happens only once, even if called multiple times.
  static Future<SharedPreferences> _getPrefs() async {
    if (_prefsInstance != null) {
      return _prefsInstance!;
    }

    _initializationFuture ??= SharedPreferences.getInstance();
    _prefsInstance = await _initializationFuture;
    return _prefsInstance!;
  }

  /// Initializes the NotesService with SharedPreferences instance.
  ///
  /// While optional (lazy initialization handles this), calling this early
  /// can improve first-use performance.
  static Future<void> initialize() async {
    await _getPrefs();
  }

  /// Retrieves all notes from local storage.
  ///
  /// Returns a list of notes sorted by update time (newest first).
  /// Throws [Exception] if notes cannot be retrieved.
  static Future<List<Note>> getNotes() async {
    try {
      final prefs = await _getPrefs();
      final notesJson = prefs.getStringList(AppConstants.notesStorageKey) ?? [];
      final notes = notesJson.map((noteJson) {
        final map = jsonDecode(noteJson) as Map<String, dynamic>;
        return Note.fromMap(map);
      }).toList();

      // Sort by update time (newest first)
      notes.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));

      return notes;
    } catch (e) {
      throw Exception('Failed to load notes: $e');
    }
  }

  /// Adds a new note to storage.
  ///
  /// Throws [Exception] if the note cannot be saved.
  static Future<void> addNote(Note note) async {
    try {
      final prefs = await _getPrefs();
      final notesJson = prefs.getStringList(AppConstants.notesStorageKey) ?? [];
      notesJson.add(jsonEncode(note.toMap()));
      await prefs.setStringList(AppConstants.notesStorageKey, notesJson);
    } catch (e) {
      throw Exception('Failed to add note: $e');
    }
  }

  /// Updates an existing note in storage.
  ///
  /// Returns true if the note was found and updated, false otherwise.
  /// Throws [Exception] if the note cannot be updated.
  static Future<bool> updateNote(Note note) async {
    try {
      final prefs = await _getPrefs();
      final notesJson = prefs.getStringList(AppConstants.notesStorageKey) ?? [];
      final index = _findNoteIndex(notesJson, note.id);

      if (index != -1) {
        notesJson[index] = jsonEncode(note.toMap());
        await prefs.setStringList(AppConstants.notesStorageKey, notesJson);
        return true;
      }
      return false;
    } catch (e) {
      throw Exception('Failed to update note: $e');
    }
  }

  /// Deletes a note from storage.
  ///
  /// Returns true if the note was found and deleted, false otherwise.
  /// Throws [Exception] if the note cannot be deleted.
  static Future<bool> deleteNote(String noteId) async {
    try {
      final prefs = await _getPrefs();
      final notesJson = prefs.getStringList(AppConstants.notesStorageKey) ?? [];
      final initialLength = notesJson.length;

      notesJson.removeWhere((noteJson) {
        final map = jsonDecode(noteJson) as Map<String, dynamic>;
        return map['id'] == noteId;
      });

      final wasDeleted = notesJson.length < initialLength;
      if (wasDeleted) {
        await prefs.setStringList(AppConstants.notesStorageKey, notesJson);
      }
      return wasDeleted;
    } catch (e) {
      throw Exception('Failed to delete note: $e');
    }
  }

  /// Clears all notes from storage.
  ///
  /// Use with caution as this operation cannot be undone.
  static Future<void> clearAllNotes() async {
    try {
      final prefs = await _getPrefs();
      await prefs.remove(AppConstants.notesStorageKey);
    } catch (e) {
      throw Exception('Failed to clear notes: $e');
    }
  }

  /// Helper method to find a note's index in the stored notes list.
  static int _findNoteIndex(List<String> notesJson, String noteId) {
    return notesJson.indexWhere((noteJson) {
      final map = jsonDecode(noteJson) as Map<String, dynamic>;
      return map['id'] == noteId;
    });
  }
}
