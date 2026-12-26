import 'package:flutter/material.dart';
import '../../../app/constants/app_constants.dart';
import '../../../app/routes/app_routes.dart';
import '../../../app/theme/app_theme.dart';
import '../../../core/services/auth_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _authService = AuthService();
  RegisteredUser? _user;
  bool _isLoggedIn = false;

  @override
  void initState() {
    super.initState();
    _loadAccount();
  }

  Future<void> _loadAccount() async {
    final loggedIn = await _authService.isLoggedIn();
    final user = loggedIn ? await _authService.getRegisteredUser() : null;
    if (!mounted) return;
    setState(() {
      _isLoggedIn = loggedIn;
      _user = user;
    });
  }

  Future<void> _logout() async {
    await _authService.logout();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('You have been logged out.')),
    );
    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRoutes.login,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final displayName = _user?.fullName.isNotEmpty == true
        ? _user!.fullName
        : 'Urbania Citizen';
    final subtitle = _user?.email.isNotEmpty == true
        ? _user!.email
        : 'Ward 5 • ${AppConstants.domain}';

    return Scaffold(
      appBar: AppBar(title: const Text('Citizen Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: AppTheme.primaryNavy.withOpacity(0.1),
                    child: const Icon(
                      Icons.person_outline,
                      size: 32,
                      color: AppTheme.primaryNavy,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          displayName,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          subtitle,
                          style: const TextStyle(
                            fontSize: 13.5,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                if (!_isLoggedIn) ...[
                  ListTile(
                    leading: const Icon(Icons.login_rounded,
                        color: AppTheme.primaryNavy),
                    title: const Text('Sign In'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.pushNamed(context, AppRoutes.login),
                  ),
                  const Divider(height: 1),
                ],
                ListTile(
                  leading: const Icon(Icons.dashboard_outlined,
                      color: AppTheme.primaryNavy),
                  title: const Text('My Dashboard'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () =>
                      Navigator.pushNamed(context, AppRoutes.dashboard),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.person_add_alt_1_outlined,
                      color: AppTheme.primaryNavy),
                  title: const Text('Register New Account'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () =>
                      Navigator.pushNamed(context, AppRoutes.register),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.report_problem_outlined,
                      color: AppTheme.civicBlue),
                  title: const Text('Submit a Grievance'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () =>
                      Navigator.pushNamed(context, AppRoutes.complaints),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.campaign_outlined,
                      color: AppTheme.alertAmber),
                  title: const Text('Public Notices'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.pushNamed(context, AppRoutes.notices),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.call_outlined,
                      color: AppTheme.accentTeal),
                  title: const Text('Helplines & Contacts'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.pushNamed(context, AppRoutes.contacts),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.help_outline_rounded,
                      color: AppTheme.civicBlue),
                  title: const Text('Frequently Asked Questions'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => Navigator.pushNamed(context, AppRoutes.faq),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.bookmark_outline_rounded,
                      color: AppTheme.primaryNavy),
                  title: const Text('Saved Bookmarks'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () =>
                      Navigator.pushNamed(context, AppRoutes.bookmarks),
                ),
                if (_isLoggedIn) ...[
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.logout_rounded,
                        color: AppTheme.emergencyRed),
                    title: const Text(
                      'Logout',
                      style: TextStyle(color: AppTheme.emergencyRed),
                    ),
                    onTap: _logout,
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 20),
          Center(
            child: Text(
              '${AppConstants.appName} v${AppConstants.version}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}
