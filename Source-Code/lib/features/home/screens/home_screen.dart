import 'package:flutter/material.dart';
import '../../../app/constants/app_constants.dart';
import '../../../app/routes/app_routes.dart';
import '../../../app/theme/app_theme.dart';
import '../../../core/data/sample_data.dart';
import '../../../shared/widgets/notice_card.dart';
import '../../../shared/widgets/quick_stat_tile.dart';
import '../../../shared/widgets/section_header.dart';
import '../../contacts/screens/contacts_screen.dart';
import '../../notices/screens/notices_screen.dart';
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
        onViewNotices: () => _onTabSelected(2),
      ),
      const ServicesScreen(),
      const NoticesScreen(),
      const ContactsScreen(),
    ];

    return Scaffold(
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
            icon: Icon(Icons.campaign_outlined),
            selectedIcon: Icon(Icons.campaign),
            label: 'Notices',
          ),
          NavigationDestination(
            icon: Icon(Icons.call_outlined),
            selectedIcon: Icon(Icons.call),
            label: 'Contacts',
          ),
        ],
      ),
    );
  }
}

class _DashboardTab extends StatelessWidget {
  final VoidCallback onViewServices;
  final VoidCallback onViewNotices;

  const _DashboardTab({
    required this.onViewServices,
    required this.onViewNotices,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.location_city_outlined, size: 22),
            SizedBox(width: 10),
            Text(AppConstants.appName),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Report an issue',
            icon: const Icon(Icons.report_problem_outlined),
            onPressed: () =>
                Navigator.pushNamed(context, AppRoutes.complaints),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Hero civic banner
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
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.16),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    AppConstants.domain,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Welcome to Urbania',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Access municipal services, public notices, and helplines in one place.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13.5,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRoutes.complaints),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppTheme.primaryNavy,
                  ),
                  icon: const Icon(Icons.edit_note_rounded, size: 20),
                  label: const Text('Submit a Grievance'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Quick civic stats
          const Row(
            children: [
              QuickStatTile(
                icon: Icons.miscellaneous_services_outlined,
                value: '6+',
                label: 'Services',
                color: AppTheme.primaryNavy,
              ),
              SizedBox(width: 10),
              QuickStatTile(
                icon: Icons.campaign_outlined,
                value: '3',
                label: 'Notices',
                color: AppTheme.alertAmber,
              ),
              SizedBox(width: 10),
              QuickStatTile(
                icon: Icons.support_agent_outlined,
                value: '24/7',
                label: 'Helpline',
                color: AppTheme.accentTeal,
              ),
            ],
          ),
          const SizedBox(height: 22),

          // Quick access services grid
          SectionHeader(
            title: 'Municipal Services',
            actionLabel: 'View All',
            onAction: onViewServices,
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 4,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.35,
            ),
            itemBuilder: (context, index) {
              final service = SampleData.services[index];
              return Card(
                child: InkWell(
                  onTap: onViewServices,
                  borderRadius: BorderRadius.circular(14),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: service.color.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child:
                              Icon(service.icon, color: service.color, size: 22),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          service.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          service.department,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 22),

          // Latest public notice
          SectionHeader(
            title: 'Latest Notice',
            actionLabel: 'See All',
            onAction: onViewNotices,
          ),
          const SizedBox(height: 12),
          NoticeCard(notice: SampleData.notices.first),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
