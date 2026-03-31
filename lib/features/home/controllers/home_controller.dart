import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../main/controllers/main_controller.dart';

class HomeController extends GetxController {
  final isLoading = false.obs;
  final currentBannerIndex = 0.obs;
  final selectedCategory = 'All'.obs;
  
  // Search state
  final searchQuery = ''.obs;
  final isHomeSearchFocused = false.obs;
  final isServicesSearchFocused = false.obs;
  late TextEditingController searchController;
  late FocusNode homeSearchFocusNode;
  late FocusNode servicesSearchFocusNode;
  
  // Banner state
  late PageController pageController;
  Timer? _bannerTimer;

  void goToStore() {
    Get.find<MainController>().changeTabIndex(2);
  }

  void goToServices() {
    Get.find<MainController>().changeTabIndex(1);
  }

  final List<Map<String, dynamic>> banners = [
    {
      'title': 'Order Your Medicines',
      'subtitle': 'Professional pharmacists ready to\nhelp',
      'image': 'assets/images/slide_background_2.jpg',
      'tag': 'Expert Care',
    },
    {
      'title': 'Book Consultations',
      'subtitle': 'Consult with our experienced\ndoctors online',
      'image': 'assets/images/slide_background_3.jpg',
      'tag': 'Health First',
    },
  ];

  final List<String> categories = [
    'All',
    'Vaccination',
    'Health Check',
    'Wellness',
    'Mental Health',
  ];

  void setCategory(String category) {
    selectedCategory.value = category;
    _filterServices();
  }

  // Mock data for upcoming appointments
  final upcomingAppointments = <Map<String, dynamic>>[
    {
      'title': 'Flu Vaccination',
      'status': 'Rescheduled',
      'time': '10:00 AM',
      'date': 'Mon, Jan 27',
      'type': 'Online Consultation',
      'startsIn': 'Starts in 3 days',
    },
  ].obs;

  // Original data
  final List<Map<String, dynamic>> _allRecommendedServices = [
    {
      'title': 'NHS Flu Vaccination',
      'category': 'VACINATIONS',
      'price': 'Free',
      'duration': '15 minutes',
      'image': 'assets/images/slide_background_2.jpg',
      'consultationType': 'Online',
      'about': 'Protect yourself against seasonal influenza with our quick and safe flu vaccination service. Our trained pharmacists administer the vaccine with minimal discomfort.',
      'whoIsThisFor': 'Adults and children over 2 years old, especially recommended for those at higher risk including elderly, pregnant women, and those with chronic conditions.',
      'importantNotes': 'Please inform us of any allergies before the appointment.',
    },
    {
      'title': 'Travel Vaccination',
      'category': 'VACINATIONS',
      'price': '£234',
      'duration': '30 minutes',
      'image': 'assets/images/slide_background_3.jpg',
      'consultationType': 'In-person',
      'about': 'Comprehensive travel vaccination service including yellow fever, typhoid, and more. Get expert advice for your next trip.',
      'whoIsThisFor': 'Anyone planning to travel abroad to regions requiring specific vaccinations.',
      'importantNotes': 'Please bring your travel itinerary and previous vaccination records.',
    },
    {
      'title': 'General Health Check',
      'category': 'HEALTH CHECK',
      'price': '£50',
      'duration': '20 minutes',
      'image': 'assets/images/flu_vaccination_1.png',
      'consultationType': 'Both',
      'about': 'A comprehensive health check to monitor your vital signs, including blood pressure, BMI, and cholesterol levels.',
      'whoIsThisFor': 'Anyone looking for a regular health assessment or baseline health data.',
      'importantNotes': 'Fasting for 8 hours may be required for certain blood tests.',
    },
    {
      'title': 'Pneumonia Vaccine',
      'category': 'VACINATIONS',
      'price': '£70',
      'duration': '15 minutes',
      'image': 'assets/images/flu_vaccination_2.png',
      'consultationType': 'In-person',
      'about': 'Protection against pneumococcal infections which can cause pneumonia, meningitis, and sepsis.',
      'whoIsThisFor': 'Recommended for adults over 65 and individuals with certain long-term health conditions.',
      'importantNotes': 'Usually a one-off vaccination for most adults.',
    },
    {
      'title': 'Mental Health Support',
      'category': 'MENTAL HEALTH',
      'price': '£80',
      'duration': '45 minutes',
      'image': 'assets/images/slide_background_2.jpg',
      'consultationType': 'Online',
      'about': 'Professional support for your mental well-being with qualified therapists.',
      'whoIsThisFor': 'Anyone seeking professional mental health guidance or counseling.',
      'importantNotes': 'Confidential sessions with certified therapists via secure video link.',
    },
    {
      'title': 'Weight Management',
      'category': 'WELLNESS',
      'price': 'Free',
      'duration': '20 minutes',
      'image': 'assets/images/slide_background_3.jpg',
      'consultationType': 'Both',
      'about': 'Personalized advice and support to help you achieve and maintain a healthy weight.',
      'whoIsThisFor': 'Individuals looking to improve their health through weight management.',
      'importantNotes': 'Initial consultation involves a lifestyle assessment.',
    },
  ];

