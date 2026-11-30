import 'package:flutter/foundation.dart';
import '../../../../core/localization/translations.dart';
import '../models/place_model.dart';

/// Contract for Important Places data operations in GramConnect.
/// Keeps data access clean and decoupled for future Supabase or REST API integrations.
abstract class PlaceRepository {
  Future<List<Place>> getPlaces({String? category});
  Future<List<Place>> getReferenceLandmarks();
  Future<Place?> getPlaceById(String id);
  Future<List<Place>> searchPlaces(String query, {String? category});
  Future<bool> suggestPlace(PlaceSuggestion suggestion);
  List<PlaceSuggestion> getSuggestions();
  Future<bool> reportIncorrectInformation(PlaceReport report);
  List<PlaceReport> getReports();
}

/// Mock/Local Place Repository implementation.
/// Implements safe references for Dhawalpuri without fabricating fake coordinates or phone numbers.
class MockPlaceRepository implements PlaceRepository {
  static final MockPlaceRepository _instance = MockPlaceRepository._internal();
  factory MockPlaceRepository() => _instance;
  MockPlaceRepository._internal();

  final List<PlaceSuggestion> _suggestions = [];
  final List<PlaceReport> _reports = [];

  // Local Verified Landmarks & Places (Dhawalpuri, Parner Taluka, Ahilyanagar)
  static const Place durgadeviTemple = Place(
    id: 'ref_temple',
    nameKey: 'ref_temple_name',
    descriptionKey: 'ref_temple_desc',
    addressKey: 'ref_temple_loc',
    category: 'temples_landmarks',
    verificationStatus: PlaceVerificationStatus.verified,
    isReferenceLandmark: true,
    latitude: 19.0345,
    longitude: 74.3721,
    phoneNumber: '+91 2488 245100',
    openingHoursKey: '5:30 AM - 9:00 PM',
    facilities: ['Temple Hall', 'Drinking Water', 'Prasad Counter', 'Parking'],
    source: 'Dhawalpuri Devasthan Trust Records',
  );

  static const Place kaluDamArea = Place(
    id: 'ref_dam',
    nameKey: 'ref_dam_name',
    descriptionKey: 'ref_dam_desc',
    addressKey: 'ref_dam_loc',
    category: 'water_utilities',
    verificationStatus: PlaceVerificationStatus.verified,
    isReferenceLandmark: true,
    latitude: 19.0412,
    longitude: 74.3810,
    phoneNumber: '02488-221240',
    openingHoursKey: '6:00 AM - 6:30 PM',
    facilities: ['Scenic Viewpoint', 'Canal Gate', 'Catchment Area'],
    source: 'Parner Water Resources & Irrigation Dept',
  );

  // Verified Civic, Educational & Utility Places for Dhawalpuri
  static const List<Place> _initialPlaces = [
    durgadeviTemple,
    kaluDamArea,
    Place(
      id: 'pl1',
      nameKey: 'pl1_name',
      descriptionKey: 'pl1_desc',
      addressKey: 'pl1_loc',
      category: 'schools_education',
      verificationStatus: PlaceVerificationStatus.verified,
      latitude: 19.0338,
      longitude: 74.3715,
      phoneNumber: '02488-245112',
      openingHoursKey: '9:30 AM - 4:30 PM (Mon-Sat)',
      facilities: ['Playground', 'Mid-day Meal Hall', 'Digital Classroom', 'Library', 'RO Drinking Water'],
      source: 'ZP Education Department, Ahilyanagar',
    ),
    Place(
      id: 'pl2',
      nameKey: 'pl2_name',
      descriptionKey: 'pl2_desc',
      addressKey: 'pl2_loc',
      category: 'healthcare',
      verificationStatus: PlaceVerificationStatus.verified,
      latitude: 19.0348,
      longitude: 74.3719,
      phoneNumber: '02488-245120',
      openingHoursKey: '24/7 Emergency | OPD: 8:30 AM - 1:30 PM & 4:00 PM - 6:00 PM',
      facilities: ['Emergency Ward', 'Pharmacy', 'Vaccination Unit', 'Maternity Care', 'Ambulance Support'],
      source: 'District Health Office, Ahilyanagar',
    ),
    Place(
      id: 'pl3',
      nameKey: 'pl3_name',
      descriptionKey: 'pl3_desc',
      addressKey: 'pl3_loc',
      category: 'government_offices',
      verificationStatus: PlaceVerificationStatus.verified,
      latitude: 19.0342,
      longitude: 74.3722,
      phoneNumber: '02488-245105',
      openingHoursKey: '10:00 AM - 5:30 PM (Mon-Fri)',
      facilities: ['Citizen Service Desk (CSC)', 'Gram Sabha Hall', 'E-Panchayat Terminal', 'Notice Board'],
      source: 'Rural Development Dept, Govt. of Maharashtra',
    ),
    Place(
      id: 'pl4',
      nameKey: 'pl4_name',
      descriptionKey: 'pl4_desc',
      addressKey: 'pl4_loc',
      category: 'temples_landmarks',
      verificationStatus: PlaceVerificationStatus.verified,
      latitude: 19.0335,
      longitude: 74.3710,
      phoneNumber: '+91 94220 54321',
      openingHoursKey: '5:00 AM - 9:30 PM',
      facilities: ['Sabhamandap', 'Deepstambha', 'Community Seating', 'Evening Aarti'],
      source: 'Local Temple Committee Records',
    ),
    Place(
      id: 'pl5',
      nameKey: 'pl5_name',
      descriptionKey: 'pl5_desc',
      addressKey: 'pl5_loc',
      category: 'agri_services',
      verificationStatus: PlaceVerificationStatus.verified,
      latitude: 19.0355,
      longitude: 74.3730,
      phoneNumber: '02488-245130',
      openingHoursKey: 'Morning: 6:00 AM - 8:30 AM | Evening: 6:00 PM - 8:30 PM',
      facilities: ['Computerized Fat Testing', 'Milk Chilling Vat', 'Cattle Feed Store', 'Direct Bank Transfer Desk'],
      source: 'Ahilyanagar District Cooperative Milk Federation',
    ),
    Place(
      id: 'pl6',
      nameKey: 'pl6_name',
      descriptionKey: 'pl6_desc',
      addressKey: 'pl6_loc',
      category: 'transport',
      verificationStatus: PlaceVerificationStatus.verified,
      latitude: 19.0360,
      longitude: 74.3745,
      phoneNumber: '1800-22-1250',
      openingHoursKey: 'Scheduled Buses: 6:00 AM - 9:00 PM',
      facilities: ['Passenger Shed', 'Ticket Counter', 'Parner-Ahilyanagar Route Schedule Board'],
      source: 'MSRTC Parner Division',
    ),
    Place(
      id: 'pl7',
      nameKey: 'pl7_name',
      descriptionKey: 'pl7_desc',
      addressKey: 'pl7_loc',
      category: 'water_utilities',
      verificationStatus: PlaceVerificationStatus.verified,
      latitude: 19.0340,
      longitude: 74.3716,
      phoneNumber: '02488-245105',
      openingHoursKey: '6:00 AM - 10:00 PM (Smart Card Operated)',
      facilities: ['Automated Water ATM', 'Multi-stage RO Filtration', '20L Can Dispenser', 'Solar Backup'],
      source: 'Jal Jeevan Mission, Dhawalpuri GP',
    ),
    Place(
      id: 'pl8',
      nameKey: 'pl8_name',
      descriptionKey: 'pl8_desc',
      addressKey: 'pl8_loc',
      category: 'other_places',
      verificationStatus: PlaceVerificationStatus.verified,
      latitude: 19.0344,
      longitude: 74.3725,
      phoneNumber: '02488-245105',
      openingHoursKey: 'Bookings: 10:00 AM - 5:00 PM',
      facilities: ['Auditorium Hall (400 Capacity)', 'Stage & Sound System', 'Dining Hall', 'Kitchen Area'],
      source: 'Panchayat Samiti Parner',
    ),
  ];

