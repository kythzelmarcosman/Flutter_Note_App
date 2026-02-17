import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../models/note.dart';
import '../services/notes_service.dart';

/// Screen for creating and editing notes.
///
/// If [note] is null, this screen is for creating a new note.
/// If [note] is provided, this screen is for editing an existing note.
class EditNotePage extends StatefulWidget {
  /// The note to edit, or null if creating a new note
  final Note? note;

  const EditNotePage({super.key, this.note});

  @override
  State<EditNotePage> createState() => _EditNotePageState();
}

class _EditNotePageState extends State<EditNotePage> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  bool _hasContent = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.note?.title ?? '');
    _contentController = TextEditingController(
      text: widget.note?.content ?? '',
    );

    // Initialize hasContent based on existing note
    _updateHasContent();

    // Add listeners to update hasContent when text changes
    _titleController.addListener(_updateHasContent);
    _contentController.addListener(_updateHasContent);
  }

  /// Updates the hasContent state based on current text content.
  void _updateHasContent() {
    setState(() {
      _hasContent =
          _titleController.text.isNotEmpty ||
          _contentController.text.isNotEmpty;
    });
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  /// Validates and saves the note.
  ///
  /// If the note is empty (no title and no content), it will not be saved.
  /// Returns true if the note was saved, false otherwise.
  Future<bool> _saveNote() async {
    // Validate input - don't save empty notes
    if (_titleController.text.isEmpty && _contentController.text.isEmpty) {
      return false;
    }

    try {
      if (widget.note == null) {
        // Create new note
        final newNote = Note(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          title: _titleController.text.trim(),
          content: _contentController.text.trim(),
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        await NotesService.addNote(newNote);
      } else {
        // Update existing note
        final updatedNote = widget.note!.copyWith(
          title: _titleController.text.trim(),
          content: _contentController.text.trim(),
          updatedAt: DateTime.now(),
        );
        await NotesService.updateNote(updatedNote);
      }

      if (mounted) {
        Navigator.pop(context, true);
      }
      return true;
    } catch (e) {
      if (mounted) {
        _showErrorSnackBar('${AppConstants.savingError}$e');
      }
      return false;
    }
  }

  /// Shows an error snackbar with the given message.
  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  /// Checks if any changes have been made.
  bool _hasChanges() {
    if (widget.note == null) {
      return _titleController.text.isNotEmpty ||
          _contentController.text.isNotEmpty;
    }
    return _titleController.text != widget.note!.title ||
        _contentController.text != widget.note!.content;
  }

  /// Handles the back button press by auto-saving if there are changes.
  Future<bool> _onWillPop() async {
    if (!_hasChanges()) {
      return true;
    }

    // Auto-save the note
    await _saveNote();
    return true;
  }

  @override
  Widget build(BuildContext context) {
    final isCreating = widget.note == null;
    final pageTitle = isCreating
        ? AppConstants.newNotePage
        : AppConstants.editNotePage;

    return WillPopScope(
      onWillPop: _onWillPop,
      child: Scaffold(
        appBar: AppBar(
          title: Text(pageTitle),
          actions: [
            IconButton(
              icon: Icon(Icons.check, color: _hasContent ? null : Colors.grey),
              onPressed: _hasContent
                  ? () async {
                      await _saveNote();
                    }
                  : null,
            ),
          ],
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: Column(
            children: [
              _buildTitleField(),
              const SizedBox(height: AppConstants.gapMedium),
              _buildContentField(),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds the title input field.
  Widget _buildTitleField() {
    return TextField(
      controller: _titleController,
      decoration: InputDecoration(
        hintText: AppConstants.titleHint,
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      ),
      style: Theme.of(context).textTheme.headlineSmall,
      maxLines: null,
    );
  }

  /// Builds the content input field.
  Widget _buildContentField() {
    return TextField(
      controller: _contentController,
      decoration: InputDecoration(
        hintText: AppConstants.contentHint,
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      ),
      maxLines: null,
      minLines: AppConstants.minNoteContentLines.toInt(),
    );
  }
}
