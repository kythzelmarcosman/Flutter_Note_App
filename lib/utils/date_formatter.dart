/// Utility class for formatting dates in a user-friendly way.
class DateFormatter {
  /// Prevent instantiation
  DateFormatter._();

  /// Formats a date into a relative time string (e.g., "5m ago", "2h ago").
  ///
  /// Returns different formats based on how long ago the date was.
  static String formatRelative(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inMinutes < 1) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
    }
  }

  /// Formats a date in a more readable format (e.g., "Jan 15, 2024").
  static String formatReadable(DateTime dateTime) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[dateTime.month - 1]} ${dateTime.day}, ${dateTime.year}';
  }

  /// Formats a date with time (e.g., "Jan 15, 2024 - 10:30 AM").
  static String formatWithTime(DateTime dateTime) {
    final readable = formatReadable(dateTime);
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$readable - $hour:$minute';
  }
}