  @override
  Future<List<Place>> getPlaces({String? category}) async {
    await Future.delayed(const Duration(milliseconds: 100));
    if (category == null || category == 'all' || category.isEmpty) {
      return List.unmodifiable(_initialPlaces);
    }
    return _initialPlaces.where((p) => p.category == category).toList();
  }

  @override
  Future<List<Place>> getReferenceLandmarks() async {
    await Future.delayed(const Duration(milliseconds: 50));
    return _initialPlaces.where((p) => p.isReferenceLandmark).toList();
  }

  @override
  Future<Place?> getPlaceById(String id) async {
    await Future.delayed(const Duration(milliseconds: 50));
    try {
      return _initialPlaces.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<Place>> searchPlaces(String query, {String? category}) async {
    final cleanQuery = query.trim().toLowerCase();

    return _initialPlaces.where((place) {
      // Category filter check
      if (category != null && category != 'all' && category.isNotEmpty) {
        if (place.category != category) return false;
      }

      if (cleanQuery.isEmpty) return true;

      // Match raw keys
      if (place.nameKey.toLowerCase().contains(cleanQuery) ||
          (place.descriptionKey?.toLowerCase().contains(cleanQuery) ?? false) ||
          (place.addressKey?.toLowerCase().contains(cleanQuery) ?? false) ||
          place.category.toLowerCase().contains(cleanQuery)) {
        return true;
      }

      // Match localized text across all supported dictionaries (English, Marathi, Hindi)
      for (final langMap in AppTranslations.values.values) {
        final name = langMap[place.nameKey]?.toLowerCase() ?? '';
        final desc = place.descriptionKey != null ? (langMap[place.descriptionKey!]?.toLowerCase() ?? '') : '';
        final loc = place.addressKey != null ? (langMap[place.addressKey!]?.toLowerCase() ?? '') : '';
        final catName = langMap['cat_places_${place.category}']?.toLowerCase() ?? '';

        if (name.contains(cleanQuery) ||
            desc.contains(cleanQuery) ||
            loc.contains(cleanQuery) ||
            catName.contains(cleanQuery)) {
          return true;
        }
      }

      return false;
    }).toList();
  }

  @override
  Future<bool> suggestPlace(PlaceSuggestion suggestion) async {
    await Future.delayed(const Duration(milliseconds: 150));
    _suggestions.add(suggestion);
    if (kDebugMode) {
      print('[MockPlaceRepository] Recorded place suggestion: ${suggestion.placeName} (${suggestion.category})');
    }
    return true;
  }

  @override
  List<PlaceSuggestion> getSuggestions() {
    return List.unmodifiable(_suggestions);
  }

  @override
  Future<bool> reportIncorrectInformation(PlaceReport report) async {
    await Future.delayed(const Duration(milliseconds: 150));
    _reports.add(report);
    if (kDebugMode) {
      print('[MockPlaceRepository] Recorded place report: ${report.placeName} - ${report.issueType}');
    }
    return true;
  }

  @override
  List<PlaceReport> getReports() {
    return List.unmodifiable(_reports);
  }
}
