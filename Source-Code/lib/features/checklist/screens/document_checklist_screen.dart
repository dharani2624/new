import 'package:flutter/material.dart';
import '../../../app/theme/app_theme.dart';
import '../../../core/data/sample_data.dart';
import '../../../core/services/checklist_service.dart';

class DocumentChecklistScreen extends StatefulWidget {
  final String? initialServiceId;

  const DocumentChecklistScreen({
    super.key,
    this.initialServiceId,
  });

  @override
  State<DocumentChecklistScreen> createState() =>
      _DocumentChecklistScreenState();
}

class _DocumentChecklistScreenState extends State<DocumentChecklistScreen> {
  final _checklistService = ChecklistService();
  final Map<String, Set<int>> _completedByService = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadAll();
  }

  Future<void> _loadAll() async {
    for (final service in SampleData.services) {
      final done = await _checklistService.getCompletedIndices(service.id);
      _completedByService[service.id] = done;
    }
    if (!mounted) return;
    setState(() => _loading = false);
  }

  Future<void> _toggleDoc(ServiceItem service, int docIndex) async {
    final current = Set<int>.from(_completedByService[service.id] ?? {});
    if (current.contains(docIndex)) {
      current.remove(docIndex);
    } else {
      current.add(docIndex);
    }
    setState(() => _completedByService[service.id] = current);
    await _checklistService.saveCompletedIndices(service.id, current);
  }

  Future<void> _resetService(ServiceItem service) async {
    setState(() => _completedByService[service.id] = <int>{});
    await _checklistService.saveCompletedIndices(service.id, <int>{});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Document Checklist')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: SampleData.services.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final service = SampleData.services[index];
                final total = service.requiredDocuments.length;
                final done = _completedByService[service.id] ?? <int>{};
                final completedCount =
                    done.where((i) => i >= 0 && i < total).length;
                final pendingCount = total - completedCount;
                final progress = total == 0 ? 0.0 : completedCount / total;
                final isExpanded = widget.initialServiceId != null
                    ? service.id == widget.initialServiceId
                    : index == 0;

                return Card(
                  clipBehavior: Clip.antiAlias,
                  child: ExpansionTile(
                    initiallyExpanded: isExpanded,
                    tilePadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    childrenPadding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                    leading: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: service.color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(service.icon, color: service.color, size: 22),
                    ),
                    title: Text(
                      service.title,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 6,
                            backgroundColor: AppTheme.cardBorder,
                            color: pendingCount == 0
                                ? AppTheme.accentTeal
                                : AppTheme.civicBlue,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          pendingCount == 0
                              ? 'All $total documents ready'
                              : '$completedCount/$total completed • $pendingCount pending',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: pendingCount == 0
                                ? AppTheme.accentTeal
                                : AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    children: [
                      const Divider(height: 12),
                      ...List.generate(total, (docIndex) {
                        final isChecked = done.contains(docIndex);
                        return CheckboxListTile(
                          value: isChecked,
                          activeColor: AppTheme.accentTeal,
                          controlAffinity: ListTileControlAffinity.leading,
                          contentPadding:
                              const EdgeInsets.symmetric(horizontal: 4),
                          title: Text(
                            service.requiredDocuments[docIndex],
                            style: TextStyle(
                              fontSize: 14,
                              decoration: isChecked
                                  ? TextDecoration.lineThrough
                                  : null,
                              color: isChecked
                                  ? AppTheme.textSecondary
                                  : AppTheme.textPrimary,
                            ),
                          ),
                          onChanged: (_) => _toggleDoc(service, docIndex),
                        );
                      }),
                      if (completedCount > 0)
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton.icon(
                            onPressed: () => _resetService(service),
                            icon: const Icon(Icons.refresh_rounded, size: 16),
                            label: const Text('Reset Checklist'),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
