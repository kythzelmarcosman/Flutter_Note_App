import 'package:flutter/material.dart';
import 'config/app_theme.dart';
import 'constants/app_constants.dart';
import 'screens/notes_page.dart';
import 'services/notes_service.dart';
import 'services/theme_service.dart';

void main() async {
  // Ensure Flutter bindings are initialized
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize the NotesService before running the app
  await NotesService.initialize();

  runApp(const MyApp());
}

/// Root widget of the application.
///
/// Manages theme state and provides theme switching functionality.
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late Future<ThemeMode> _themeModeFuture;

  @override
  void initState() {
    super.initState();
    _themeModeFuture = ThemeService.getSavedThemeMode();
  }

  /// Handles theme mode toggle.
  void _onThemeToggle(ThemeMode newThemeMode) {
    setState(() {
      _themeModeFuture = Future.value(newThemeMode);
    });
    ThemeService.setThemeMode(newThemeMode);
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ThemeMode>(
      future: _themeModeFuture,
      builder: (context, snapshot) {
        final themeMode = snapshot.data ?? ThemeMode.system;

        return MaterialApp(
          title: AppConstants.appName,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeMode,
          debugShowCheckedModeBanner: false,
          home: NotesPage(onThemeToggle: _onThemeToggle),
        );
      },
    );
  }
}
