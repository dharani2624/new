import 'package:flutter/material.dart';
import '../../../app/routes/app_routes.dart';
import '../../../app/theme/app_theme.dart';
import '../../../core/data/sample_data.dart';
import '../../../shared/widgets/notice_card.dart';
import '../../../shared/widgets/quick_stat_tile.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/service_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const _facilities = [
    (
      'Water Works',
      '24x7 Supply Desk',
      Icons.water_drop_outlined,
      Color(0xFF0284C7),
    ),
    (
      'City Parks',
      '12 Public Parks',
      Icons.park_outlined,
      Color(0xFF0D9488),
    ),
    (
      'Health Centers',
      '6 Ward Clinics',
      Icons.local_hospital_outlined,
      Color(0xFFDC2626),
    ),
    (
      'Public Library',
      'Mon – Sat, 9–6',
      Icons.local_library_outlined,
      Color(0xFF4F46E5),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final recentServices = SampleData.services.take(3).toList();
    final screenWidth = MediaQuery.of(context).size.width;
    final facilityColumns = screenWidth >= 600 ? 4 : 2;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Dashboard'),
        actions: [
          IconButton(
            tooltip: 'Public Notices',
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () => Navigator.pushNamed(context, AppRoutes.notices),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Municipality service overview banner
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
                  'Municipality Overview',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Office Hours: Mon – Sat, 9:00 AM – 6:00 PM  •  All core civic desks active.',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13.5,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 14),
                ElevatedButton.icon(
                  onPressed: () =>
                      Navigator.pushNamed(context, AppRoutes.services),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: AppTheme.primaryNavy,
                  ),
                  icon: const Icon(Icons.grid_view_rounded, size: 18),
                  label: const Text('Explore Services'),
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
                icon: Icons.apartment_outlined,
                value: '4',
                label: 'Facilities',
                color: AppTheme.accentTeal,
              ),
              SizedBox(width: 10),
              QuickStatTile(
                icon: Icons.campaign_outlined,
                value: '3',
                label: 'Updates',
                color: AppTheme.alertAmber,
              ),
            ],
          ),
          const SizedBox(height: 22),

          // Available facilities
          const SectionHeader(title: 'Available Facilities'),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _facilities.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: facilityColumns,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.25,
            ),
            itemBuilder: (context, index) {
              final (title, subtitle, icon, color) = _facilities[index];
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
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
                      const SizedBox(height: 8),
                      Text(
                        title,
                        style: Theme.of(context).textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: Theme.of(context)
                            .textTheme
                            .bodyMedium
                            ?.copyWith(fontSize: 12),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 22),

          // Important updates
          SectionHeader(
            title: 'Important Updates',
            actionLabel: 'See All',
            onAction: () => Navigator.pushNamed(context, AppRoutes.notices),
          ),
          const SizedBox(height: 12),
          ...SampleData.notices.take(2).map(
                (notice) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: NoticeCard(notice: notice),
                ),
              ),
          const SizedBox(height: 12),

          // Recently accessed services
          SectionHeader(
            title: 'Recently Accessed Services',
            actionLabel: 'All Services',
            onAction: () => Navigator.pushNamed(context, AppRoutes.services),
          ),
          const SizedBox(height: 12),
          ...recentServices.map(
            (service) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: ServiceCard(
                service: service,
                onTap: () => Navigator.pushNamed(context, AppRoutes.services),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
