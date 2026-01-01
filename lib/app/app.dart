import 'package:db_projeto/app/config/theme_manager.dart';
import 'package:flutter/material.dart';
import 'package:db_projeto/app/config/routes.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerDelegate: routes.routerDelegate,
      routeInformationParser: routes.routeInformationParser,
      routeInformationProvider: routes.routeInformationProvider,

      debugShowCheckedModeBanner: false,

      theme: ThemeManager.lightTheme,
    );
  }
}
