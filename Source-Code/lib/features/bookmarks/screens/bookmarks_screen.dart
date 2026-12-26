import 'package:flutter/material.dart';
import '../../../app/theme/app_theme.dart';
import '../../../core/data/sample_data.dart';
import '../../../core/services/bookmark_service.dart';
import '../../guide/screens/guide_screen.dart';
import '../../services/screens/service_detail_screen.dart';

class BookmarksScreen extends StatefulWidget {
  const BookmarksScreen({super.key});

  @override
  State<BookmarksScreen> createState() => _BookmarksScreenState();
}

class _BookmarksScreenState extends State<BookmarksScreen> {
  final _bookmarkService = BookmarkService();
  Set<String> _serviceIds = {};
  Set<String> _guideTitles = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final services = await _bookmarkService.getBookmarkedServices();
    final guides = await _bookmarkService.getBookmarkedGuides();
    if (!mounted) return;
    setState(() {
      _serviceIds = services;
      _guideTitles = guides;
      _loading = false;
    });
  }

  Future<void> _removeService(String id) async {
    await _bookmarkService.toggleService(id);
    await _load();
  }

  Future<void> _removeGuide(String title) async {
    await _bookmarkService.toggleGuide(title);
    await _load();
  }

  @override
  Widget build(BuildContext context) {
    final savedServices =
        SampleData.services.where((s) => _serviceIds.contains(s.id)).toList();
    final savedGuides = _guideTitles.toList();
    final isEmpty = savedServices.isEmpty && savedGuides.isEmpty;

    return Scaffold(
      appBar: AppBar(title: const Text('Saved Bookmarks')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.bookmark_border_rounded,
                          size: 56,
                          color: AppTheme.textSecondary,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'No bookmarks yet',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textPrimary,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Tap the bookmark icon on any service or guide to save it here.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: AppTheme.textSecondary),
                        ),
                      ],
                    ),
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    if (savedServices.isNotEmpty) ...[
                      Text(
                        'Bookmarked Services',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 10),
                      ...savedServices.map(
                        (s) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Card(
                            child: ListTile(
                              leading: Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: s.color.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Icon(s.icon, color: s.color, size: 22),
                              ),
                              title: Text(
                                s.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              subtitle: Text(s.department),
                              trailing: IconButton(
                                tooltip: 'Remove bookmark',
                                icon: const Icon(
                                  Icons.bookmark_remove_outlined,
                                  color: AppTheme.emergencyRed,
                                ),
                                onPressed: () => _removeService(s.id),
                              ),
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      ServiceDetailScreen(service: s),
                                ),
                              ).then((_) => _load()),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                    if (savedGuides.isNotEmpty) ...[
                      Text(
                        'Bookmarked Guides',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 10),
                      ...savedGuides.map(
                        (title) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Card(
                            child: ListTile(
                              leading: Container(
                                width: 42,
                                height: 42,
                                decoration: BoxDecoration(
                                  color: AppTheme.civicBlue.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(
                                  Icons.menu_book_outlined,
                                  color: AppTheme.civicBlue,
                                  size: 22,
                                ),
                              ),
                              title: Text(
                                title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              subtitle: const Text('Step-by-Step Guide'),
                              trailing: IconButton(
                                tooltip: 'Remove bookmark',
                                icon: const Icon(
                                  Icons.bookmark_remove_outlined,
                                  color: AppTheme.emergencyRed,
                                ),
                                onPressed: () => _removeGuide(title),
                              ),
                              onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const GuideScreen(),
                                ),
                              ).then((_) => _load()),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
    );
  }
}
