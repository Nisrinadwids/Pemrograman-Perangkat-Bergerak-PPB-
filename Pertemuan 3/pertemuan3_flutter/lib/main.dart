import 'package:flutter/material.dart';
import 'tentang_aplikasi.dart';
import 'pengaturan.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // tema dan bahasa
  ThemeMode _themeMode = ThemeMode.system;
  String _selectedLanguage = 'Indonesia';

  void _onThemeChanged(bool isDark) {
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  void _onLanguageChanged(String language) {
    setState(() {
      _selectedLanguage = language;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Demo Aplikasi',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        primarySwatch: Colors.indigo,
        brightness: Brightness.dark,
      ),
      themeMode: _themeMode,
      home: HomePage(
        isDarkTheme: _themeMode == ThemeMode.dark,
        selectedLanguage: _selectedLanguage,
        onThemeChanged: _onThemeChanged,
        onLanguageChanged: _onLanguageChanged,
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  final bool isDarkTheme;
  final String selectedLanguage;
  final Function(bool) onThemeChanged;
  final Function(String) onLanguageChanged;

  const HomePage({
    super.key,
    required this.isDarkTheme,
    required this.selectedLanguage,
    required this.onThemeChanged,
    required this.onLanguageChanged,
  });

  //terjemahan
  final Map<String, Map<String, String>> translations = const {
    'Indonesia': {
      'home': 'Menu Utama',
      'about': 'Tentang Aplikasi',
      'settings': 'Pengaturan',
      'welcome': 'Tap menu di kiri atas untuk membuka Drawer.',
    },
    'English': {
      'home': 'Main Menu',
      'about': 'About App',
      'settings': 'Settings',
      'welcome': 'Tap the menu on the top left to open the Drawer.',
    },
  };

  @override
  Widget build(BuildContext context) {
    final t = translations[selectedLanguage]!;

    return Scaffold(
      appBar: AppBar(title: Text(t['home']!)),
      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              accountName: const Text('Demo Aplikasi'),
              accountEmail: const Text('v1.0.0'),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.apps, color: Colors.indigo),
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
              ),
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: Text(t['about']!),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TentangAplikasiPage()),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: Text(t['settings']!),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PengaturanPage(
                      isDarkTheme: isDarkTheme,
                      selectedLanguage: selectedLanguage,
                      onThemeChanged: onThemeChanged,
                      onLanguageChanged: onLanguageChanged,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      body: Center(
        child: Text(t['welcome']!),
      ),
    );
  }
}