import 'package:flutter/material.dart';
import '../../../app/theme/app_theme.dart';

class _FaqItem {
  final String category;
  final String question;
  final String answer;
  final IconData icon;
  final Color color;

  const _FaqItem({
    required this.category,
    required this.question,
    required this.answer,
    required this.icon,
    required this.color,
  });
}

class FaqScreen extends StatefulWidget {
  const FaqScreen({super.key});

  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  String _selectedCategory = 'All';

  static const _categories = [
    'All',
    'Certificates',
    'Property Tax',
    'Water Supply',
    'Sanitation',
  ];

  static const List<_FaqItem> _faqs = [
    // Certificates
    _FaqItem(
      category: 'Certificates',
      question: 'What documents are required for a birth certificate?',
      answer:
          'Typically you need the hospital birth record or discharge summary, parents’ valid government ID proof, and residential address proof. Exact requirements may vary by municipality.',
      icon: Icons.child_care_outlined,
      color: Color(0xFF4F46E5),
    ),
    _FaqItem(
      category: 'Certificates',
      question: 'How do I apply for a death certificate?',
      answer:
          'Report the death to the local municipal registrar within the prescribed timeline, submit the medical cause-of-death certificate (if applicable) along with ID proofs, and collect or download the signed certificate after verification.',
      icon: Icons.assignment_outlined,
      color: Color(0xFF4F46E5),
    ),
    // Property Tax
    _FaqItem(
      category: 'Property Tax',
      question: 'Where can I find my property tax assessment number?',
      answer:
          'Your assessment or holding number is printed on your previous property tax receipt. Many municipal portals also let you look it up using your registered owner name or property address.',
      icon: Icons.account_balance_outlined,
      color: Color(0xFF0F3460),
    ),
    _FaqItem(
      category: 'Property Tax',
      question: 'Can I pay property tax online and get a receipt?',
      answer:
          'Yes. Most city and state municipal portals support online payments and issue an instant digital receipt. Always verify you are on an official .gov.in or municipal domain before paying.',
      icon: Icons.receipt_long_outlined,
      color: Color(0xFF0F3460),
    ),
    // Water Supply
    _FaqItem(
      category: 'Water Supply',
      question: 'How can I apply for a new municipal water connection?',
      answer:
          'Submit a connection request through your local water board portal with property ownership or tenancy proof, the latest property tax receipt, and valid ID proof. A field inspection is typically scheduled before activation.',
      icon: Icons.water_drop_outlined,
      color: Color(0xFF0284C7),
    ),
    _FaqItem(
      category: 'Water Supply',
      question: 'What should I do if there is a water leak or low pressure?',
      answer:
          'Log a complaint under Water & Drainage from the Submit a Grievance screen with your ward number and exact street location, or contact your local water supply desk.',
      icon: Icons.plumbing_outlined,
      color: Color(0xFF0284C7),
    ),
    // Sanitation
    _FaqItem(
      category: 'Sanitation',
      question: 'How should household waste be segregated?',
      answer:
          'Separate wet/organic waste (green bin) from dry/recyclable waste (blue bin), and keep hazardous waste such as batteries or medicines separate before handing them over during collection.',
      icon: Icons.recycling_outlined,
      color: Color(0xFF0D9488),
    ),
    _FaqItem(
      category: 'Sanitation',
      question: 'How do I report a missed garbage collection?',
      answer:
          'Open Submit a Grievance, choose Sanitation, and mention your ward number, street name, and date of the missed pickup so the ward sanitation team can follow up.',
      icon: Icons.delete_outline_rounded,
      color: Color(0xFF0D9488),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _selectedCategory == 'All'
        ? _faqs
        : _faqs.where((f) => f.category == _selectedCategory).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Frequently Asked Questions')),
      body: Column(
        children: [
          SizedBox(
            height: 56,
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final category = _categories[index];
                return ChoiceChip(
                  label: Text(category),
                  selected: _selectedCategory == category,
                  onSelected: (_) =>
                      setState(() => _selectedCategory = category),
                );
              },
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: filtered.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final faq = filtered[index];
                return Card(
                  clipBehavior: Clip.antiAlias,
                  child: ExpansionTile(
                    initiallyExpanded: index == 0,
                    tilePadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    leading: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: faq.color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(faq.icon, color: faq.color, size: 20),
                    ),
                    title: Text(
                      faq.question,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 2),
                      child: Text(
                        faq.category,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: faq.color,
                        ),
                      ),
                    ),
                    children: [
                      const Divider(height: 12),
                      Text(
                        faq.answer,
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: AppTheme.textSecondary,
                            ),
                      ),
                    ],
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
