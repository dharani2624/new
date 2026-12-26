import 'package:flutter/material.dart';
import '../../../app/theme/app_theme.dart';
import '../../../core/data/sample_data.dart';
import '../../../core/services/notification_service.dart';

class NoticesScreen extends StatefulWidget {
  const NoticesScreen({super.key});

  @override
  State<NoticesScreen> createState() => _NoticesScreenState();
}

class _NoticesScreenState extends State<NoticesScreen> {
  final _notificationService = NotificationService();
  Set<String> _readIds = {};
  String _filter = 'All';
  bool _loading = true;

  static const _filters = ['All', 'Unread', 'Read'];

  @override
  void initState() {
    super.initState();
    _loadReadState();
  }

  Future<void> _loadReadState() async {
    final ids = await _notificationService.getReadIds();
    if (!mounted) return;
    setState(() {
      _readIds = ids;
      _loading = false;
    });
  }

  Future<void> _toggleRead(String id) async {
    final updated = Set<String>.from(_readIds);
    if (updated.contains(id)) {
      updated.remove(id);
    } else {
      updated.add(id);
    }
    setState(() => _readIds = updated);
    await _notificationService.saveReadIds(updated);
  }

  Future<void> _markAllAsRead() async {
    final allIds = SampleData.notices.map((n) => n.id).toSet();
    setState(() => _readIds = allIds);
    await _notificationService.saveReadIds(allIds);
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount =
        SampleData.notices.where((n) => !_readIds.contains(n.id)).length;
    final filtered = SampleData.notices.where((n) {
      final isRead = _readIds.contains(n.id);
      if (_filter == 'Unread') return !isRead;
      if (_filter == 'Read') return isRead;
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications & Notices'),
        actions: [
          if (unreadCount > 0)
            TextButton(
              onPressed: _markAllAsRead,
              child: const Text(
                'Mark all read',
                style: TextStyle(color: Colors.white),
              ),
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          unreadCount == 0
                              ? 'All caught up • ${SampleData.notices.length} total'
                              : '$unreadCount unread notification${unreadCount == 1 ? '' : 's'}',
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 48,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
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
                Expanded(
                  child: filtered.isEmpty
                      ? Center(
                          child: Text(
                            _filter == 'Unread'
                                ? 'No unread notifications.'
                                : 'No notifications in this view.',
                            style:
                                const TextStyle(color: AppTheme.textSecondary),
                          ),
                        )
                      : ListView.separated(
                          padding: const EdgeInsets.all(16),
                          itemCount: filtered.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final notice = filtered[index];
                            final isRead = _readIds.contains(notice.id);
                            final badgeColor = notice.isUrgent
                                ? AppTheme.alertAmber
                                : AppTheme.civicBlue;

                            return Card(
                              color: isRead
                                  ? Colors.white
                                  : AppTheme.civicBlue.withOpacity(0.05),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(14),
                                onTap: () {
                                  if (!isRead) _toggleRead(notice.id);
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          if (!isRead)
                                            Container(
                                              width: 8,
                                              height: 8,
                                              margin: const EdgeInsets.only(
                                                  right: 8),
                                              decoration: const BoxDecoration(
                                                color: AppTheme.civicBlue,
                                                shape: BoxShape.circle,
                                              ),
                                            ),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 3,
                                            ),
                                            decoration: BoxDecoration(
                                              color:
                                                  badgeColor.withOpacity(0.12),
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                            ),
                                            child: Text(
                                              notice.isUrgent
                                                  ? 'ALERT'
                                                  : notice.department
                                                      .toUpperCase(),
                                              style: TextStyle(
                                                fontSize: 10.5,
                                                fontWeight: FontWeight.w700,
                                                color: badgeColor,
                                              ),
                                            ),
                                          ),
                                          const Spacer(),
                                          Text(
                                            notice.date,
                                            style: const TextStyle(
                                              fontSize: 12,
                                              color: AppTheme.textSecondary,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        notice.title,
                                        style: TextStyle(
                                          fontSize: 15.5,
                                          fontWeight: isRead
                                              ? FontWeight.w500
                                              : FontWeight.w700,
                                          color: AppTheme.textPrimary,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        notice.summary,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium,
                                      ),
                                      const SizedBox(height: 8),
                                      Align(
                                        alignment: Alignment.centerRight,
                                        child: TextButton.icon(
                                          onPressed: () =>
                                              _toggleRead(notice.id),
                                          icon: Icon(
                                            isRead
                                                ? Icons.mark_email_unread_outlined
                                                : Icons.done_rounded,
                                            size: 16,
                                          ),
                                          label: Text(
                                            isRead
                                                ? 'Mark unread'
                                                : 'Mark as read',
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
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
