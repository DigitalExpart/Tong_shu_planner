import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/bottom_navigation_widget.dart';
import './widgets/daily_fortune_card.dart';
import './widgets/element_recommendation_card.dart';
import './widgets/lunar_date_header.dart';
import './widgets/upcoming_events_list.dart';

class TodayDashboard extends StatefulWidget {
  const TodayDashboard({Key? key}) : super(key: key);

  @override
  State<TodayDashboard> createState() => _TodayDashboardState();
}

class _TodayDashboardState extends State<TodayDashboard> {
  bool _isLoading = false;
  int _currentNavIndex = 0;

  // Mock data for today's dashboard
  final Map<String, dynamic> _dateInfo = {
    "gregorian_date": "2025-09-25T07:16:42.347919",
    "lunar_date": "初三",
    "lunar_month": "八月 (Month of the Rooster)",
    "animal_sign": "Dragon",
  };

  final Map<String, dynamic> _fortuneData = {
    "score": 8,
    "auspicious": [
      "Business meetings and negotiations",
      "Signing important contracts",
      "Making financial investments",
      "Starting new projects",
      "Networking and relationship building",
      "Travel for business purposes",
      "Educational pursuits and learning"
    ],
    "inauspicious": [
      "Major renovations or construction",
      "Lending money to others",
      "Making impulsive purchases",
      "Confrontational discussions",
      "Medical procedures (non-emergency)"
    ],
    "detailed_explanation":
        "Today's energy is particularly favorable for professional advancement and financial growth. The Dragon's influence brings powerful momentum for leadership activities and strategic planning. However, avoid activities that involve significant structural changes or emotional confrontations, as the current celestial alignment may amplify tensions.",
    "best_time":
        "9:00 AM - 11:00 AM and 1:00 PM - 3:00 PM are the most auspicious periods for important decisions and meetings."
  };

  final Map<String, dynamic> _elementData = {
    "element": "Wood",
    "description":
        "Wood element brings growth, creativity, and new beginnings. Today is excellent for planning, brainstorming, and nurturing new ideas. Focus on flexibility and adaptability in your approach.",
    "colors": ["Green", "Brown", "Blue"],
    "auspicious_directions": ["East", "Southeast", "South"]
  };

  final List<Map<String, dynamic>> _upcomingEvents = [
    {
      "id": 1,
      "title": "Strategic Planning Meeting",
      "time": "2025-09-25T10:30:00",
      "location": "Conference Room A",
      "tong_shu_rating": "Excellent",
      "tong_shu_advice":
          "Perfect timing for important business decisions. The Wood element supports growth-oriented discussions."
    },
    {
      "id": 2,
      "title": "Client Presentation",
      "time": "2025-09-25T14:00:00",
      "location": "Downtown Office",
      "tong_shu_rating": "Good",
      "tong_shu_advice":
          "Favorable for showcasing new ideas. Face East during presentation for enhanced energy."
    },
    {
      "id": 3,
      "title": "Team Building Dinner",
      "time": "2025-09-25T18:30:00",
      "location": "Golden Dragon Restaurant",
      "tong_shu_rating": "Neutral",
      "tong_shu_advice":
          "Good for relationship building, but avoid discussing sensitive topics."
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        color: AppTheme.lightTheme.primaryColor,
        child: CustomScrollView(
          slivers: [
            // Lunar Date Header
            SliverToBoxAdapter(
              child: LunarDateHeader(dateInfo: _dateInfo),
            ),

            // Main Content
            SliverToBoxAdapter(
              child: Column(
                children: [
                  SizedBox(height: 2.h),

                  // Daily Fortune Card
                  DailyFortuneCard(fortuneData: _fortuneData),

                  // Element Recommendation Card
                  ElementRecommendationCard(elementData: _elementData),

                  // Upcoming Events List
                  UpcomingEventsList(
                    events: _upcomingEvents,
                    onEventTap: _handleEventTap,
                    onReschedule: _handleReschedule,
                    onAnalyze: _handleAnalyze,
                  ),

                  SizedBox(height: 2.h),
                ],
              ),
            ),
          ],
        ),
      ),

      // Floating Action Button
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _handleAddEvent,
        backgroundColor: AppTheme.lightTheme.primaryColor,
        foregroundColor: Colors.white,
        icon: CustomIconWidget(
          iconName: 'add',
          color: Colors.white,
          size: 6.w,
        ),
        label: Text(
          'Add Event',
          style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationWidget(
        currentIndex: _currentNavIndex,
        onTap: _handleNavigation,
      ),
    );
  }

  Future<void> _handleRefresh() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate API call and data refresh
    await Future.delayed(Duration(seconds: 2));

    // Add haptic feedback
    HapticFeedback.lightImpact();

