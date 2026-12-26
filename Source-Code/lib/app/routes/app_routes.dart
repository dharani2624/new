import 'package:flutter/material.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/register_screen.dart';
import '../../features/bookmarks/screens/bookmarks_screen.dart';
import '../../features/checklist/screens/document_checklist_screen.dart';
import '../../features/complaints/screens/complaints_screen.dart';
import '../../features/contacts/screens/contacts_screen.dart';
import '../../features/dashboard/screens/dashboard_screen.dart';
import '../../features/faq/screens/faq_screen.dart';
import '../../features/guide/screens/guide_screen.dart';
import '../../features/help/screens/help_support_screen.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/notices/screens/notices_screen.dart';
import '../../features/profile/screens/profile_screen.dart';
import '../../features/quiz/screens/quiz_screen.dart';
import '../../features/search/screens/search_screen.dart';
import '../../features/services/screens/services_screen.dart';
import '../../features/splash/screens/splash_screen.dart';

class AppRoutes {
  AppRoutes._();

  static const String splash = '/splash';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/';
  static const String search = '/search';
  static const String dashboard = '/dashboard';
  static const String services = '/services';
  static const String checklist = '/checklist';
  static const String bookmarks = '/bookmarks';
  static const String faq = '/faq';
  static const String guide = '/guide';
  static const String quiz = '/quiz';
  static const String profile = '/profile';
  static const String complaints = '/complaints';
  static const String notices = '/notices';
  static const String contacts = '/contacts';
  static const String help = '/help';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case search:
        return MaterialPageRoute(builder: (_) => const SearchScreen());
      case dashboard:
        return MaterialPageRoute(builder: (_) => const DashboardScreen());
      case services:
        return MaterialPageRoute(builder: (_) => const ServicesScreen());
      case checklist:
        return MaterialPageRoute(
          builder: (_) => const DocumentChecklistScreen(),
        );
      case bookmarks:
        return MaterialPageRoute(builder: (_) => const BookmarksScreen());
      case faq:
        return MaterialPageRoute(builder: (_) => const FaqScreen());
      case guide:
        return MaterialPageRoute(builder: (_) => const GuideScreen());
      case quiz:
        return MaterialPageRoute(builder: (_) => const QuizScreen());
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case complaints:
        return MaterialPageRoute(builder: (_) => const ComplaintsScreen());
      case notices:
        return MaterialPageRoute(builder: (_) => const NoticesScreen());
      case contacts:
        return MaterialPageRoute(builder: (_) => const ContactsScreen());
      case help:
        return MaterialPageRoute(builder: (_) => const HelpSupportScreen());
      case home:
      default:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
    }
  }
}
