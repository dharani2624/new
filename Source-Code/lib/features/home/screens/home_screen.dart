import 'package:flutter/material.dart';
import '../../../app/constants/app_constants.dart';
import '../../../app/routes/app_routes.dart';
import '../../../app/theme/app_theme.dart';
import '../../../core/data/sample_data.dart';
import '../../../shared/widgets/notice_card.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/service_card.dart';
import '../../guide/screens/guide_screen.dart';
import '../../profile/screens/profile_screen.dart';
import '../../quiz/screens/quiz_screen.dart';
import '../../services/screens/services_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  void _onTabSelected(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      _DashboardTab(
        onViewServices: () => _onTabSelected(1),
        onViewNotices: () => Navigator.pushNamed(context, AppRoutes.notices),
        onViewContacts: () => Navigator.pushNamed(context, AppRoutes.contacts),
      ),
      const ServicesScreen(),
      const GuideScreen(),
      const QuizScreen(),
      const ProfileScreen(),
    ];

    return Scaffold(
      drawer: _UrbaniaDrawer(
        currentIndex: _selectedIndex,
        onSelectTab: (index) {
          Navigator.pop(context);
          _onTabSelected(index);
        },
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onTabSelected,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(Icons.grid_view),
            label: 'Services',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Guide',
          ),
          NavigationDestination(
            icon: Icon(Icons.quiz_outlined),
            selectedIcon: Icon(Icons.quiz),
            label: 'Quiz',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _UrbaniaDrawer extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onSelectTab;

  const _UrbaniaDrawer({
    required this.currentIndex,
    required this.onSelectTab,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.primaryNavy, AppTheme.civicBlue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(Icons.location_city_rounded,
                    color: Colors.white, size: 36),
                SizedBox(height: 10),
                Text(
                  AppConstants.appName,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  AppConstants.appTagline,
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home_outlined),
            title: const Text('Home'),
            selected: currentIndex == 0,
            onTap: () => onSelectTab(0),
          ),
          ListTile(
            leading: const Icon(Icons.grid_view_outlined),
            title: const Text('Services'),
            selected: currentIndex == 1,
            onTap: () => onSelectTab(1),
          ),
          ListTile(
            leading: const Icon(Icons.menu_book_outlined),
            title: const Text('Guide'),
            selected: currentIndex == 2,
            onTap: () => onSelectTab(2),
          ),
          ListTile(
            leading: const Icon(Icons.quiz_outlined),
            title: const Text('Quiz'),
            selected: currentIndex == 3,
            onTap: () => onSelectTab(3),
          ),
          ListTile(
            leading: const Icon(Icons.person_outline),
            title: const Text('Profile'),
            selected: currentIndex == 4,
            onTap: () => onSelectTab(4),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.dashboard_outlined),
            title: const Text('My Dashboard'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, AppRoutes.dashboard);
            },
          ),
          ListTile(
            leading: const Icon(Icons.checklist_rounded),
            title: const Text('Document Checklist'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, AppRoutes.checklist);
            },
          ),
          ListTile(
            leading: const Icon(Icons.bookmark_outline_rounded),
            title: const Text('Saved Bookmarks'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, AppRoutes.bookmarks);
            },
          ),
          ListTile(
            leading: const Icon(Icons.help_outline_rounded),
            title: const Text('FAQs'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, AppRoutes.faq);
            },
          ),
          ListTile(
            leading: const Icon(Icons.support_agent_outlined),
            title: const Text('Help & Support'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, AppRoutes.help);
            },
          ),
          ListTile(
            leading: const Icon(Icons.report_problem_outlined),
            title: const Text('Submit a Grievance'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, AppRoutes.complaints);
            },
          ),
          ListTile(
            leading: const Icon(Icons.campaign_outlined),
            title: const Text('Public Notices'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, AppRoutes.notices);
            },
          ),
          ListTile(
            leading: const Icon(Icons.call_outlined),
            title: const Text('Helplines & Contacts'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, AppRoutes.contacts);
            },
          ),
        ],
      ),
    );
  }
}

class _DashboardTab extends StatefulWidget {
  final VoidCallback onViewServices;
  final VoidCallback onViewNotices;
  final VoidCallback onViewContacts;

  const _DashboardTab({
    required this.onViewServices,
    required this.onViewNotices,
    required this.onViewContacts,
  });

  @override
  State<_DashboardTab> createState() => _DashboardTabState();
}

class _DashboardTabState extends State<_DashboardTab> {
  String _searchQuery = '';

