import 'package:get/get.dart';
import '../../../core/constants/app_assets.dart';

class HomeController extends GetxController {
  final isLoading = false.obs;
  final currentBannerIndex = 0.obs;
  final selectedCategory = 'All'.obs;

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

  // Mock data for services
  final List<Map<String, dynamic>> recommendedServices = [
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
      'title': 'Flu Vaccination',
      'category': 'VACCINATIONS',
      'price': '£234',
      'duration': '15 minutes',
      'image': AppAssets.fluVaccination1,
      'consultationType': 'In-person',
      'about': 'Protect yourself against seasonal influenza with our quick and safe flu vaccination service. Our trained pharmacists administer the vaccine with minimal discomfort.',
      'whoIsThisFor': 'Adults and children over 2 years old, especially recommended for those at higher risk including elderly, pregnant women, and those with chronic conditions.',
      'importantNotes': 'Please inform us of any allergies before the appointment.',
    },
  ];

  final List<Map<String, dynamic>> popularServices = [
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
      'title': 'Flu Vaccination',
      'category': 'VACCINATIONS',
      'price': 'Free',
      'duration': '15 minutes',
      'image': AppAssets.fluVaccination2,
      'consultationType': 'Online',
      'about': 'Protect yourself against seasonal influenza with our quick and safe flu vaccination service. Our trained pharmacists administer the vaccine with minimal discomfort.',
      'whoIsThisFor': 'Adults and children over 2 years old, especially recommended for those at higher risk including elderly, pregnant women, and those with chronic conditions.',
      'importantNotes': 'Please inform us of any allergies before the appointment.',
    },
    {
      'title': 'Flu Vaccination',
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

  final List<Map<String, dynamic>> topServices = [
    {
      'title': 'Flu Vaccination',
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
  ];
}
