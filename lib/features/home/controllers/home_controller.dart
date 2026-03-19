import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/constants/app_assets.dart';

class HomeController extends GetxController {
  final isLoading = false.obs;
  final currentBannerIndex = 0.obs;
  final selectedCategory = 'All'.obs;
  
  // Search state
  final searchQuery = ''.obs;
  late TextEditingController searchController;
  
  // Banner state
  late PageController pageController;
  Timer? _bannerTimer;

  final List<Map<String, dynamic>> banners = [
    {
      'title': 'Order Your Medicines',
      'subtitle': 'Professional pharmacists ready to\nhelp',
      'image': AppAssets.bannerBg,
      'tag': 'Expert Care',
    },
    {
      'title': 'Book Consultations',
      'subtitle': 'Consult with our experienced\ndoctors online',
      'image': AppAssets.bannerBg2,
      'tag': 'Health First',
    },
  ];

  final List<String> categories = [
    'All',
    'Vaccination',
    'Health Check',
    'Wellness',
  ];

  // Mock data for upcoming appointments
  final List<Map<String, dynamic>> upcomingAppointments = [
    {
      'title': 'Flu Vaccination',
      'status': 'Rescheduled',
      'time': '10:00 AM',
      'date': 'Mon, Jan 27',
      'type': 'Online Consultation',
      'startsIn': 'Starts in 3 days',
    },
  ];

  // Original data
  final List<Map<String, dynamic>> _allRecommendedServices = [
    {
      'title': 'Flu Vaccination',
      'category': 'VACCINATIONS',
      'price': '£234',
      'duration': '15 minutes',
      'image': AppAssets.fluVaccination2,
      'consultationType': 'Online',
      'about': 'Protect yourself against seasonal influenza with our quick and safe flu vaccination service. Our trained pharmacists administer the vaccine with minimal discomfort.',
      'whoIsThisFor': 'Adults and children over 2 years old, especially recommended for those at higher risk including elderly, pregnant women, and those with chronic conditions.',
      'importantNotes': 'Please inform us of any allergies before the appointment.',
    },
    {
      'title': 'Blood Pressure Check',
      'category': 'Health Check',
      'price': '£234',
      'duration': '15 minutes',
      'image': AppAssets.fluVaccination1,
      'consultationType': 'In-person',
      'about': 'Protect yourself against seasonal influenza with our quick and safe flu vaccination service. Our trained pharmacists administer the vaccine with minimal discomfort.',
      'whoIsThisFor': 'Adults and children over 2 years old, especially recommended for those at higher risk including elderly, pregnant women, and those with chronic conditions.',
      'importantNotes': 'Please inform us of any allergies before the appointment.',
    },
  ];

  final List<Map<String, dynamic>> _allPopularServices = [
    {
      'title': 'NHS Flu Vaccination',
      'category': 'VACCINATIONS',
      'price': '£234',
      'duration': '15 minutes',
      'image': AppAssets.fluVaccination1,
      'consultationType': 'Online',
      'about': 'Protect yourself against seasonal influenza with our quick and safe flu vaccination service. Our trained pharmacists administer the vaccine with minimal discomfort.',
      'whoIsThisFor': 'Adults and children over 2 years old, especially recommended for those at higher risk including elderly, pregnant women, and those with chronic conditions.',
      'importantNotes': 'Please inform us of any allergies before the appointment.',
    },
    {
      'title': 'Wellness Consultation',
      'category': 'Wellness',
      'price': 'Free',
      'duration': '15 minutes',
      'image': AppAssets.fluVaccination2,
      'consultationType': 'Online',
      'about': 'Protect yourself against seasonal influenza with our quick and safe flu vaccination service. Our trained pharmacists administer the vaccine with minimal discomfort.',
      'whoIsThisFor': 'Adults and children over 2 years old, especially recommended for those at higher risk including elderly, pregnant women, and those with chronic conditions.',
      'importantNotes': 'Please inform us of any allergies before the appointment.',
    },
  ];

  final List<Map<String, dynamic>> _allTopServices = [
    {
      'title': 'Travel Vaccination',
      'category': 'VACCINATIONS',
      'price': '£234',
      'duration': '15 minutes',
      'image': AppAssets.fluVaccination1,
      'consultationType': 'Online',
      'about': 'Protect yourself against seasonal influenza with our quick and safe flu vaccination service. Our trained pharmacists administer the vaccine with minimal discomfort.',
      'whoIsThisFor': 'Adults and children over 2 years old, especially recommended for those at higher risk including elderly, pregnant women, and those with chronic conditions.',
      'importantNotes': 'Please inform us of any allergies before the appointment.',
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
    pageController = PageController();
    
    // Initialize filtered lists
    _resetLists();
    
    // Setup search listener
    searchController.addListener(() {
      searchQuery.value = searchController.text;
      _filterServices();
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
    super.onClose();
  }

  void _resetLists() {
    recommendedServices.assignAll(_allRecommendedServices);
    popularServices.assignAll(_allPopularServices);
    topServices.assignAll(_allTopServices);
  }

  void _filterServices() {
    if (searchQuery.value.isEmpty) {
      _resetLists();
      return;
    }

    final query = searchQuery.value.toLowerCase();
    
    recommendedServices.assignAll(_allRecommendedServices.where((s) => 
      s['title'].toString().toLowerCase().contains(query) || 
      s['category'].toString().toLowerCase().contains(query)
    ).toList());

    popularServices.assignAll(_allPopularServices.where((s) => 
      s['title'].toString().toLowerCase().contains(query) || 
      s['category'].toString().toLowerCase().contains(query)
    ).toList());

    topServices.assignAll(_allTopServices.where((s) => 
      s['title'].toString().toLowerCase().contains(query) || 
      s['category'].toString().toLowerCase().contains(query)
    ).toList());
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
