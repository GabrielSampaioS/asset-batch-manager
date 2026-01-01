import 'package:flutter/material.dart';
import 'package:db_projeto/ui/screens/auth/login_screen.dart';
import 'package:db_projeto/ui/screens/home/home_page.dart';
//import '../ui/home/widgets/run_card_widget.dart';

class AppRoutes {
  static const String splash = '/';
  static const String login = '/login';
  static const String home = '/home';

  static Map<String, WidgetBuilder> routes = {
    login: (context) => const LoginScreen(),
    home: (context) => const MyHomePage(),
  };

  static Route<dynamic>? generateRoute(RouteSettings settings) {
    final builder = routes[settings.name];
    if (builder != null) {
      return MaterialPageRoute(builder: builder, settings: settings);
    }
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        body: Center(child: Text("Rota não encontrada: ${settings.name}")),
      ),
    );
  }
}
