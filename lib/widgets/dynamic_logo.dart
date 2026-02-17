import 'package:flutter/material.dart';

/// A dynamic logo widget that displays different icons based on the app theme.
///
/// Shows the light icon in light mode and dark icon in dark mode.
class DynamicLogo extends StatelessWidget {
  /// Size of the logo
  final double size;

  const DynamicLogo({super.key, this.size = 32});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Image.asset(
      isDarkMode ? 'assets/Darkicon.png' : 'assets/Lighticon.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return Icon(Icons.image_not_supported, size: size, color: Colors.grey);
      },
    );
  }
}
