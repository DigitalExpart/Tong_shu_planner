import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/animated_logo_widget.dart';
import './widgets/background_gradient_widget.dart';
import './widgets/loading_indicator_widget.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  String _loadingText = "Initializing Tong Shu wisdom...";
  bool _isInitialized = false;

  // Mock user authentication status
  bool _isUserAuthenticated = false;
  bool _isFirstTimeUser = true;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startInitializationProcess();
  }

  void _initializeAnimations() {
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    _fadeController.forward();
  }

  Future<void> _startInitializationProcess() async {
    try {
      // Step 1: Check authentication status
      await _checkAuthenticationStatus();

      // Step 2: Load cached Tong Shu data
      await _loadTongShuData();

      // Step 3: Sync Google Calendar permissions
      await _syncGoogleCalendarPermissions();

      // Step 4: Prepare daily fortune calculations
      await _prepareDailyFortuneCalculations();

      // Step 5: Complete initialization
      await _completeInitialization();
    } catch (e) {
      _handleInitializationError(e);
    }
  }

  Future<void> _checkAuthenticationStatus() async {
    setState(() {
      _loadingText = "Checking authentication status...";
    });

    await Future.delayed(const Duration(milliseconds: 600));

    // Mock authentication check
    // In real implementation, check SharedPreferences or secure storage
    _isUserAuthenticated = false; // Mock: user not authenticated
    _isFirstTimeUser = true; // Mock: first time user
  }

  Future<void> _loadTongShuData() async {
    setState(() {
      _loadingText = "Loading Tong Shu calendar data...";
    });

    await Future.delayed(const Duration(milliseconds: 800));

    // Mock loading Tong Shu data from local storage
    // In real implementation, load from SQLite database
  }

  Future<void> _syncGoogleCalendarPermissions() async {
    setState(() {
      _loadingText = "Syncing calendar permissions...";
    });

    await Future.delayed(const Duration(milliseconds: 700));

    // Mock Google Calendar permission check
    // In real implementation, check OAuth tokens
  }

  Future<void> _prepareDailyFortuneCalculations() async {
    setState(() {
      _loadingText = "Preparing daily fortune insights...";
    });

    await Future.delayed(const Duration(milliseconds: 900));

    // Mock fortune calculation preparation
    // In real implementation, calculate based on current date and user's BaZi
  }

  Future<void> _completeInitialization() async {
    setState(() {
      _loadingText = "Connecting to ancient wisdom...";
    });

    await Future.delayed(const Duration(milliseconds: 500));

    setState(() {
      _isInitialized = true;
    });

    // Navigate based on user status after brief delay
    await Future.delayed(const Duration(milliseconds: 800));
    _navigateToNextScreen();
  }

  void _handleInitializationError(dynamic error) {
    setState(() {
      _loadingText = "Reconnecting to wisdom...";
    });

    // Show retry option or navigate to offline mode
    Future.delayed(const Duration(milliseconds: 1500), () {
      _navigateToNextScreen();
    });
  }

  void _navigateToNextScreen() {
    if (!mounted) return;

    String nextRoute;

    if (_isFirstTimeUser) {
      nextRoute = '/cultural-onboarding';
    } else if (!_isUserAuthenticated) {
      nextRoute = '/login-screen';
    } else {
      nextRoute = '/today-dashboard';
    }

    Navigator.pushReplacementNamed(context, nextRoute);
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        body: Stack(
          children: [
            // Background gradient with traditional patterns
            const BackgroundGradientWidget(),

            // Main content
            SafeArea(
              child: AnimatedBuilder(
                animation: _fadeController,
                builder: (context, child) {
                  return Opacity(
                    opacity: _fadeAnimation.value,
                    child: Column(
                      children: [
                        // Top spacing
                        SizedBox(height: 15.h),

                        // App branding section
                        Expanded(
                          flex: 3,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Animated logo
                              const AnimatedLogoWidget(),

                              SizedBox(height: 4.h),

                              // App title
                              Text(
                                'Tong Shu Planner',
                                style: GoogleFonts.inter(
                                  fontSize: 24.sp,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  letterSpacing: 1.2,
                                ),
                                textAlign: TextAlign.center,
                              ),

                              SizedBox(height: 1.h),

                              // Subtitle
                              Text(
                                'Ancient Wisdom • Modern Planning',
                                style: GoogleFonts.inter(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.white.withValues(alpha: 0.8),
                                  letterSpacing: 0.8,
                                ),
                                textAlign: TextAlign.center,
                              ),

                              SizedBox(height: 2.h),

                              // Joey Yap signature branding
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 4.w,
                                  vertical: 1.h,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.3),
                                    width: 1,
                                  ),
                                  color: Colors.white.withValues(alpha: 0.1),
                                ),
                                child: Text(
                                  'Powered by Traditional Chinese Metaphysics',
                                  style: GoogleFonts.inter(
                                    fontSize: 11.sp,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white.withValues(alpha: 0.9),
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Loading section
                        Expanded(
                          flex: 1,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              LoadingIndicatorWidget(
                                loadingText: _loadingText,
                              ),
                              SizedBox(height: 8.h),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            // Cultural authenticity watermark
            Positioned(
              bottom: 2.h,
              left: 0,
              right: 0,
              child: AnimatedBuilder(
                animation: _fadeController,
                builder: (context, child) {
                  return Opacity(
                    opacity: _fadeAnimation.value * 0.6,
                    child: Text(
                      '© 2025 • Authentic Chinese Almanac Tradition',
                      style: GoogleFonts.inter(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w400,
                        color: Colors.white.withValues(alpha: 0.7),
                        letterSpacing: 0.3,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