  static const _categories = [
    ('Payments', Icons.account_balance_wallet_outlined, Color(0xFF0F3460)),
    ('Utilities', Icons.water_drop_outlined, Color(0xFF0284C7)),
    ('Sanitation', Icons.recycling_outlined, Color(0xFF0D9488)),
    ('Certificates', Icons.description_outlined, Color(0xFF4F46E5)),
  ];

  @override
  Widget build(BuildContext context) {
    final matchingServices = _searchQuery.trim().isEmpty
        ? SampleData.services.take(3).toList()
        : SampleData.services
            .where((s) =>
                s.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                s.department
                    .toLowerCase()
                    .contains(_searchQuery.toLowerCase()) ||
                s.category.toLowerCase().contains(_searchQuery.toLowerCase()))
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.location_city_rounded, size: 22),
            SizedBox(width: 10),
            Text(AppConstants.appName),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Search',
            icon: const Icon(Icons.search_rounded),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.search),
          ),
          IconButton(
            tooltip: 'Public Notices',
            icon: const Icon(Icons.notifications_outlined),
            onPressed: widget.onViewNotices,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Welcome message hero banner
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppTheme.primaryNavy, AppTheme.civicBlue],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Good Day, Citizen',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Welcome to Urbania',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Find municipal services, stay updated on civic notices, and reach ward helplines.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13.5,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 16),
                // Search bar inside hero header
                TextField(
                  onChanged: (value) => setState(() => _searchQuery = value),
                  style: const TextStyle(color: AppTheme.textPrimary),
                  decoration: InputDecoration(
                    hintText: 'Search services, departments...',
                    hintStyle: const TextStyle(color: AppTheme.textSecondary),
                    prefixIcon: const Icon(
                      Icons.search_rounded,
                      color: AppTheme.primaryNavy,
                    ),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.close_rounded, size: 18),
                            onPressed: () =>
                                setState(() => _searchQuery = ''),
                          )
                        : null,
                    fillColor: Colors.white,
                    filled: true,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Quick access options
          const SectionHeader(title: 'Quick Access'),
          const SizedBox(height: 12),
          Row(
            children: [
              _QuickActionButton(
                icon: Icons.report_problem_outlined,
                label: 'Report\nIssue',
                color: AppTheme.emergencyRed,
                onTap: () =>
                    Navigator.pushNamed(context, AppRoutes.complaints),
              ),
              const SizedBox(width: 10),
              _QuickActionButton(
                icon: Icons.receipt_long_outlined,
                label: 'Pay\nTax',
                color: AppTheme.primaryNavy,
                onTap: widget.onViewServices,
              ),
              const SizedBox(width: 10),
              _QuickActionButton(
                icon: Icons.campaign_outlined,
                label: 'Civic\nNotices',
                color: AppTheme.alertAmber,
                onTap: widget.onViewNotices,
              ),
              const SizedBox(width: 10),
              _QuickActionButton(
                icon: Icons.support_agent_outlined,
                label: 'Help\nLines',
                color: AppTheme.accentTeal,
                onTap: widget.onViewContacts,
              ),
            ],
          ),
          const SizedBox(height: 22),

          // Municipality service categories
          SectionHeader(
            title: 'Service Categories',
            actionLabel: 'View All',
            onAction: widget.onViewServices,
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 102,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final (label, icon, color) = _categories[index];
                return InkWell(
                  onTap: widget.onViewServices,
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    width: 108,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppTheme.cardBorder),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(icon, color: color, size: 22),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 22),

          // Important announcements
          SectionHeader(
            title: 'Important Announcements',
            actionLabel: 'See All',
            onAction: widget.onViewNotices,
          ),
          const SizedBox(height: 12),
          ...SampleData.notices.take(2).map(
                (notice) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: NoticeCard(notice: notice),
                ),
              ),
          const SizedBox(height: 12),

          // Frequently used services (or search results)
          SectionHeader(
            title: _searchQuery.trim().isEmpty
                ? 'Frequently Used Services'
                : 'Search Results',
            actionLabel: 'All Services',
            onAction: widget.onViewServices,
          ),
          const SizedBox(height: 12),
          if (matchingServices.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(20),
                child: Center(
                  child: Text('No matching services found.'),
                ),
              ),
            )
          else
            ...matchingServices.map(
              (service) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ServiceCard(
                  service: service,
                  onTap: widget.onViewServices,
                ),
              ),
            ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _QuickActionButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Card(
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 6),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 20),
                ),
                const SizedBox(height: 6),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textPrimary,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
