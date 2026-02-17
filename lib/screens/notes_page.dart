import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../models/note.dart';
import '../services/notes_service.dart';
import '../widgets/delete_confirmation_dialog.dart';
import '../widgets/empty_state_widget.dart';
import '../widgets/note_card.dart';
import 'edit_note_page.dart';

/// Main screen displaying the list of notes.
///
/// This screen shows all saved notes and provides options to create,
/// edit, and delete notes. Also includes a theme toggle button on the AppBar.
class NotesPage extends StatefulWidget {
  /// Callback function called when the user toggles the theme.
  final Function(ThemeMode) onThemeToggle;

  const NotesPage({super.key, required this.onThemeToggle});

  @override
  State<NotesPage> createState() => _NotesPageState();
}

class _NotesPageState extends State<NotesPage> {
  late Future<List<Note>> _notesFuture;

  @override
  void initState() {
    super.initState();
    _refreshNotes();
  }

  /// Refreshes the list of notes from storage.
  void _refreshNotes() {
    setState(() {
      _notesFuture = NotesService.getNotes();
    });
  }

  /// Handles note deletion with confirmation.
  Future<void> _handleDeleteNote(BuildContext context, Note note) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => const DeleteConfirmationDialog(),
    );

    if (confirmed == true && mounted) {
      try {
        await NotesService.deleteNote(note.id);
        _refreshNotes();

        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('Note deleted')));
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('${AppConstants.savingError}$e')),
          );
        }
      }
    }
  }

  /// Navigates to the edit note page and refreshes on return.
  Future<void> _navigateToEditNote(Note? note) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (context) => EditNotePage(note: note)),
    );

    if (result == true) {
      _refreshNotes();
    }
  }

  /// Handles theme toggle by getting current brightness and toggling accordingly.
  void _handleThemeToggle() {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final newThemeMode = isDarkMode ? ThemeMode.light : ThemeMode.dark;
    widget.onThemeToggle(newThemeMode);
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appTitle),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppConstants.defaultPadding),
            child: Center(
              child: Tooltip(
                message: isDarkMode ? 'Light Mode' : 'Dark Mode',
                child: IconButton(
                  icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
                  onPressed: _handleThemeToggle,
                ),
              ),
            ),
          ),
        ],
      ),
      body: FutureBuilder<List<Note>>(
        future: _notesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('${AppConstants.genericError}${snapshot.error}'),
            );
          }

          final notes = snapshot.data ?? [];

          if (notes.isEmpty) {
            return const EmptyStateWidget();
          }

          return ListView.builder(
            itemCount: notes.length,
            padding: const EdgeInsets.all(AppConstants.gapSmall),
            itemBuilder: (context, index) {
              final note = notes[index];
              return NoteCard(
                note: note,
                onTap: () => _navigateToEditNote(note),
                onDelete: () => _handleDeleteNote(context, note),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToEditNote(null),
        child: const Icon(Icons.add),
      ),
    );
  }
}
