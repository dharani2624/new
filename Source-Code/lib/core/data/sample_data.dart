import 'package:flutter/material.dart';

class ServiceItem {
  final String id;
  final String title;
  final String category;
  final String department;
  final String description;
  final IconData icon;
  final Color color;
  final String processingTime;
  final String fee;
  final List<String> requiredDocuments;

  const ServiceItem({
    required this.id,
    required this.title,
    required this.category,
    required this.department,
    required this.description,
    required this.icon,
    required this.color,
    this.processingTime = '5–7 working days',
    this.fee = 'Nominal fee applies',
    this.requiredDocuments = const ['Valid Government ID', 'Address Proof'],
  });
}

class NoticeItem {
  final String id;
  final String title;
  final String summary;
  final String date;
  final String department;
  final bool isUrgent;

  const NoticeItem({
    required this.id,
    required this.title,
    required this.summary,
    required this.date,
    required this.department,
    this.isUrgent = false,
  });
}

class ContactItem {
  final String name;
  final String role;
  final String phone;
  final String hours;
  final IconData icon;
  final bool isEmergency;

  const ContactItem({
    required this.name,
    required this.role,
    required this.phone,
    required this.hours,
    required this.icon,
    this.isEmergency = false,
  });
}

class SampleData {
  SampleData._();

  static const List<ServiceItem> services = [
    ServiceItem(
      id: 'birth',
      title: 'Birth Certificate',
      category: 'Certificates',
      department: 'Civil Registry',
      description: 'Apply for a new birth certificate or download a certified copy.',
      icon: Icons.child_care_outlined,
      color: Color(0xFF4F46E5),
      processingTime: '3–5 working days',
      fee: 'Free within 21 days',
      requiredDocuments: [
        'Hospital Birth Record',
        'Parents’ Valid ID Proof',
        'Residential Address Proof',
      ],
    ),
    ServiceItem(
      id: 'death',
      title: 'Death Certificate',
      category: 'Certificates',
      department: 'Civil Registry',
      description: 'Register a death record and obtain an official municipal certificate.',
      icon: Icons.assignment_outlined,
      color: Color(0xFF475569),
      processingTime: '3–5 working days',
      fee: 'Free within 21 days',
      requiredDocuments: [
        'Medical Cause of Death Certificate',
        'Deceased ID Proof',
        'Applicant ID Proof',
      ],
    ),
    ServiceItem(
      id: 'tax',
      title: 'Property Tax',
      category: 'Payments',
      department: 'Revenue Dept.',
      description: 'View property assessments, calculate dues, and pay tax online.',
      icon: Icons.account_balance_outlined,
      color: Color(0xFF0F3460),
      processingTime: 'Instant receipt',
      fee: 'Based on property valuation',
      requiredDocuments: [
        'Property Assessment Number',
        'Previous Tax Receipt (if any)',
      ],
    ),
    ServiceItem(
      id: 'water',
      title: 'Water Supply',
      category: 'Utilities',
      department: 'Public Works',
      description: 'Request new water connections, check billing, or report leaks.',
      icon: Icons.water_drop_outlined,
      color: Color(0xFF0284C7),
      processingTime: '7–10 working days',
      fee: 'Standard connection charges',
      requiredDocuments: [
        'Property Ownership Proof',
        'Latest Property Tax Receipt',
        'Applicant ID Proof',
      ],
    ),
    ServiceItem(
      id: 'sanitation',
      title: 'Sanitation',
      category: 'Sanitation',
      department: 'Health & Sanitation',
      description: 'Garbage pickup schedules, street cleaning, and waste complaints.',
      icon: Icons.recycling_outlined,
      color: Color(0xFF0D9488),
      processingTime: '24–48 hours',
      fee: 'No service fee',
      requiredDocuments: [
        'Ward Number / Street Address',
        'Brief Issue Description (for complaints)',
      ],
    ),
    ServiceItem(
      id: 'building',
      title: 'Building Permission',
      category: 'Permissions',
      department: 'Town Planning',
      description: 'Apply for residential or commercial construction plan approvals.',
      icon: Icons.apartment_outlined,
      color: Color(0xFF7C3AED),
      processingTime: '15–30 working days',
      fee: 'Calculated by built-up area',
      requiredDocuments: [
        'Approved Site Plan & Blueprint',
        'Land Ownership Deed',
        'No Objection Certificates (NOC)',
      ],
    ),
    ServiceItem(
      id: 'trade',
      title: 'Trade Licence',
      category: 'Permissions',
      department: 'Licensing Wing',
      description: 'Register a new business trade licence or renew an existing one.',
      icon: Icons.storefront_outlined,
      color: Color(0xFFD97706),
      processingTime: '7–14 working days',
      fee: 'Based on business category',
      requiredDocuments: [
        'Business Address Proof / Lease Deed',
        'Applicant ID & PAN',
        'Fire / Health NOC (if applicable)',
      ],
    ),
  ];

  static const List<NoticeItem> notices = [
    NoticeItem(
      id: 'n1',
      title: 'Scheduled Water Supply Maintenance',
      summary:
          'Wards 4, 5, and 6 will experience reduced water pressure on Sunday from 8:00 AM to 2:00 PM due to pipeline upgrades.',
      date: '26 Dec 2026',
      department: 'Public Works',
      isUrgent: true,
    ),
    NoticeItem(
      id: 'n2',
      title: 'Property Tax Early-Bird Rebate',
      summary:
          'Citizens paying annual property tax before 31 January are eligible for a 5% early payment rebate.',
      date: '22 Dec 2026',
      department: 'Revenue Dept.',
    ),
    NoticeItem(
      id: 'n3',
      title: 'Special Cleanliness Drive — Zone B',
      summary:
          'Weekend community waste segregation and park cleanup camp starting at Central Square at 7:00 AM.',
      date: '19 Dec 2026',
      department: 'Health & Sanitation',
    ),
  ];

  static const List<ContactItem> contacts = [
    ContactItem(
      name: 'Emergency Control Room',
      role: '24x7 Municipal Helpline',
      phone: '1800-425-0100',
      hours: 'Open 24 Hours',
      icon: Icons.emergency_outlined,
      isEmergency: true,
    ),
    ContactItem(
      name: 'Fire & Rescue Services',
      role: 'Immediate Emergency Dispatch',
      phone: '101',
      hours: 'Open 24 Hours',
      icon: Icons.local_fire_department_outlined,
      isEmergency: true,
    ),
    ContactItem(
      name: 'Water Supply Desk',
      role: 'Complaints & New Connections',
      phone: '044-2538-4520',
      hours: 'Mon – Sat, 9 AM – 6 PM',
      icon: Icons.water_drop_outlined,
    ),
    ContactItem(
      name: 'Sanitation Supervisor',
      role: 'Garbage Collection & Hygiene',
      phone: '044-2538-4590',
      hours: 'Mon – Sat, 8 AM – 5 PM',
      icon: Icons.cleaning_services_outlined,
    ),
  ];
}
