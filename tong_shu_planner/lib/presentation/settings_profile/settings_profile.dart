import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/settings_item.dart';
import './widgets/settings_section.dart';
import './widgets/subscription_card.dart';
import './widgets/toggle_settings_item.dart';
import './widgets/user_profile_card.dart';

class SettingsProfile extends StatefulWidget {
  const SettingsProfile({Key? key}) : super(key: key);

  @override
  State<SettingsProfile> createState() => _SettingsProfileState();
}

class _SettingsProfileState extends State<SettingsProfile> {
  bool _notificationsEnabled = true;
  bool _dailyFortunesEnabled = true;
  bool _auspiciousTimingEnabled = true;
  bool _calendarRemindersEnabled = true;
  bool _privacyToggle = false;
  bool _biometricAuthEnabled = false;
  bool _darkThemeEnabled = false;
  String _selectedLanguage = "English";
  String _selectedTheme = "Light";

  final List<Map<String, dynamic>> _mockUserData = [
    {
      "name": "Michael Chen",
      "birthDate": "March 15, 1985",
      "element": "Metal Tiger • Earth Element",
      "avatar":
          "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          "Settings & Profile",
          style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: CustomIconWidget(
            iconName: 'arrow_back',
            color: AppTheme.lightTheme.colorScheme.onSurface,
            size: 24,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 1.h),

            // User Profile Section
            UserProfileCard(
              onEditTap: () => _showEditProfileDialog(),
            ),

            SizedBox(height: 2.h),

            // Personal Data Section
            SettingsSection(
              title: "Personal Data",
              children: [
                SettingsItem(
                  title: "Birth Information",
                  subtitle: "BaZi calculation data",
                  iconName: 'calendar_today',
                  onTap: () => _showBirthInfoDialog(),
                ),
                ToggleSettingsItem(
                  title: "Privacy Sharing",
                  subtitle: "Share data for personalized recommendations",
                  iconName: 'privacy_tip',
                  value: _privacyToggle,
                  onChanged: (value) => setState(() => _privacyToggle = value),
                  showDivider: false,
                ),
              ],
            ),

            // App Preferences Section
            SettingsSection(
              title: "App Preferences",
              children: [
                ToggleSettingsItem(
                  title: "Notifications",
                  subtitle: "Enable app notifications",
                  iconName: 'notifications',
                  value: _notificationsEnabled,
                  onChanged: (value) =>
                      setState(() => _notificationsEnabled = value),
                ),
                SettingsItem(
                  title: "Theme",
                  subtitle: _selectedTheme,
                  iconName: 'palette',
                  onTap: () => _showThemeDialog(),
                ),
                SettingsItem(
                  title: "Language",
                  subtitle: _selectedLanguage,
                  iconName: 'language',
                  onTap: () => _showLanguageDialog(),
                  showDivider: false,
                ),
              ],
            ),

            // Notification Preferences Section
            SettingsSection(
              title: "Notification Preferences",
              children: [
                ToggleSettingsItem(
                  title: "Daily Fortunes",
                  subtitle: "Morning fortune readings",
                  iconName: 'auto_awesome',
                  value: _dailyFortunesEnabled,
                  onChanged: (value) =>
                      setState(() => _dailyFortunesEnabled = value),
                ),
                ToggleSettingsItem(
                  title: "Auspicious Timing",
                  subtitle: "Optimal timing alerts",
                  iconName: 'schedule',
                  value: _auspiciousTimingEnabled,
                  onChanged: (value) =>
                      setState(() => _auspiciousTimingEnabled = value),
                ),
                ToggleSettingsItem(
                  title: "Calendar Reminders",
                  subtitle: "Event and appointment reminders",
                  iconName: 'event_note',
                  value: _calendarRemindersEnabled,
                  onChanged: (value) =>
                      setState(() => _calendarRemindersEnabled = value),
                  showDivider: false,
                ),
              ],
            ),

            // Calendar Integration Section
            SettingsSection(
              title: "Calendar Integration",
              children: [
                SettingsItem(
                  title: "Google Calendar",
                  subtitle: "Connected • Syncing",
                  iconName: 'sync',
                  trailing: Container(
                    padding:
                        EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
                    decoration: BoxDecoration(
                      color: Colors.green.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "Connected",
                      style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                        color: Colors.green,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  onTap: () => _showCalendarSyncDialog(),
                ),
                SettingsItem(
                  title: "Calendly Integration",
                  subtitle: "Manage appointment scheduling",
                  iconName: 'event_available',
                  onTap: () => _showCalendlyDialog(),
                  showDivider: false,
                ),
              ],
            ),

            // Cultural Settings Section
            SettingsSection(
              title: "Cultural Settings",
              children: [
                SettingsItem(
                  title: "Fortune Display",
                  subtitle: "Traditional format",
                  iconName: 'star_border',
                  onTap: () => _showFortuneDisplayDialog(),
                ),
                SettingsItem(
                  title: "Element Analysis",
                  subtitle: "Detailed explanations",
                  iconName: 'nature',
                  onTap: () => _showElementAnalysisDialog(),
                ),
                SettingsItem(
                  title: "Explanation Style",
                  subtitle: "Contemporary with traditional wisdom",
                  iconName: 'school',
                  onTap: () => _showExplanationStyleDialog(),
                  showDivider: false,
                ),
              ],
            ),

            // Subscription Section
            SubscriptionCard(
              onUpgradeTap: () => _showUpgradeDialog(),
            ),

            // Security Section
            SettingsSection(
              title: "Security",
              children: [
                ToggleSettingsItem(
                  title: "Biometric Authentication",
                  subtitle: "Use fingerprint or face ID",
                  iconName: 'fingerprint',
                  value: _biometricAuthEnabled,
                  onChanged: (value) =>
                      setState(() => _biometricAuthEnabled = value),
                  showDivider: false,
                ),
              ],
            ),

            // Data Management Section
            SettingsSection(
              title: "Data Management",
              children: [
                SettingsItem(
                  title: "Export Data",
                  subtitle: "Download journal and calendar data",
                  iconName: 'download',
                  onTap: () => _exportUserData(),
                ),
                SettingsItem(
                  title: "Backup & Restore",
                  subtitle: "Sync data across devices",
                  iconName: 'backup',
                  onTap: () => _showBackupDialog(),
                  showDivider: false,
                ),
              ],
            ),

            // About Section
            SettingsSection(
              title: "About",
              children: [
                SettingsItem(
                  title: "App Version",
                  subtitle: "v2.1.0 (Build 2025.09.25)",
                  iconName: 'info',
                  trailing: SizedBox.shrink(),
                  onTap: null,
                ),
                SettingsItem(
                  title: "Joey Yap Certification",
                  subtitle: "Authentic feng shui wisdom",
                  iconName: 'verified',
                  onTap: () => _showCertificationDialog(),
                ),
                SettingsItem(
                  title: "Privacy Policy",
                  subtitle: "How we protect your data",
                  iconName: 'policy',
                  onTap: () => _openPrivacyPolicy(),
                ),
                SettingsItem(
                  title: "Terms of Service",
                  subtitle: "App usage terms",
                  iconName: 'description',
                  onTap: () => _openTermsOfService(),
                  showDivider: false,
                ),
              ],
            ),

            // Logout Section
            SizedBox(height: 2.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () => _showLogoutDialog(),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: BorderSide(color: Colors.red, width: 1.5),
                    padding: EdgeInsets.symmetric(vertical: 2.h),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomIconWidget(
                        iconName: 'logout',
                        color: Colors.red,
                        size: 20,
                      ),
                      SizedBox(width: 2.w),
                      Text(
                        "Logout",
                        style:
                            AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                          color: Colors.red,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(height: 4.h),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 4, // Profile tab active
        selectedItemColor: AppTheme.lightTheme.colorScheme.primary,
        unselectedItemColor:
            AppTheme.lightTheme.colorScheme.onSurface.withValues(alpha: 0.6),
        items: [
          BottomNavigationBarItem(
            icon: CustomIconWidget(
                iconName: 'home',
                color: AppTheme.lightTheme.colorScheme.onSurface
                    .withValues(alpha: 0.6),
                size: 24),
            activeIcon: CustomIconWidget(
                iconName: 'home',
                color: AppTheme.lightTheme.colorScheme.primary,
                size: 24),
            label: 'Today',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
                iconName: 'calendar_month',
                color: AppTheme.lightTheme.colorScheme.onSurface
                    .withValues(alpha: 0.6),
                size: 24),
            activeIcon: CustomIconWidget(
                iconName: 'calendar_month',
                color: AppTheme.lightTheme.colorScheme.primary,
                size: 24),
            label: 'Calendar',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
                iconName: 'add_circle',
                color: AppTheme.lightTheme.colorScheme.onSurface
                    .withValues(alpha: 0.6),
                size: 24),
            activeIcon: CustomIconWidget(
                iconName: 'add_circle',
                color: AppTheme.lightTheme.colorScheme.primary,
                size: 24),
            label: 'Create',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
                iconName: 'book',
                color: AppTheme.lightTheme.colorScheme.onSurface
                    .withValues(alpha: 0.6),
                size: 24),
            activeIcon: CustomIconWidget(
                iconName: 'book',
                color: AppTheme.lightTheme.colorScheme.primary,
                size: 24),
            label: 'Journal',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
                iconName: 'person',
                color: AppTheme.lightTheme.colorScheme.primary,
                size: 24),
            activeIcon: CustomIconWidget(
                iconName: 'person',
                color: AppTheme.lightTheme.colorScheme.primary,
                size: 24),
            label: 'Profile',
          ),
        ],
        onTap: (index) => _onBottomNavTap(index),
      ),
    );
  }

  void _onBottomNavTap(int index) {
    switch (index) {
      case 0:
        Navigator.pushReplacementNamed(context, '/today-dashboard');
        break;
      case 1:
        Navigator.pushReplacementNamed(context, '/tong-shu-calendar');
        break;
      case 2:
        Navigator.pushNamed(context, '/event-creation');
        break;
      case 3:
        Navigator.pushNamed(context, '/personal-journal');
        break;
      case 4:
        // Current screen - do nothing
        break;
    }
  }

  void _showEditProfileDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Edit Profile"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: "Full Name",
                hintText: "Enter your full name",
              ),
            ),
            SizedBox(height: 2.h),
            TextField(
              decoration: InputDecoration(
                labelText: "Birth Date",
                hintText: "MM/DD/YYYY",
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Profile updated successfully")),
              );
            },
            child: Text("Save"),
          ),
        ],
      ),
    );
  }

  void _showBirthInfoDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Birth Information"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Current Birth Data:",
                style: AppTheme.lightTheme.textTheme.titleSmall),
            SizedBox(height: 1.h),
            Text("Date: March 15, 1985"),
            Text("Time: 10:30 AM"),
            Text("Location: Singapore"),
            Text("Element: Metal Tiger"),
            SizedBox(height: 2.h),
            Text(
                "This information is used for accurate BaZi calculations and personalized feng shui recommendations."),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Close"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _showEditProfileDialog();
            },
            child: Text("Edit"),
          ),
        ],
      ),
    );
  }

  void _showThemeDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Select Theme"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: Text("Light Theme"),
              subtitle: Text("Traditional feng shui colors"),
              value: "Light",
              groupValue: _selectedTheme,
              onChanged: (value) {
                setState(() => _selectedTheme = value!);
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: Text("Dark Theme"),
              subtitle: Text("Yin energy optimized"),
              value: "Dark",
              groupValue: _selectedTheme,
              onChanged: (value) {
                setState(() => _selectedTheme = value!);
                Navigator.pop(context);
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
        ],
      ),
    );
  }

  void _showLanguageDialog() {
    final languages = ["English", "简体中文", "繁體中文", "Bahasa Malaysia"];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Select Language"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: languages
              .map((language) => RadioListTile<String>(
                    title: Text(language),
                    value: language,
                    groupValue: _selectedLanguage,
                    onChanged: (value) {
                      setState(() => _selectedLanguage = value!);
                      Navigator.pop(context);
                    },
                  ))
              .toList(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
        ],
      ),
    );
  }

  void _showCalendarSyncDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Google Calendar Sync"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CustomIconWidget(
                    iconName: 'check_circle', color: Colors.green, size: 20),
                SizedBox(width: 2.w),
                Text("Connected",
                    style: TextStyle(
                        color: Colors.green, fontWeight: FontWeight.w500)),
              ],
            ),
            SizedBox(height: 2.h),
            Text("Last sync: 2 minutes ago"),
            Text("Events synced: 24"),
            SizedBox(height: 2.h),
            Text(
                "Sync includes auspicious timing recommendations for your events."),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Close"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Calendar sync refreshed")),
              );
            },
            child: Text("Sync Now"),
          ),
        ],
      ),
    );
  }

  void _showCalendlyDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Calendly Integration"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
                "Connect your Calendly account to automatically apply Tong Shu principles to your appointment scheduling."),
            SizedBox(height: 2.h),
            Text("Features:"),
            Text("• Auspicious time suggestions"),
            Text("• Feng shui meeting room recommendations"),
            Text("• Element-based client matching"),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Calendly integration coming soon")),
              );
            },
            child: Text("Connect"),
          ),
        ],
      ),
    );
  }

  void _showFortuneDisplayDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Fortune Display Settings"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: Text("Traditional Format"),
              subtitle: Text("Classical Chinese style"),
              value: "Traditional",
              groupValue: "Traditional",
              onChanged: (value) => Navigator.pop(context),
            ),
            RadioListTile<String>(
              title: Text("Modern Format"),
              subtitle: Text("Contemporary presentation"),
              value: "Modern",
              groupValue: "Traditional",
              onChanged: (value) => Navigator.pop(context),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
        ],
      ),
    );
  }

  void _showElementAnalysisDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Element Analysis Depth"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: Text("Basic"),
              subtitle: Text("Simple element information"),
              value: "Basic",
              groupValue: "Detailed",
              onChanged: (value) => Navigator.pop(context),
            ),
            RadioListTile<String>(
              title: Text("Detailed"),
              subtitle: Text("Comprehensive analysis"),
              value: "Detailed",
              groupValue: "Detailed",
              onChanged: (value) => Navigator.pop(context),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
        ],
      ),
    );
  }

  void _showExplanationStyleDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Explanation Style"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: Text("Contemporary"),
              subtitle: Text("Modern language with traditional wisdom"),
              value: "Contemporary",
              groupValue: "Contemporary",
              onChanged: (value) => Navigator.pop(context),
            ),
            RadioListTile<String>(
              title: Text("Traditional"),
              subtitle: Text("Classical terminology"),
              value: "Traditional",
              groupValue: "Contemporary",
              onChanged: (value) => Navigator.pop(context),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
        ],
      ),
    );
  }

  void _showUpgradeDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Upgrade to Premium"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Premium Features:",
                style: AppTheme.lightTheme.textTheme.titleSmall),
            SizedBox(height: 1.h),
            Text("✓ Advanced BaZi analysis"),
            Text("✓ Personalized feng shui recommendations"),
            Text("✓ Exclusive Joey Yap content"),
            Text("✓ Priority customer support"),
            Text("✓ Unlimited journal entries"),
            SizedBox(height: 2.h),
            Text("\$9.99/month or \$99.99/year",
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                )),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Maybe Later"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Redirecting to payment...")),
              );
            },
            child: Text("Upgrade Now"),
          ),
        ],
      ),
    );
  }

  void _exportUserData() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Export Data"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("Select data to export:"),
            SizedBox(height: 2.h),
            CheckboxListTile(
              title: Text("Journal Entries"),
              value: true,
              onChanged: (value) {},
            ),
            CheckboxListTile(
              title: Text("Calendar Events"),
              value: true,
              onChanged: (value) {},
            ),
            CheckboxListTile(
              title: Text("BaZi Analysis History"),
              value: false,
              onChanged: (value) {},
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Data exported successfully")),
              );
            },
            child: Text("Export"),
          ),
        ],
      ),
    );
  }

  void _showBackupDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Backup & Restore"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Last backup: September 20, 2025"),
            SizedBox(height: 2.h),
            Text("Backup includes:"),
            Text("• Profile and birth information"),
            Text("• Journal entries"),
            Text("• App preferences"),
            Text("• Calendar sync settings"),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Close"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text("Backup created successfully")),
              );
            },
            child: Text("Backup Now"),
          ),
        ],
      ),
    );
  }

  void _showCertificationDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Joey Yap Certification"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CustomIconWidget(
                    iconName: 'verified',
                    color: AppTheme.lightTheme.colorScheme.secondary,
                    size: 24),
                SizedBox(width: 2.w),
                Text("Certified Authentic",
                    style: TextStyle(fontWeight: FontWeight.w600)),
              ],
            ),
            SizedBox(height: 2.h),
            Text(
                "This app contains authentic feng shui and BaZi methodologies as taught by Master Joey Yap."),
            SizedBox(height: 1.h),
            Text("Certification ID: JY-APP-2025-001"),
            Text("Valid until: December 31, 2025"),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Close"),
          ),
        ],
      ),
    );
  }

  void _openPrivacyPolicy() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Opening privacy policy...")),
    );
  }

  void _openTermsOfService() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Opening terms of service...")),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Logout"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Are you sure you want to logout?"),
            SizedBox(height: 2.h),
            Text("Your data will remain safe:",
                style: TextStyle(fontWeight: FontWeight.w500)),
            Text("• Journal entries are backed up"),
            Text("• Calendar sync will continue"),
            Text("• Settings are preserved"),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushReplacementNamed(context, '/login-screen');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            child: Text("Logout"),
          ),
        ],
      ),
    );
  }
}
