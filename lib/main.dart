import 'package:adventurer_guild/pages/login_page.dart';
import 'package:adventurer_guild/pages/quest_page.dart';
import 'package:adventurer_guild/widgets/detail_quest_widget.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.cyan),
        appBarTheme: AppBarTheme(scrolledUnderElevation: 0),
      ),
      initialRoute: "/",
      onGenerateRoute: (settings) {
        if (settings.name == "/") {
          if (settings.arguments == null || settings.arguments is! Map) {
            return MaterialPageRoute(builder: (context) => const LoginPage());
          }
          final args = Map<String, dynamic>.from(settings.arguments as Map);
          return MaterialPageRoute(builder: (context) => MyApp(userData: args));
        }

        if (settings.name == "/login") {
          return MaterialPageRoute(builder: (context) => const LoginPage());
        }

        if (settings.name == "/detail") {
          return MaterialPageRoute(
            builder: (context) => const DetailQuestWidget(),
          );
        }
        return null;
      },
    ),
  );
}

class MyApp extends StatefulWidget {
  final Map<String, dynamic> userData;
  const MyApp({super.key, required this.userData});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    final colorSheme = Theme.of(context).colorScheme;
    final String name = widget.userData['name'];
    final int level = widget.userData['level'];
    final String rank = widget.userData['rank'];
    final String role = widget.userData['role'];
    return Scaffold(
      backgroundColor: colorSheme.surface,
      appBar: AppBar(
        title: Text(
          "Adventure Guild",
          style: TextStyle(
            fontWeight: .bold,
            color: colorSheme.onPrimaryContainer,
          ),
        ),
        backgroundColor: colorSheme.primaryContainer,
      ),
      body: QuestPage(name: name, level: level, rank: rank, role: role),
    );
  }
}
