import 'package:flutter/material.dart';
import '../../../core/data/sample_data.dart';
import '../../../shared/widgets/notice_card.dart';

class NoticesScreen extends StatelessWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Public Notices')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: SampleData.notices.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) =>
            NoticeCard(notice: SampleData.notices[index]),
      ),
    );
  }
}
