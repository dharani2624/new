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
  final List<String> eligibility;
  final List<String> requiredDocuments;
  final List<String> applicationSteps;
  final String officialRefLabel;
  final String officialRefUrl;

  const ServiceItem({
    required this.id,
    required this.title,
    required this.category,
    required this.department,
    required this.description,
    required this.icon,
    required this.color,
    this.processingTime = 'Varies by municipality',
    this.fee = 'Varies by state/local body',
    this.eligibility = const ['Eligible residents within municipal limits'],
    this.requiredDocuments = const ['Valid Government ID', 'Address Proof'],
    this.applicationSteps = const [
      'Prepare required documents.',
      'Submit application online or at the ward office.',
      'Track status and collect certificate/receipt.',
    ],
    this.officialRefLabel = 'National Portal of India',
    this.officialRefUrl = 'https://www.india.gov.in',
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
      description:
          'Register a birth event with the local registrar and apply for an official certified birth certificate.',
      icon: Icons.child_care_outlined,
      color: Color(0xFF4F46E5),
      processingTime: 'Varies by state/municipality (typically days after registration)',
      fee: 'Check local municipal rules (late registration fees may apply)',
      eligibility: [
        'Parents or legal guardians of a child born within municipal limits.',
        'Hospital/institution authority for institutional births.',
      ],
      requiredDocuments: [
        'Hospital Birth Record / Discharge Summary',
        'Parents’ Valid Government ID Proof',
        'Residential Address Proof',
      ],
      applicationSteps: [
        'Verify the birth registration entry on the Civil Registration System or local portal.',
        'Fill out the birth certificate application with accurate child and parent details.',
        'Upload or submit the required supporting documents.',
        'Download or collect the signed certificate after verification.',
      ],
      officialRefLabel: 'Civil Registration System (crsorgi.gov.in)',
      officialRefUrl: 'https://crsorgi.gov.in',
    ),
    ServiceItem(
      id: 'death',
      title: 'Death Certificate',
      category: 'Certificates',
      department: 'Civil Registry',
      description:
          'Register a death record with the municipal registrar and obtain an official certified death certificate.',
      icon: Icons.assignment_outlined,
      color: Color(0xFF475569),
      processingTime: 'Varies by state/municipality',
      fee: 'Check local municipal rules (late registration fees may apply)',
      eligibility: [
        'Next of kin, family member, or legally authorized representative.',
        'Hospital/medical institution for institutional deaths.',
      ],
      requiredDocuments: [
        'Medical Cause of Death Certificate (if applicable)',
        'Deceased Person’s ID Proof',
        'Applicant’s Valid Government ID Proof',
      ],
      applicationSteps: [
        'Report the death to the local registrar within the prescribed timeline.',
        'Submit the application form with accurate details of the deceased.',
        'Provide required medical and identity documents for verification.',
        'Collect or download the official death certificate once issued.',
      ],
      officialRefLabel: 'Civil Registration System (crsorgi.gov.in)',
      officialRefUrl: 'https://crsorgi.gov.in',
    ),
    ServiceItem(
      id: 'tax',
      title: 'Property Tax',
      category: 'Payments',
      department: 'Revenue Dept.',
      description:
          'Check property tax assessment details, review dues, and make payments through your state or city municipal portal.',
      icon: Icons.account_balance_outlined,
      color: Color(0xFF0F3460),
      processingTime: 'Instant digital receipt on online payment',
      fee: 'Based on local municipal assessment formula',
      eligibility: [
        'Owners of residential, commercial, or vacant properties within municipal limits.',
      ],
      requiredDocuments: [
        'Property Assessment / Holding Number',
        'Previous Property Tax Receipt (if available)',
      ],
      applicationSteps: [
        'Open your city or state municipal corporation’s official portal.',
        'Enter your property assessment or holding number to fetch dues.',
        'Verify property details and pay using an authorized payment method.',
        'Save the official payment receipt for future reference.',
      ],
      officialRefLabel: 'National Government Services Portal',
      officialRefUrl: 'https://services.india.gov.in',
    ),
    ServiceItem(
      id: 'water',
      title: 'Water Supply',
      category: 'Utilities',
      department: 'Public Works',
      description:
          'Apply for a new municipal water connection, review billing information, or report supply interruptions and leaks.',
      icon: Icons.water_drop_outlined,
      color: Color(0xFF0284C7),
      processingTime: 'Varies by local water board / municipality',
      fee: 'Standard connection & meter charges as per local bylaws',
      eligibility: [
        'Registered property owners or authorized tenants within the supply zone.',
      ],
      requiredDocuments: [
        'Property Ownership or Tenancy Proof',
        'Latest Property Tax Receipt',
        'Applicant’s Valid Government ID Proof',
      ],
      applicationSteps: [
        'Submit a new connection or service request via your local water board portal.',
        'Upload property and identity proof for site inspection.',
        'Pay applicable connection charges after approval.',
        'Schedule meter installation and connection activation.',
      ],
      officialRefLabel: 'National Government Services Portal',
      officialRefUrl: 'https://services.india.gov.in',
    ),
    ServiceItem(
      id: 'sanitation',
      title: 'Sanitation',
      category: 'Sanitation',
      department: 'Health & Sanitation',
      description:
          'Access guidance on household waste segregation, collection schedules, street cleaning, and sanitation grievances.',
      icon: Icons.recycling_outlined,
      color: Color(0xFF0D9488),
      processingTime: 'Depends on ward sanitation schedule',
      fee: 'Check local municipal solid waste rules',
      eligibility: [
        'All households, institutions, and commercial establishments within municipal limits.',
      ],
      requiredDocuments: [
        'Ward Number / Street Address (for complaints)',
        'Brief description or photo of the sanitation issue (optional)',
      ],
      applicationSteps: [
        'Segregate wet, dry, and hazardous waste as per local guidelines.',
        'Hand over waste during the scheduled collection round.',
        'If missed or unaddressed, log a sanitation grievance with your ward details.',
      ],
      officialRefLabel: 'National Portal of India (india.gov.in)',
      officialRefUrl: 'https://www.india.gov.in',
    ),
    ServiceItem(
      id: 'building',
      title: 'Building Permission',
      category: 'Permissions',
      department: 'Town Planning',
      description:
          'Information on applying for residential or commercial construction plan approvals under local building bylaws.',
      icon: Icons.apartment_outlined,
      color: Color(0xFF7C3AED),
      processingTime: 'Varies by plot size, zoning, and state portal',
      fee: 'Calculated as per local development & built-up area rules',
      eligibility: [
        'Landowners or legally authorized developers planning construction or renovation.',
      ],
      requiredDocuments: [
        'Site Plan & Architectural Drawings (by registered architect)',
        'Land Ownership Deed / Title Document',
        'Applicable NOCs (as required by local bylaws)',
      ],
      applicationSteps: [
        'Consult local zoning and building bylaws for your plot.',
        'Submit the architectural plan through the official state/city approval portal.',
        'Complete scrutiny, site verification, and fee payment.',
        'Receive the official building permit before starting construction.',
      ],
      officialRefLabel: 'National Government Services Portal',
      officialRefUrl: 'https://services.india.gov.in',
    ),
    ServiceItem(
      id: 'trade',
      title: 'Trade Licence',
      category: 'Permissions',
      department: 'Licensing Wing',
      description:
          'Overview of registering a new municipal trade licence or renewing an existing licence for commercial activities.',
      icon: Icons.storefront_outlined,
      color: Color(0xFFD97706),
      processingTime: 'Varies by business category and municipal body',
      fee: 'Based on trade type and local municipal schedule',
      eligibility: [
        'Individuals, firms, or businesses operating a commercial establishment within municipal limits.',
      ],
      requiredDocuments: [
        'Business Premises Proof / Lease Agreement',
        'Applicant’s Valid Government ID Proof',
        'Relevant NOCs (fire/health/pollution, if applicable)',
      ],
      applicationSteps: [
        'Check whether your business activity requires a trade licence locally.',
        'Submit the online application with premises and identity documents.',
        'Pay the prescribed fee and complete any required inspection.',
        'Download the issued licence and renew before expiry.',
      ],
      officialRefLabel: 'National Government Services Portal',
      officialRefUrl: 'https://services.india.gov.in',
    ),
  ];

  static const List<NoticeItem> notices = [
    NoticeItem(
      id: 'n1',
      title: 'Scheduled Water Supply Maintenance',
      summary:
          'Sample notice: Confirm exact ward timings on your local municipal portal.',
      date: '26 Dec 2026',
      department: 'Public Works',
      isUrgent: true,
    ),
    NoticeItem(
      id: 'n2',
      title: 'Property Tax Early-Bird Rebate',
      summary:
          'Sample notice: Rebate percentages and deadlines vary by municipality.',
      date: '22 Dec 2026',
      department: 'Revenue Dept.',
    ),
    NoticeItem(
      id: 'n3',
      title: 'Special Cleanliness Drive — Zone B',
      summary:
          'Sample notice: Check your local ward office for community drive schedules.',
      date: '19 Dec 2026',
      department: 'Health & Sanitation',
    ),
  ];

  static const List<ContactItem> contacts = [
    ContactItem(
      name: 'National Emergency Number',
      role: 'Single Emergency Response (India)',
      phone: '112',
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
      role: 'Sample Local Helpline — verify locally',
      phone: 'Check local portal',
      hours: 'Mon – Sat, 9 AM – 6 PM',
      icon: Icons.water_drop_outlined,
    ),
    ContactItem(
      name: 'Sanitation Supervisor',
      role: 'Sample Local Helpline — verify locally',
      phone: 'Check local portal',
      hours: 'Mon – Sat, 8 AM – 5 PM',
      icon: Icons.cleaning_services_outlined,
    ),
  ];
}
