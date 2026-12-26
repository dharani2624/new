import 'package:flutter/material.dart';
import '../../../app/theme/app_theme.dart';

class _ProcedureGuide {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final List<String> steps;
  final String example;

  const _ProcedureGuide({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.steps,
    required this.example,
  });
}

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  static const List<_ProcedureGuide> _guides = [
    _ProcedureGuide(
      title: 'Birth Certificate',
      subtitle: 'Register a newborn and get an official certificate',
      icon: Icons.child_care_outlined,
      color: Color(0xFF4F46E5),
      steps: [
        'Collect the hospital birth record or discharge summary.',
        'Confirm the birth entry with your local municipal registrar.',
        'Submit the application form with parents’ valid ID and address proof.',
        'Download or collect the signed certificate after verification.',
      ],
      example:
          'Example: If a baby is born on May 10, the hospital submits the birth event to the registrar. Parents then verify the spelling of names on the portal before downloading the certificate.',
    ),
    _ProcedureGuide(
      title: 'Death Certificate',
      subtitle: 'Register a death record with the Civil Registry',
      icon: Icons.assignment_outlined,
      color: Color(0xFF475569),
      steps: [
        'Obtain the medical cause-of-death certificate (if applicable).',
        'Report the event to the local registrar within the prescribed window.',
        'Fill in the application with accurate details of the deceased.',
        'Collect or download the certified copy after approval.',
      ],
      example:
          'Example: A family member submits the hospital note and ID proofs at the municipal desk, verifies all personal details, and receives an acknowledgement slip to track issuance.',
    ),
    _ProcedureGuide(
      title: 'Property Tax Payment',
      subtitle: 'View dues and pay annual tax safely online',
      icon: Icons.account_balance_outlined,
      color: Color(0xFF0F3460),
      steps: [
        'Keep your property assessment or holding number ready.',
        'Open your city or state municipal corporation’s official portal.',
        'Verify the owner name, address, and calculated tax amount.',
        'Complete payment and save the official digital receipt.',
      ],
      example:
          'Example: Before the annual deadline, a homeowner enters their assessment number online, confirms the amount due, pays via UPI/card, and downloads the PDF receipt.',
    ),
    _ProcedureGuide(
      title: 'Water Supply Connection',
      subtitle: 'Request a new tap connection or report leaks',
      icon: Icons.water_drop_outlined,
      color: Color(0xFF0284C7),
      steps: [
        'Prepare property ownership proof and latest tax receipt.',
        'Submit a new connection request on the local water board portal.',
        'Allow the field engineer to complete site inspection.',
        'Pay approved connection charges and schedule meter installation.',
      ],
      example:
          'Example: A new house owner attaches their sale deed and tax receipt, tracks inspection status online, and gets the meter installed after fee confirmation.',
    ),
    _ProcedureGuide(
      title: 'Waste Segregation',
      subtitle: 'Daily household waste sorting guidelines',
      icon: Icons.recycling_outlined,
      color: Color(0xFF0D9488),
      steps: [
        'Use a green bin for wet/organic waste (food scraps, leaves).',
        'Use a blue bin for dry/recyclable waste (paper, clean plastic, metal).',
        'Keep hazardous items (batteries, medicines, glass) separate.',
        'Hand over sorted waste during your ward’s morning collection round.',
      ],
      example:
          'Example: Rinse plastic milk packets before placing them in the blue bin, and keep vegetable peels in the green bin for composting.',
    ),
    _ProcedureGuide(
      title: 'Building Permission',
      subtitle: 'Get construction plans approved before building',
      icon: Icons.apartment_outlined,
      color: Color(0xFF7C3AED),
      steps: [
        'Check local zoning and building setback rules for your plot.',
        'Get a site plan and drawings prepared by a registered architect.',
        'Upload documents and pay scrutiny fees on the official portal.',
        'Wait for approval before beginning construction work.',
      ],
      example:
          'Example: Before adding a first floor to a home, the owner submits the architect’s plan and ownership deed to obtain written municipal approval.',
    ),
    _ProcedureGuide(
      title: 'Trade Licence',
      subtitle: 'Register or renew a commercial business licence',
      icon: Icons.storefront_outlined,
      color: Color(0xFFD97706),
      steps: [
        'Confirm if your business category requires a municipal trade licence.',
        'Prepare shop address proof/lease deed and applicant ID.',
        'Submit the application online with any required NOCs.',
        'Pay the prescribed fee and download the issued licence.',
      ],
      example:
          'Example: A new bakery owner submits the shop lease agreement and health NOC online, completes fee payment, and displays the printed licence at the counter.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Step-by-Step Guide')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _guides.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final guide = _guides[index];
          return Card(
            clipBehavior: Clip.antiAlias,
            child: ExpansionTile(
              initiallyExpanded: index == 0,
              tilePadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              leading: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: guide.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(guide.icon, color: guide.color, size: 22),
              ),
              title: Text(
                guide.title,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              subtitle: Text(
                guide.subtitle,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontSize: 12.5,
                    ),
              ),
              children: [
                const Divider(height: 16),
                ...List.generate(
                  guide.steps.length,
                  (i) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 11,
                          backgroundColor: guide.color.withOpacity(0.12),
                          child: Text(
                            '${i + 1}',
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              color: guide.color,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            guide.steps[i],
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceLight,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppTheme.cardBorder),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.lightbulb_outline,
                        size: 18,
                        color: AppTheme.alertAmber,
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          guide.example,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppTheme.textSecondary,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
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
