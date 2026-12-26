import 'package:flutter/material.dart';
import '../../../app/theme/app_theme.dart';
import '../../../core/data/sample_data.dart';
import '../../checklist/screens/document_checklist_screen.dart';
import '../../guide/screens/guide_screen.dart';
import '../../services/screens/service_detail_screen.dart';

class _SearchResult {
  final String type; // 'Service', 'Document', 'Guide', 'FAQ'
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _SearchResult({
    required this.type,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  String _query = '';
  String _filter = 'All';

  static const _filters = ['All', 'Services', 'Documents', 'Guides', 'FAQs'];

  static const _faqs = [
    (
      'How can I check my property tax assessment number?',
      'Find it on your previous property tax receipt or search using your registered address on your city municipal portal.',
    ),
    (
      'What documents are required for a birth certificate?',
      'Typically the hospital birth record, parents’ valid ID proof, and residential address proof.',
    ),
    (
      'How do I report a missed garbage collection?',
      'Open Report an Issue from the Home screen, select Sanitation, and include your ward number and street address.',
    ),
    (
      'Is an emergency helpline available 24x7?',
      'Yes, India’s single national emergency response number is 112 and Fire & Rescue is 101.',
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<_SearchResult> _buildResults(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final results = <_SearchResult>[];

    // Services
    if (_filter == 'All' || _filter == 'Services') {
      for (final s in SampleData.services) {
        if (q.isEmpty ||
            s.title.toLowerCase().contains(q) ||
            s.department.toLowerCase().contains(q) ||
            s.category.toLowerCase().contains(q) ||
            s.description.toLowerCase().contains(q)) {
          results.add(
            _SearchResult(
              type: 'Service',
              title: s.title,
              subtitle: '${s.department} • ${s.description}',
              icon: s.icon,
              color: s.color,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ServiceDetailScreen(service: s),
                ),
              ),
            ),
          );
        }
      }
    }

    // Documents
    if (_filter == 'All' || _filter == 'Documents') {
      for (final s in SampleData.services) {
        for (final doc in s.requiredDocuments) {
          if (q.isEmpty ||
              doc.toLowerCase().contains(q) ||
              s.title.toLowerCase().contains(q)) {
            results.add(
              _SearchResult(
                type: 'Document',
                title: doc,
                subtitle: 'Required for ${s.title}',
                icon: Icons.checklist_rounded,
                color: AppTheme.accentTeal,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DocumentChecklistScreen(
                      initialServiceId: s.id,
                    ),
                  ),
                ),
              ),
            );
          }
        }
      }
    }

    // Guides
    if (_filter == 'All' || _filter == 'Guides') {
      for (final s in SampleData.services) {
        final guideTitle = 'Step-by-step guide: ${s.title}';
        if (q.isEmpty ||
            guideTitle.toLowerCase().contains(q) ||
            s.applicationSteps.any((step) => step.toLowerCase().contains(q))) {
          results.add(
            _SearchResult(
              type: 'Guide',
              title: guideTitle,
              subtitle: s.applicationSteps.first,
              icon: Icons.menu_book_outlined,
              color: AppTheme.civicBlue,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const GuideScreen()),
              ),
            ),
          );
        }
      }
    }

    // FAQs
    if (_filter == 'All' || _filter == 'FAQs') {
      for (final (question, answer) in _faqs) {
        if (q.isEmpty ||
            question.toLowerCase().contains(q) ||
            answer.toLowerCase().contains(q)) {
          results.add(
            _SearchResult(
              type: 'FAQ',
              title: question,
              subtitle: answer,
              icon: Icons.help_outline_rounded,
              color: AppTheme.alertAmber,
              onTap: () => showDialog<void>(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: Text(question),
                  content: Text(answer),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text('Close'),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
      }
    }

    return results;
  }

  @override
  Widget build(BuildContext context) {
    final results = _buildResults(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Search Urbania')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
            child: TextField(
              controller: _controller,
              autofocus: true,
              onChanged: (value) => setState(() => _query = value),
              decoration: InputDecoration(
                hintText: 'Search services, documents, guides, FAQs...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _query.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () {
                          _controller.clear();
                          setState(() => _query = '');
                        },
                      )
                    : null,
              ),
            ),
          ),
          SizedBox(
            height: 44,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              itemCount: _filters.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final f = _filters[index];
                return ChoiceChip(
                  label: Text(f),
                  selected: _filter == f,
                  onSelected: (_) => setState(() => _filter = f),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: results.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.search_off_rounded,
                            size: 54,
                            color: AppTheme.textSecondary,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _query.trim().isEmpty
                                ? 'No items available'
                                : 'No results found for "$_query"',
                            style: Theme.of(context).textTheme.titleMedium,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Try searching for birth certificate, property tax, water, or FAQ topics.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: AppTheme.textSecondary),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: results.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final r = results[index];
                      return Card(
                        child: ListTile(
                          leading: Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: r.color.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(r.icon, color: r.color, size: 22),
                          ),
                          title: Text(
                            r.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: Text(
                            '${r.type} • ${r.subtitle}',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: const Icon(Icons.chevron_right_rounded),
                          onTap: r.onTap,
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
