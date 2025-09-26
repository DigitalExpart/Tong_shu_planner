import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/app_export.dart';
import './widgets/birth_data_input_widget.dart';
import './widgets/custom_page_indicator_widget.dart';
import './widgets/interactive_demo_widget.dart';
import './widgets/onboarding_card_widget.dart';

class CulturalOnboarding extends StatefulWidget {
  const CulturalOnboarding({Key? key}) : super(key: key);

  @override
  State<CulturalOnboarding> createState() => _CulturalOnboardingState();
}

class _CulturalOnboardingState extends State<CulturalOnboarding>
    with TickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  int _currentPage = 0;
  bool _showInteractiveDemo = false;
  Map<String, dynamic> _birthData = {};

  final int _totalPages = 5;

  final List<Map<String, dynamic>> _onboardingData = [
    {
      "title": "Welcome to Tong Shu Wisdom",
      "description":
          "Discover the ancient Chinese art of timing that has guided decisions for over 4,000 years. Learn how to align your daily activities with cosmic energies for optimal success.",
      "imageUrl":
          "https://images.unsplash.com/photo-1518709268805-4e9042af2176?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "keyPoints": [
        "Ancient Chinese almanac system used by emperors and scholars",
        "Combines astronomy, astrology, and traditional wisdom",
        "Helps optimize timing for important life decisions",
        "Based on lunar calendar and five element theory"
      ],
      "showInteractiveDemo": false,
    },
    {
      "title": "Auspicious & Inauspicious Activities",
      "description":
          "Every day carries unique energetic qualities that make certain activities more favorable than others. Learn to identify the best times for business, relationships, and personal growth.",
      "imageUrl":
          "https://images.unsplash.com/photo-1506905925346-21bda4d32df4?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "keyPoints": [
        "Daily recommendations for business meetings and contracts",
        "Optimal timing for important personal decisions",
        "Activities to avoid on specific days",
        "Traditional wisdom applied to modern life"
      ],
      "showInteractiveDemo": true,
    },
    {
      "title": "Five Elements & Daily Energy",
      "description":
          "Understanding Wood, Fire, Earth, Metal, and Water elements helps you harness daily energies. Each day is influenced by different elemental forces that affect your success.",
      "imageUrl":
          "https://images.unsplash.com/photo-1544551763-46a013bb70d5?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "keyPoints": [
        "Wood days: Growth, creativity, new beginnings",
        "Fire days: Communication, networking, presentations",
        "Earth days: Stability, planning, foundation building",
        "Metal days: Precision, analysis, financial decisions",
        "Water days: Reflection, research, strategic thinking"
      ],
      "showInteractiveDemo": false,
    },
    {
      "title": "Personal BaZi Analysis",
      "description":
          "Your birth date and time create a unique energetic blueprint called BaZi (Eight Characters). This personal chart reveals your optimal timing patterns and life recommendations.",
      "imageUrl":
          "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "keyPoints": [
        "Personalized recommendations based on your birth data",
        "Identify your favorable and unfavorable periods",
        "Understand your elemental strengths and weaknesses",
        "Optimize career and relationship timing"
      ],
      "showInteractiveDemo": false,
    },
    {
      "title": "Start Your Journey",
      "description":
          "Ready to integrate ancient wisdom into your modern life? Provide your birth information to receive personalized Tong Shu recommendations and unlock your optimal timing patterns.",
      "imageUrl":
          "https://images.unsplash.com/photo-1499209974431-9dddcece7f88?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
      "keyPoints": [
        "Secure, private storage of your personal data",
        "Daily personalized recommendations",
        "Integration with your existing calendar",
        "Traditional wisdom for contemporary success"
      ],
      "showInteractiveDemo": false,
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(_fadeController);
  }

  @override
  void dispose() {
    _pageController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _completeOnboarding();
    }
  }

  void _skipOnboarding() {
    _completeOnboarding();
  }

  void _completeOnboarding() {
    // Add haptic feedback
    HapticFeedback.lightImpact();

    // Navigate to today dashboard using proper route constant
    Navigator.pushReplacementNamed(context, AppRoutes.todayDashboard);
  }

  void _showDemo() {
    setState(() {
      _showInteractiveDemo = true;
    });
  }

  void _hideDemo() {
    setState(() {
      _showInteractiveDemo = false;
    });
  }

  void _onBirthDataChanged(Map<String, dynamic> data) {
    setState(() {
      _birthData = data;
    });
  }

  bool _isDataComplete() {
    return _birthData['name']?.isNotEmpty == true &&
        _birthData['birthDate'] != null &&
        _birthData['birthTime'] != null &&
        _birthData['gender'] != null &&
        _birthData['location'] != null;
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: Stack(
        children: [
          // Main Content
          Column(
            children: [
              // Skip Button
              SafeArea(
                child: Padding(
                  padding: EdgeInsets.only(
                      top: screenHeight * 0.02, right: screenWidth * 0.04),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      if (_currentPage < _totalPages - 1)
                        GestureDetector(
                          onTap: _skipOnboarding,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: screenWidth * 0.04,
                              vertical: screenHeight * 0.01,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.lightTheme.colorScheme.surface
                                  .withValues(alpha: 0.9),
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.lightTheme.colorScheme.shadow
                                      .withValues(alpha: 0.1),
                                  blurRadius: 10,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Text(
                              'Skip',
                              style: AppTheme.lightTheme.textTheme.labelLarge
                                  ?.copyWith(
                                color: AppTheme.lightTheme.colorScheme.onSurface
                                    .withValues(alpha: 0.7),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),

              // Page View
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                    HapticFeedback.selectionClick();
                  },
                  itemCount: _totalPages,
                  itemBuilder: (context, index) {
                    if (index == _totalPages - 1) {
                      // Final page with birth data input
                      return SingleChildScrollView(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                              horizontal: screenWidth * 0.04),
                          child: Column(
                            children: [
                              SizedBox(height: screenHeight * 0.02),
                              OnboardingCardWidget(
                                title: _onboardingData[index]["title"],
                                description: _onboardingData[index]
                                    ["description"],
                                imageUrl: _onboardingData[index]["imageUrl"],
                                keyPoints: List<String>.from(
                                    _onboardingData[index]["keyPoints"]),
                                showInteractiveDemo: false,
                              ),
                              SizedBox(height: screenHeight * 0.03),
                              BirthDataInputWidget(
                                onDataChanged: _onBirthDataChanged,
                              ),
                              SizedBox(height: screenHeight * 0.04),
                            ],
                          ),
                        ),
                      );
                    } else {
                      return OnboardingCardWidget(
                        title: _onboardingData[index]["title"],
                        description: _onboardingData[index]["description"],
                        imageUrl: _onboardingData[index]["imageUrl"],
                        keyPoints: List<String>.from(
                            _onboardingData[index]["keyPoints"]),
                        showInteractiveDemo: _onboardingData[index]
                            ["showInteractiveDemo"],
                        onDemoTap: _showDemo,
                      );
                    }
                  },
                ),
              ),

              // Bottom Navigation
              SafeArea(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: screenWidth * 0.06,
                      vertical: screenHeight * 0.03),
                  child: Column(
                    children: [
                      // Page Indicator
                      CustomPageIndicatorWidget(
                        currentPage: _currentPage,
                        totalPages: _totalPages,
                      ),

                      SizedBox(height: screenHeight * 0.03),

                      // Next/Get Started Button
                      SizedBox(
                        width: double.infinity,
                        height: screenHeight * 0.06,
                        child: ElevatedButton(
                          onPressed: (_currentPage == _totalPages - 1 &&
                                  !_isDataComplete())
                              ? null
                              : _nextPage,
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                AppTheme.lightTheme.colorScheme.primary,
                            foregroundColor:
                                AppTheme.lightTheme.colorScheme.onPrimary,
                            elevation: 3,
                            shadowColor: AppTheme.lightTheme.colorScheme.primary
                                .withValues(alpha: 0.3),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                _currentPage == _totalPages - 1
                                    ? 'Get Started'
                                    : 'Next',
                                style: AppTheme.lightTheme.textTheme.titleMedium
                                    ?.copyWith(
                                  color:
                                      AppTheme.lightTheme.colorScheme.onPrimary,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(width: screenWidth * 0.02),
                              CustomIconWidget(
                                iconName: _currentPage == _totalPages - 1
                                    ? 'rocket_launch'
                                    : 'arrow_forward',
                                color:
                                    AppTheme.lightTheme.colorScheme.onPrimary,
                                size: 20,
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Data completion hint for final page
                      if (_currentPage == _totalPages - 1 && !_isDataComplete())
                        Padding(
                          padding: EdgeInsets.only(top: screenHeight * 0.01),
                          child: Text(
                            'Please complete all fields to continue',
                            style: AppTheme.lightTheme.textTheme.bodySmall
                                ?.copyWith(
                              color: AppTheme.lightTheme.colorScheme.error,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Interactive Demo Overlay
          if (_showInteractiveDemo)
            InteractiveDemoWidget(
              onClose: _hideDemo,
            ),
        ],
      ),
    );
  }
}
