import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../models/note.dart';
import '../utils/date_formatter.dart';

/// A card widget that displays a note in the list view.
class NoteCard extends StatelessWidget {
  /// The note to display
  final Note note;

  /// Callback when the card is tapped
  final VoidCallback onTap;

  /// Callback when the delete button is pressed
  final VoidCallback onDelete;

  const NoteCard({
    super.key,
    required this.note,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.all(AppConstants.defaultPadding),
        title: Text(
          note.title.isEmpty ? AppConstants.untitledNote : note.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppConstants.gapSmall),
            Text(
              note.content.isEmpty ? AppConstants.noContent : note.content,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: AppConstants.gapSmall),
            Text(
              DateFormatter.formatRelative(note.updatedAt),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        onTap: onTap,
        trailing: IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
