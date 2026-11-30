import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Representation of a dashboard feature block.
class FeatureItem {
  final String key;
  final IconData icon;
  final Color color;

  const FeatureItem({
    required this.key,
    required this.icon,
    required this.color,
  });
}

/// Simulated central data repository for GramConnect V1.
/// Implements network latency simulation and randomized or triggerable error/empty results.
class MockData {
  MockData._();

  /// List of core features displayed on the Home Dashboard.
  static const List<FeatureItem> dashboardFeatures = [
    FeatureItem(
      key: 'our_village',
      icon: Icons.gite_rounded,
      color: AppColors.primaryLight,
    ),
    FeatureItem(
      key: 'village_notices',
      icon: Icons.campaign_rounded,
      color: AppColors.noticeAmber,
    ),
    FeatureItem(
      key: 'community',
      icon: Icons.people_alt_rounded,
      color: AppColors.tertiaryLight,
    ),
    FeatureItem(
      key: 'important_places',
      icon: Icons.map_rounded,
      color: AppColors.agriBrown,
    ),
    FeatureItem(
      key: 'emergency_contacts',
      icon: Icons.contact_phone_rounded,
      color: AppColors.emergencyRed,
    ),
    FeatureItem(
      key: 'govt_services',
      icon: Icons.account_balance_rounded,
      color: AppColors.infoBlue,
    ),
    FeatureItem(
      key: 'events_festivals',
      icon: Icons.festival_rounded,
      color: AppColors.eventPurple,
    ),
    FeatureItem(
      key: 'village_news',
      icon: Icons.newspaper_rounded,
      color: AppColors.tertiaryLight,
    ),
    FeatureItem(
      key: 'agri_info',
      icon: Icons.agriculture_rounded,
      color: AppColors.primaryLight,
    ),
    FeatureItem(
      key: 'help_feedback',
      icon: Icons.feedback_rounded,
      color: AppColors.agriBrown,
    ),
    FeatureItem(
      key: 'more_info',
      icon: Icons.info_rounded,
      color: AppColors.infoBlue,
    ),
  ];

