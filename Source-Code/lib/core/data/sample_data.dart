import 'package:flutter/material.dart';

class ServiceItem {
  final String id;
  final String title;
  final String category;
  final String department;
  final String description;
  final IconData icon;
  final Color color;

  const ServiceItem({
    required this.id,
    required this.title,
    required this.category,
    required this.department,
    required this.description,
    required this.icon,
    required this.color,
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
      id: 'tax',
      title: 'Property Tax',
      category: 'Payments',
      department: 'Revenue Dept.',
      description: 'View assessments, calculate dues, and pay online.',
      icon: Icons.account_balance_outlined,
      color: Color(0xFF0F3460),
    ),
    ServiceItem(
      id: 'water',
      title: 'Water & Drainage',
      category: 'Utilities',
      department: 'Public Works',
      description: 'New connections, billing info, and leak reporting.',
      icon: Icons.water_drop_outlined,
      color: Color(0xFF0284C7),
    ),
    ServiceItem(
      id: 'waste',
      title: 'Waste Management',
      category: 'Sanitation',
      department: 'Health & Sanitation',
      description: 'Door-to-door pickup schedules and recycling points.',
      icon: Icons.recycling_outlined,
      color: Color(0xFF0D9488),
    ),
    ServiceItem(
      id: 'birth',
      title: 'Birth & Death Cert.',
      category: 'Certificates',
      department: 'Civil Registry',
      description: 'Apply for official certificates and track status.',
      icon: Icons.description_outlined,
      color: Color(0xFF4F46E5),
    ),
    ServiceItem(
      id: 'lights',
      title: 'Street Lights',
      category: 'Utilities',
      department: 'Electrical Wing',
      description: 'Report faulty street lights in your ward.',
      icon: Icons.lightbulb_outline,
      color: Color(0xFFD97706),
    ),
    ServiceItem(
      id: 'permits',
      title: 'Building Permits',
      category: 'Certificates',
      department: 'Town Planning',
      description: 'Plan approvals, zoning rules, and permit renewals.',
      icon: Icons.apartment_outlined,
      color: Color(0xFF7C3AED),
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
