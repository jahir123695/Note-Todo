import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:notecraft/providers/notes_provider.dart';
import 'package:notecraft/providers/setting_provider.dart';
import 'package:notecraft/providers/theme_provider.dart';
import 'package:notecraft/screens/splash/splash_screen.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => UserDataProvider()),
        ChangeNotifierProvider(create: (context) => ThemeProvider()),
        ChangeNotifierProvider(create: (context) => SettingsProvider(),)
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (BuildContext context, value, Widget? child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: value.themeMode,
          home: SplashScreen(),
        );
      },
    );
  }
}