  final List<Map<String, dynamic>> _allPopularServices = [
    {
      'title': 'Flu Vaccination',
      'category': 'VACCINATIONS',
      'price': '£234',
      'duration': '15 minutes',
      'image': 'assets/images/flu_vaccination_1.png',
      'consultationType': 'Online',
    },
    {
      'title': 'Diabetes Screening',
      'category': 'HEALTH CHECK',
      'price': '£45',
      'duration': '15 minutes',
      'image': 'assets/images/onboarding_2.png',
      'consultationType': 'In-person',
    },
    {
      'title': 'Travel Consultation',
      'category': 'WELLNESS',
      'price': 'Free',
      'duration': '15 minutes',
      'image': 'assets/images/flu_vaccination_2.png',
      'consultationType': 'Both',
    },
    {
      'title': 'Allergy Testing',
      'category': 'HEALTH CHECK',
      'price': '£120',
      'duration': '30 minutes',
      'image': 'assets/images/slide_background_2.jpg',
      'consultationType': 'In-person',
    },
  ];

  final List<Map<String, dynamic>> _allTopServices = [
    {
      'title': 'NHS Flu Vaccination',
      'category': 'VACCINATIONS',
      'price': 'Free',
      'duration': '15 minutes',
      'image': 'assets/images/flu_vaccination_1.png',
      'consultationType': 'In-person',
    },
    {
      'title': 'Wellness Consultation',
      'category': 'WELLNESS',
      'price': 'Free',
      'duration': '15 minutes',
      'image': 'assets/images/slide_background_3.jpg',
      'consultationType': 'Online',
    },
    {
      'title': 'Health Assessment',
      'category': 'HEALTH CHECK',
      'price': '£99',
      'duration': '40 minutes',
      'image': 'assets/images/flu_vaccination_2.png',
      'consultationType': 'Both',
    },
  ];

  // Filtered lists
  final recommendedServices = <Map<String, dynamic>>[].obs;
  final popularServices = <Map<String, dynamic>>[].obs;
  final topServices = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    searchController = TextEditingController();
    homeSearchFocusNode = FocusNode();
    servicesSearchFocusNode = FocusNode();
    pageController = PageController();
    
    // Initialize filtered lists
    _resetLists();
    
    // Setup search listener
    searchController.addListener(() {
      searchQuery.value = searchController.text;
      _filterServices();
    });
    homeSearchFocusNode.addListener(() {
      isHomeSearchFocused.value = homeSearchFocusNode.hasFocus;
    });
    servicesSearchFocusNode.addListener(() {
      isServicesSearchFocused.value = servicesSearchFocusNode.hasFocus;
    });
    
    // Start auto-sliding banner
    _startBannerTimer();
  }

  @override
  void onClose() {
    _bannerTimer?.cancel();
    // Note: Manual disposal of TextEditingControllers in GetX onClose can cause 
    // "Used after being disposed" errors during widget tree teardown or hot reload.
    // GetX handles the lifecycle of the controller instance itself.
    pageController.dispose();
    homeSearchFocusNode.dispose();
    servicesSearchFocusNode.dispose();
    super.onClose();
  }

  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    if (homeSearchFocusNode.hasFocus) {
      homeSearchFocusNode.unfocus();
    }
    if (servicesSearchFocusNode.hasFocus) {
      servicesSearchFocusNode.unfocus();
    }
  }

  void _resetLists() {
    recommendedServices.assignAll(_allRecommendedServices);
    popularServices.assignAll(_allPopularServices);
    topServices.assignAll(_allTopServices);
  }

  void _filterServices() {
    final query = searchQuery.value.toLowerCase();
    final category = selectedCategory.value.toLowerCase();
    
    bool matchesFilter(Map<String, dynamic> s) {
      final matchesQuery = s['title'].toString().toLowerCase().contains(query) || 
                          s['category'].toString().toLowerCase().contains(query);
      final matchesCategory = category == 'all' || 
                             s['category'].toString().toLowerCase() == category ||
                             (category == 'vaccination' && s['category'].toString().toLowerCase() == 'vacinations');
      return matchesQuery && matchesCategory;
    }

    recommendedServices.assignAll(_allRecommendedServices.where(matchesFilter).toList());
    popularServices.assignAll(_allPopularServices.where(matchesFilter).toList());
    topServices.assignAll(_allTopServices.where(matchesFilter).toList());
  }

  void _startBannerTimer() {
    _bannerTimer?.cancel();
    _bannerTimer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (pageController.hasClients) {
        int nextIndex = (currentBannerIndex.value + 1) % banners.length;
        pageController.animateToPage(
          nextIndex,
          duration: const Duration(milliseconds: 800),
          curve: Curves.easeInOut,
        );
      }
    });
  }
}
