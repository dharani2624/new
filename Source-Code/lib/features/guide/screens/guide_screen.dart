import 'package:flutter/material.dart';
import '../../../app/theme/app_theme.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  static const _guides = [
    (
      'How to Pay Property Tax',
      'Locate your assessment number, review annual dues, and complete payment online or at your ward office.',
      Icons.account_balance_outlined,
      Color(0xFF0F3460),
    ),
    (
      'Applying for Birth & Death Certificates',
      'Submit hospital records, valid ID proof, and residential address details at the Civil Registry portal.',
      Icons.description_outlined,
      Color(0xFF4F46E5),
    ),
    (
      'Waste Segregation Guidelines',
      'Separate wet (organic), dry (recyclable), and hazardous household waste for daily morning collection.',
      Icons.recycling_outlined,
      Color(0xFF0D9488),
    ),
    (
      'Water Connection & Leak Reporting',
      'Keep your property ID ready to request a new connection or report a broken pipeline in your street.',
      Icons.water_drop_outlined,
      Color(0xFF0284C7),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Municipality Guide')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _guides.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final (title, description, icon, color) = _guides[index];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, color: color, size: 24),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          description,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
