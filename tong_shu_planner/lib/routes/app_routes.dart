import 'package:flutter/material.dart';
import '../presentation/ba_zi_analysis/ba_zi_analysis.dart';
import '../presentation/personal_journal/personal_journal.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/event_creation/event_creation.dart';
import '../presentation/today_dashboard/today_dashboard.dart';
import '../presentation/login_screen/login_screen.dart';
import '../presentation/tong_shu_calendar/tong_shu_calendar.dart';
import '../presentation/cultural_onboarding/cultural_onboarding.dart';
import '../presentation/settings_profile/settings_profile.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String baZiAnalysis = '/ba-zi-analysis';
  static const String personalJournal = '/personal-journal';
  static const String splash = '/splash-screen';
  static const String eventCreation = '/event-creation';
  static const String todayDashboard = '/today-dashboard';
  static const String login = '/login-screen';
  static const String tongShuCalendar = '/tong-shu-calendar';
  static const String culturalOnboarding = '/cultural-onboarding';
  static const String settingsProfile = '/settings-profile';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    baZiAnalysis: (context) => const BaZiAnalysis(),
    personalJournal: (context) => const PersonalJournal(),
    splash: (context) => const SplashScreen(),
    eventCreation: (context) => const EventCreation(),
    todayDashboard: (context) => const TodayDashboard(),
    login: (context) => const LoginScreen(),
    tongShuCalendar: (context) => const TongShuCalendar(),
    culturalOnboarding: (context) => const CulturalOnboarding(),
    settingsProfile: (context) => const SettingsProfile(),
    // TODO: Add your other routes here
  };
}
