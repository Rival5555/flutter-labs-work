import 'package:flutter/material.dart';

void main() {
  runApp(const FlutterThemesApp());
}

class FlutterThemesApp extends StatefulWidget {
  const FlutterThemesApp({super.key});

  @override
  State<FlutterThemesApp> createState() => _FlutterThemesAppState();
}

class _FlutterThemesAppState extends State<FlutterThemesApp> {
  // Tracks whether the Dark Theme is currently active.
  bool isDarkMode = false;

  // Light Theme configuration using Material 3 standards.
  final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.indigo,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: const Color(0xFFF5F7FB),
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      backgroundColor: Colors.indigo,
      foregroundColor: Colors.white,
      elevation: 4,
      titleTextStyle: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.white,
        letterSpacing: 0.5,
      ),
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 4,
      shadowColor: Colors.indigo.withAlpha(50),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      margin: const EdgeInsets.symmetric(vertical: 12),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 3,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.indigo,
        side: const BorderSide(color: Colors.indigo, width: 1.5),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    textTheme: const TextTheme(
      headlineMedium: TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.bold,
        fontStyle: FontStyle.normal,
        color: Color(0xFF1A237E),
      ),
      titleMedium: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        fontStyle: FontStyle.italic,
        color: Color(0xFF3949AB),
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        fontStyle: FontStyle.normal,
        color: Color(0xFF263238),
        height: 1.5,
      ),
    ),
  );

  // Dark Theme configuration using Material 3 standards.
  final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.teal,
      brightness: Brightness.dark,
    ),
    scaffoldBackgroundColor: const Color(0xFF121212),
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      backgroundColor: Color(0xFF1F2937),
      foregroundColor: Colors.tealAccent,
      elevation: 6,
      titleTextStyle: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.tealAccent,
        letterSpacing: 0.5,
      ),
    ),
    cardTheme: CardThemeData(
      color: const Color(0xFF1E242B),
      elevation: 6,
      shadowColor: Colors.black87,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Colors.teal, width: 1),
      ),
      margin: const EdgeInsets.symmetric(vertical: 12),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.tealAccent,
        foregroundColor: Colors.black,
        elevation: 4,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.tealAccent,
        side: const BorderSide(color: Colors.tealAccent, width: 1.5),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    textTheme: const TextTheme(
      headlineMedium: TextStyle(
        fontSize: 26,
        fontWeight: FontWeight.bold,
        fontStyle: FontStyle.normal,
        color: Colors.tealAccent,
      ),
      titleMedium: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        fontStyle: FontStyle.italic,
        color: Color(0xFF80CBC4),
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        fontStyle: FontStyle.normal,
        color: Color(0xFFE0E0E0),
        height: 1.5,
      ),
    ),
  );

  void _toggleTheme() {
    setState(() {
      isDarkMode = !isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Themes',
      // Switch between Dark Theme and Light Theme using a ternary operator.
      theme: isDarkMode ? darkTheme : lightTheme,
      home: ThemesHomePage(
        isDarkMode: isDarkMode,
        onToggleTheme: _toggleTheme,
      ),
    );
  }
}

class ThemesHomePage extends StatelessWidget {
  const ThemesHomePage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  void _showFeedback(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Access the active theme's textTheme so all typography adapts automatically.
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Flutter Themes'),
        actions: [
          IconButton(
            tooltip: isDarkMode ? 'Switch to Light Theme' : 'Switch to Dark Theme',
            icon: Icon(
              isDarkMode ? Icons.toggle_on : Icons.toggle_off,
              size: 32,
            ),
            onPressed: onToggleTheme,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Task 2: Styled headings and paragraphs pulling directly from Theme.of(context).textTheme.
            Text(
              isDarkMode ? 'Dark Theme Active' : 'Light Theme Active',
              style: textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Consistent typography powered by ThemeData.textTheme',
              style: textTheme.titleMedium,
            ),
            const SizedBox(height: 16),
            Text(
              'Flutter themes allow you to share colors, typography, and component '
              'styles across your entire application. By defining custom text styles '
              'inside ThemeData, every paragraph automatically updates its color, '
              'weight, and readability when switching between Light and Dark modes.',
              style: textTheme.bodyLarge,
            ),
            const SizedBox(height: 12),
            Text(
              'Tap the toggle icon in the top-right corner of the AppBar to see how '
              'the AppBar, paragraphs, cards, and buttons seamlessly transition '
              'between the Light and Dark theme configurations.',
              style: textTheme.bodyLarge,
            ),
            const SizedBox(height: 20),

            // Task 3: Themed Card containing styled text and themed buttons.
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Themed Card Component',
                      style: textTheme.titleMedium,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'This card inherits its background color, elevation, border '
                      'shape, and shadow from cardTheme in the active ThemeData. '
                      'The buttons below also adapt using elevatedButtonTheme and '
                      'outlinedButtonTheme.',
                      style: textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 20),
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      children: [
                        ElevatedButton(
                          onPressed: () {
                            _showFeedback(
                              context,
                              'ElevatedButton pressed in ${isDarkMode ? "Dark" : "Light"} Mode',
                            );
                          },
                          child: const Text('Primary Action'),
                        ),
                        OutlinedButton(
                          onPressed: () {
                            _showFeedback(
                              context,
                              'OutlinedButton pressed in ${isDarkMode ? "Dark" : "Light"} Mode',
                            );
                          },
                          child: const Text('Secondary Action'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
