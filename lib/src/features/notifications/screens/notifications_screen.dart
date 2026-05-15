import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../config/theme.dart';
import '../../../services/schemes_repository.dart';

/// 🔔 Notifications Screen — Real deadline alerts from scheme data
class NotificationsScreen extends ConsumerWidget {
  final bool embedded;
  const NotificationsScreen({Key? key, this.embedded = false}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.read(schemesRepositoryProvider);
    final deadlineSchemes = repo.getSchemesWithDeadlines();
    final allSchemes = repo.getAllSchemes();

    // Build notification items from real data
    final List<_NotifItem> items = [];

    // Deadline notifications
    for (final s in deadlineSchemes) {
      final days = s.deadline!.difference(DateTime.now()).inDays;
      items.add(_NotifItem(
        type: 'deadline',
        title: 'Deadline: ${s.name}',
        message: 'Application closes in $days days. Apply before ${_formatDate(s.deadline!)}.',
        daysLeft: days,
        schemeId: s.id,
        timeAgo: '${days}d',
      ));
    }

    // New scheme notifications (recent ones)
    for (final s in allSchemes.take(3)) {
      items.add(_NotifItem(
        type: 'new_scheme',
        title: 'New: ${s.name}',
        message: s.description,
        schemeId: s.id,
        timeAgo: '1w',
      ));
    }

    // Sort: urgent deadlines first
    items.sort((a, b) => (a.daysLeft ?? 999).compareTo(b.daysLeft ?? 999));

    return Scaffold(
      appBar: embedded
          ? null
          : AppBar(title: const Text('Notifications & Alerts')),
      body: Column(
        children: [
          if (embedded)
            AppBar(
              title: const Text('Notifications & Alerts'),
              automaticallyImplyLeading: false,
            ),
          Expanded(
            child: items.isEmpty
                ? const Center(child: Text('No notifications yet'))
                : ListView.builder(
                    padding: const EdgeInsets.only(top: 8, bottom: 32),
                    itemCount: items.length,
                    itemBuilder: (ctx, i) => _NotifCard(item: items[i]),
                  ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime dt) =>
      '${dt.day}/${dt.month}/${dt.year}';
}

class _NotifItem {
  final String type;
  final String title;
  final String message;
  final int? daysLeft;
  final String? schemeId;
  final String timeAgo;

  _NotifItem({
    required this.type,
    required this.title,
    required this.message,
    this.daysLeft,
    this.schemeId,
    required this.timeAgo,
  });
}

class _NotifCard extends StatelessWidget {
  final _NotifItem item;
  const _NotifCard({required this.item});

  Color get _color {
    if (item.type == 'deadline') {
      if (item.daysLeft != null && item.daysLeft! <= 3) return AppColors.error;
      if (item.daysLeft != null && item.daysLeft! <= 7) return AppColors.warning;
      return AppColors.success;
    }
    if (item.type == 'new_scheme') return AppColors.info;
    return AppColors.primary;
  }

  IconData get _icon {
    if (item.type == 'deadline') return Icons.alarm_rounded;
    if (item.type == 'new_scheme') return Icons.stars_rounded;
    return Icons.notifications_rounded;
  }

  String get _urgencyLabel {
    if (item.daysLeft == null) return '';
    if (item.daysLeft! <= 3) return 'Urgent';
    if (item.daysLeft! <= 7) return 'Soon';
    return 'Upcoming';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [AppShadow.small],
        border: Border(left: BorderSide(color: _color, width: 4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: _color.withAlpha(25),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(_icon, color: _color, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.title,
                        style: Theme.of(context).textTheme.titleSmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 3),
                    Text(item.message,
                        style: Theme.of(context).textTheme.bodySmall,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
              Text(item.timeAgo,
                  style: const TextStyle(fontSize: 11, color: AppColors.mediumText)),
            ],
          ),
          // Deadline countdown bar
          if (item.type == 'deadline' && item.daysLeft != null) ...[
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('${item.daysLeft} days left',
                    style: Theme.of(context).textTheme.labelSmall),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: _color.withAlpha(25),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(_urgencyLabel,
                      style: TextStyle(
                          fontSize: 10, fontWeight: FontWeight.w700, color: _color)),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: (1 - (item.daysLeft! / 90)).clamp(0.0, 1.0),
                minHeight: 4,
                backgroundColor: AppColors.lightBackground,
                valueColor: AlwaysStoppedAnimation(_color),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
