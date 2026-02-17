import 'package:flutter/material.dart';
import '../constants/app_constants.dart';

/// Widget that displays an empty state when no notes exist.
class EmptyStateWidget extends StatelessWidget {
  const EmptyStateWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.note_outlined,
            size: AppConstants.emptyStateIconSize,
            color: Colors.grey[400],
          ),
          const SizedBox(height: AppConstants.gapMedium),
          Text(
            AppConstants.noNotesTitle,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(color: Colors.grey[600]),
          ),
          const SizedBox(height: AppConstants.gapSmall),
          Text(
            AppConstants.noNotesSubtitle,
            style: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(color: Colors.grey[500]),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
