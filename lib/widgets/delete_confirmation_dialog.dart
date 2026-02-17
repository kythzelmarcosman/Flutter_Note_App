import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

/// Dialog for confirming note deletion.
///
/// Returns true if the user confirms deletion, false otherwise.
class DeleteConfirmationDialog extends StatelessWidget {
  const DeleteConfirmationDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text(AppConstants.deleteConfirmTitle),
      content: const Text(AppConstants.deleteConfirmMessage),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text(AppConstants.cancelButton),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context, true),
          child: const Text(
            AppConstants.deleteButton,
            style: TextStyle(color: Colors.red),
          ),
        ),
      ],
    );
  }
}