  /// Simulates fetching items for a given feature.
  /// Set [simulateError] or [simulateEmpty] to explicitly test resilience.
  static Future<List<Map<String, String>>> fetchFeatureData(
    String featureKey, {
    bool simulateError = false,
    bool simulateEmpty = false,
  }) async {
    // Simulate mobile network delay (1.2 seconds)
    await Future.delayed(const Duration(milliseconds: 1200));

    if (simulateError) {
      throw Exception('Simulated network error. Please try again.');
    }

    if (simulateEmpty) {
      return [];
    }

    // Static details data based on feature key
    switch (featureKey) {
      case 'our_village':
        return [
          {'title': 'Administrative Details', 'value': 'Gram Panchayat Dhawalpuri, Taluka Parner, Dist. Ahilyanagar (Ahmednagar), Maharashtra - 414304'},
          {'title': 'Demographics & Area', 'value': 'Population: 7,873 (Census) | Households: 1,535 | Total Geographical Area: 2,840 Hectares'},
          {'title': 'Village Sarpanch & Administration', 'value': 'Mrs. Sunita Patil (Sarpanch) | Shri Balasaheb Thube (Up-Sarpanch) | Shri Sandeep Darekar (Gram Sevak)'},
          {'title': 'Historic Landmarks', 'value': 'Shri Durgadevi Mandir (Medieval Stone Temple), Kalu Dam Reservoir Catchment Area, Maruti Chowk'},
          {'title': 'Primary Agriculture', 'value': 'Garwa/Pol Onion, Hybrid Bajra, Soybean, Wheat, Jowar, and Fodder Crops'},
          {'title': 'Village Economy & Cooperatives', 'value': 'Dhawalpuri Sahakari Dudh Utpadak Sanstha (Daily collection: 3,200 Litres), Sunday Weekly Market (Bazar)'},
          {'title': 'Key Infrastructure', 'value': 'Piped drinking water via Jal Jeevan Mission, 3 Solar Lift Pumps, ZP High School, Sub-Centre PHC'},
        ];

      case 'village_notices':
        return [
          {'title': 'Bi-Annual Gram Sabha General Assembly', 'value': 'Date: Dec 5, 2026 at 10:30 AM at Gram Panchayat Bhavan. Agenda: Village development plan, water budget & PMAY verification.'},
          {'title': 'Canal Water Rotation (पाण्याचे आवर्तन)', 'value': 'Scheduled discharge from Kalu catchment canal confirmed from Dec 1 to Dec 8 for Rabi crop irrigation. Farmers requested to clean field channels.'},
          {'title': 'PM Fasal Bima Yojana (Rabi PMFBY) Deadline', 'value': 'Last date for Rabi crop insurance registration is Dec 15. Submit 7/12 extract, sowing declaration, and Aadhaar at Village CSC.'},
          {'title': 'Free Cattle Foot-and-Mouth (FMD) Vaccination Camp', 'value': 'Animal Husbandry Dept camp on Friday, 9:00 AM to 3:00 PM at Veterinary Dispensary near Bus Stand.'},
          {'title': 'Agricultural Power Feeder Maintenance', 'value': 'MSEDCL planned maintenance on Thursday (10:00 AM - 2:00 PM) for transformer upkeep on East rural feeder line.'},
        ];

      case 'community':
        return [
          {'title': 'Dhawalpuri Shetkari Samiti (शेतकरी मंच)', 'value': 'High-yielding Rabi onion nursery seedlings (Phule Samarth variety) available at cooperative nursery near Kalu road.'},
          {'title': 'Mahalaxmi Mahila Bachat Gat', 'value': 'Handmade spices, roasted papad, and tailoring work showcase scheduled for Sunday at Samaj Mandir Sabhagruh.'},
          {'title': 'Veer Hanuman Yuva Krida Mandal', 'value': 'Daily morning Kabaddi drills and physical fitness training at ZP School ground starting 6:00 AM. Open to all youth.'},
          {'title': 'Cooperative Dairy Advisory', 'value': 'Evening milk collection timing revised to 6:00 PM - 8:30 PM due to winter schedule. Direct bank DBT credits verified.'},
          {'title': 'Dhawalpuri Public Library & Study Room', 'value': 'Received 120 new competitive exam reference books (MPSC/UPSC/Police Bharti). Free study room open daily from 6 AM to 10 PM.'},
        ];

      case 'important_places':
        return [
          {'title': 'Shri Durgadevi Temple', 'value': 'Location: Village Center, Dhawalpuri | Open: 5:30 AM - 9:00 PM | Contact: +91 2488 245100'},
          {'title': 'Gram Panchayat Bhavan & Suvidha Kendra', 'value': 'Location: Panchayat Chowk, Dhawalpuri | Hours: 10:00 AM - 5:30 PM (Mon-Fri) | Contact: 02488-245105'},
          {'title': 'Primary Health Sub-Centre (PHC)', 'value': 'Location: Main Road, Opposite GP Office | 24/7 Emergency & Maternity | Contact: 02488-245120'},
          {'title': 'Zilla Parishad Primary & High School', 'value': 'Location: Near Maruti Chowk, Dhawalpuri | Hours: 9:30 AM - 4:30 PM | Contact: 02488-245112'},
          {'title': 'Dhawalpuri Sahakari Dudh Sanstha', 'value': 'Location: Agri Extension Road | Collection: 6:00 AM - 8:30 AM & 6:00 PM - 8:30 PM | Contact: 02488-245130'},
          {'title': 'Kalu Dam Reservoir & Catchment', 'value': 'Location: Near Dhawalpuri Hills | Scenic Natural Viewpoint & Canal Gate | Water Resources Dept'},
        ];

      case 'emergency_contacts':
        return [
          {'title': 'National Emergency Helpline (Police / Fire / Medical)', 'value': '112 (Toll-Free, 24x7 Emergency Response)'},
          {'title': 'Government Ambulance Service (MEMS Ambulance)', 'value': '108 / 102 (Toll-Free 24x7 Medical Response)'},
          {'title': 'Parner Police Station (ग्रामीण पोलीस ठाणे)', 'value': '02488-221333 / 112'},
          {'title': 'Dhawalpuri Primary Health Centre (PHC)', 'value': '02488-245120 (OPD, Emergency & Maternity)'},
          {'title': 'MSEDCL Electricity Complaints (महावितरण)', 'value': '1912 / 1800-212-3435 (Toll-Free 24x7)'},
          {'title': 'Fire & Emergency Services Ahilyanagar', 'value': '101 / 0241-2470101'},
          {'title': 'District Disaster Management Control Room', 'value': '1077 / 0241-2323844'},
          {'title': 'Women & Child Helpline', 'value': '1091 (Women Helpline) / 1098 (Childline)'},
          {'title': 'Kisan Call Centre (Farmer Advisory)', 'value': '1800-180-1551 (6:00 AM - 10:00 PM)'},
          {'title': 'Gram Panchayat Office Emergency Desk', 'value': '02488-245105 (Office hours: 10:00 AM - 5:30 PM)'},
        ];

      case 'govt_services':
        return [
          {'title': 'Digital 7/12 & 8A Land Records (महाभूमि)', 'value': 'Download digitally signed 7/12, 8A, and Ferfar land title extracts online via Mahabhumi portal or collect from Village CSC.'},
          {'title': 'PM Kisan Samman Nidhi & Namo Shetkari Yojana', 'value': 'Verify e-KYC and Aadhaar bank-seeding status at Village Panchayat CSC desk. Annual combined benefit: ₹12,000.'},
          {'title': 'Income & Caste Certificates (आपले सरकार)', 'value': 'Apply for Tahsildar-attested income and caste certificates with guaranteed 7-day delivery under Right to Services Act.'},
          {'title': 'Mahadbt Agricultural Schemes & Subsidies', 'value': 'Apply for up to 80% subsidy on drip irrigation, solar agricultural water pumps (PM-KUSUM), and farm implements under SMAM.'},
          {'title': 'Ayushman Bharat - PMJAY / MJPJAY Health Cover', 'value': 'Cashless hospitalization cover up to ₹5 Lakhs per family per year for secondary and tertiary healthcare in empanelled hospitals.'},
        ];

      case 'events_festivals':
        return [
          {'title': 'Annual Shri Durgadevi Jatra & Palakhi Utsav', 'value': 'Annual village festival featuring traditional Palakhi procession, wrestling tournament (कुस्त्यांची भव्य दंगल), and bhajan sandhya. Date: Dec 12-14, 2026.'},
          {'title': 'Taluka Krishi Melawa & Soil Health Workshop', 'value': 'Live demonstration of drip automation and bio-fertilizer usage led by KVK Dahigaon agronomy experts. Date: Dec 18, 2026 at 11:00 AM.'},
          {'title': 'Mega Blood Donation & Free Health Screening Camp', 'value': 'Organized by Dhawalpuri Youth Forum in collaboration with Ahilyanagar Civil Hospital. Date: Dec 20, 2026 at Samaj Mandir.'},
          {'title': 'Sant Gadge Baba Swachhata Shramdaan', 'value': 'Community cleanliness drive along temple precinct, school campus, and drainage lanes. First Sunday of every month at 7:00 AM.'},
        ];

      case 'agri_info':
        return [
          {'title': 'Parner Mandi Daily Market Rates (बाजारभाव)', 'value': 'Average Onion: ₹2,150 - ₹2,750/Qtl | Hybrid Bajra: ₹2,280 - ₹2,450/Qtl | Soybean: ₹4,300 - ₹4,650/Qtl (Updated daily via MSAMB).'},
          {'title': 'IMD Weather Advisory for Parner Taluka', 'value': 'Clear skies with mild morning fog. Min Temp: 14°C, Max Temp: 29°C. Favorable conditions for Rabi wheat, gram, and winter vegetable growth.'},
          {'title': 'Crop Advisory: Rabi Onion & Gram Management', 'value': 'Inspect nursery beds for thrips infestation. Spray recommended neem oil or bio-pesticide as per MPKV Rahuri agronomy guidelines.'},
          {'title': 'Soil & Water Testing Facilities', 'value': 'Submit soil and irrigation water samples at Dhawalpuri Agriculture Sub-centre for NPK, pH, and electrical conductivity analysis.'},
        ];

      case 'help_feedback':
        return [
          {'title': 'Gram Panchayat Citizen Grievance Desk', 'value': 'Submit grievances regarding street lights, drinking water pipeline leaks, or road repairs. Action within 48 hours.'},
          {'title': 'Panchayat Samiti Parner Helpdesk', 'value': 'Administrative feedback and guidance line: 02488-221320 (Office hours: 10:00 AM - 5:30 PM).'},
          {'title': 'Community Suggestion Portal', 'value': 'Propose new community sports events, village library additions, or tree plantation sites directly via GramConnect.'},
        ];

      case 'more_info':
        return [
          {'title': 'About GramConnect Dhawalpuri', 'value': 'GramConnect is an open digital governance and community services portal built for the residents, farmers, and youth of Dhawalpuri village.'},
          {'title': 'Administrative Jurisdiction', 'value': 'Village: Dhawalpuri | Taluka: Parner | District: Ahilyanagar (Ahmednagar) | State: Maharashtra | PIN: 414304'},
          {'title': 'Digital Public Infrastructure', 'value': 'Aligned with Digital India, Aaple Sarkar, and National e-Governance Plan (NeGP) for grassroots citizen empowerment.'},
          {'title': 'Software Version & Technology', 'value': 'GramConnect v1.0.0 (Production Release) | Optimized for Android, iOS & Windows Desktop'},
        ];

      default:
        return [
          {'title': 'Default Information', 'value': 'Information available soon.'}
        ];
    }
  }
}
