import 'package:flutter/material.dart';
import '../../features/home/screens/home_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const String home = '/';
  static const String services = '/services';
  static const String complaints = '/complaints';
  static const String notices = '/notices';
  static const String contacts = '/contacts';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
      default:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
    }
  }
}