    setState(() {
      _isLoading = false;
    });

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Dashboard updated successfully'),
        backgroundColor: AppTheme.lightTheme.primaryColor,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  void _handleEventTap(Map<String, dynamic> event) {
    HapticFeedback.selectionClick();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildEventDetailsSheet(event),
    );
  }

  void _handleReschedule(Map<String, dynamic> event) {
    HapticFeedback.lightImpact();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
            'Reschedule suggestions for "${event['title']}" will be shown here'),
        backgroundColor: Colors.orange[600],
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        action: SnackBarAction(
          label: 'View',
          textColor: Colors.white,
          onPressed: () {
            // Navigate to reschedule screen
          },
        ),
      ),
    );
  }

  void _handleAnalyze(Map<String, dynamic> event) {
    HapticFeedback.lightImpact();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content:
            Text('Tong Shu analysis for "${event['title']}" will be displayed'),
        backgroundColor: Colors.blue[600],
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
        action: SnackBarAction(
          label: 'Analyze',
          textColor: Colors.white,
          onPressed: () {
            Navigator.pushNamed(context, '/ba-zi-analysis');
          },
        ),
      ),
    );
  }

  void _handleAddEvent() {
    HapticFeedback.lightImpact();
    Navigator.pushNamed(context, '/event-creation');
  }

  void _handleNavigation(int index) {
    if (index == _currentNavIndex) return;

    HapticFeedback.selectionClick();

    setState(() {
      _currentNavIndex = index;
    });

    // Navigate to different screens based on index
    switch (index) {
      case 0:
        // Already on Today Dashboard
        break;
      case 1:
        Navigator.pushNamed(context, '/tong-shu-calendar');
        break;
      case 2:
        Navigator.pushNamed(context, '/personal-journal');
        break;
      case 3:
        Navigator.pushNamed(context, '/settings-profile');
        break;
    }
  }

  Widget _buildEventDetailsSheet(Map<String, dynamic> event) {
    final eventTime = DateTime.parse(event['time'] as String);
    final tongShuRating = event['tong_shu_rating'] as String;
    final ratingColor = _getRatingColor(tongShuRating);

    return Container(
      height: 70.h,
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          // Handle bar
          Container(
            width: 12.w,
            height: 0.5.h,
            margin: EdgeInsets.symmetric(vertical: 2.h),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.dividerColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Event Title
                  Text(
                    event['title'] as String,
                    style:
                        AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  SizedBox(height: 2.h),

                  // Event Details
                  Row(
                    children: [
                      CustomIconWidget(
                        iconName: 'access_time',
                        color: AppTheme.lightTheme.colorScheme.onSurface
                            .withValues(alpha: 0.6),
                        size: 5.w,
                      ),
                      SizedBox(width: 2.w),
                      Text(
                        '${eventTime.hour.toString().padLeft(2, '0')}:${eventTime.minute.toString().padLeft(2, '0')}',
                        style: AppTheme.lightTheme.textTheme.bodyLarge,
                      ),
                    ],
                  ),

                  if (event['location'] != null &&
                      (event['location'] as String).isNotEmpty) ...[
                    SizedBox(height: 1.h),
                    Row(
                      children: [
                        CustomIconWidget(
                          iconName: 'location_on',
                          color: AppTheme.lightTheme.colorScheme.onSurface
                              .withValues(alpha: 0.6),
                          size: 5.w,
                        ),
                        SizedBox(width: 2.w),
                        Expanded(
                          child: Text(
                            event['location'] as String,
                            style: AppTheme.lightTheme.textTheme.bodyLarge,
                          ),
                        ),
                      ],
                    ),
                  ],

                  SizedBox(height: 3.h),

                  // Tong Shu Rating
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(4.w),
                    decoration: BoxDecoration(
                      color: ratingColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: ratingColor.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CustomIconWidget(
                              iconName: 'star',
                              color: ratingColor,
                              size: 5.w,
                            ),
                            SizedBox(width: 2.w),
                            Text(
                              'Tong Shu Rating: $tongShuRating',
                              style: AppTheme.lightTheme.textTheme.titleMedium
                                  ?.copyWith(
                                color: ratingColor,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        if (event['tong_shu_advice'] != null &&
                            (event['tong_shu_advice'] as String)
                                .isNotEmpty) ...[
                          SizedBox(height: 2.h),
                          Text(
                            event['tong_shu_advice'] as String,
                            style: AppTheme.lightTheme.textTheme.bodyMedium
                                ?.copyWith(
                              color: ratingColor,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),

                  Spacer(),

                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            Navigator.pop(context);
                            _handleReschedule(event);
                          },
                          icon: CustomIconWidget(
                            iconName: 'schedule',
                            color: AppTheme.lightTheme.primaryColor,
                            size: 4.w,
                          ),
                          label: Text('Reschedule'),
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            Navigator.pop(context);
                            _handleAnalyze(event);
                          },
                          icon: CustomIconWidget(
                            iconName: 'analytics',
                            color: Colors.white,
                            size: 4.w,
                          ),
                          label: Text('Analyze'),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 4.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getRatingColor(String rating) {
    switch (rating.toLowerCase()) {
      case 'excellent':
        return Colors.green[600]!;
      case 'good':
        return Colors.lightGreen[600]!;
      case 'neutral':
        return Colors.amber[600]!;
      case 'caution':
        return Colors.orange[600]!;
      case 'avoid':
        return Colors.red[600]!;
      default:
        return AppTheme.lightTheme.colorScheme.onSurface;
    }
  }
}
