import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../core/app_export.dart';
import './widgets/bottom_navigation_widget.dart';
import './widgets/calendar_date_cell_widget.dart';
import './widgets/calendar_grid_widget.dart';
import './widgets/calendar_header_widget.dart';
import './widgets/daily_analysis_sheet_widget.dart';

class TongShuCalendar extends StatefulWidget {
  const TongShuCalendar({Key? key}) : super(key: key);

  @override
  State<TongShuCalendar> createState() => _TongShuCalendarState();
}

class _TongShuCalendarState extends State<TongShuCalendar> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  CalendarFormat _calendarFormat = CalendarFormat.month;
  bool _isWeekView = false;
  bool _isLoading = false;

  // Mock data for events and auspicious dates
  final Map<DateTime, List<Map<String, dynamic>>> _events = {};
  final Map<DateTime, DateAuspiciousness> _auspiciousDates = {};
  final Map<DateTime, Map<String, dynamic>> _dailyAnalyses = {};

  @override
  void initState() {
    super.initState();
    _selectedDay = DateTime.now();
    _initializeMockData();
  }

  void _initializeMockData() {
    // Mock events data
    final now = DateTime.now();
    for (int i = -15; i <= 15; i++) {
      final date = DateTime(now.year, now.month, now.day + i);
      final normalizedDate = DateTime(date.year, date.month, date.day);

      // Add some random events
      if (i % 3 == 0) {
        _events[normalizedDate] = [
          {
            'id': 'event_$i',
            'title': i % 2 == 0 ? 'Business Meeting' : 'Personal Appointment',
            'time': '${9 + (i % 8)}:00 AM',
            'type': i % 2 == 0 ? 'meeting' : 'personal',
            'description':
                'Important ${i % 2 == 0 ? 'business' : 'personal'} event',
          }
        ];
      }

      // Add auspiciousness data
      final auspiciousnessValues = [
        DateAuspiciousness.auspicious,
        DateAuspiciousness.neutral,
        DateAuspiciousness.inauspicious
      ];
      _auspiciousDates[normalizedDate] = auspiciousnessValues[i % 3];

      // Add daily analysis
      _dailyAnalyses[normalizedDate] = {
        'auspiciousness': ['auspicious', 'neutral', 'inauspicious'][i % 3],
        'fortune': _getFortuneText(i % 3),
        'element': ['Wood', 'Fire', 'Earth', 'Metal', 'Water'][i % 5],
        'direction': ['East', 'South', 'Center', 'West', 'North'][i % 5],
        'color': ['Green', 'Red', 'Yellow', 'White', 'Black'][i % 5],
        'goodActivities': _getGoodActivities(i % 3),
        'avoidActivities': _getAvoidActivities(i % 3),
      };
    }
  }

  String _getFortuneText(int type) {
    switch (type) {
      case 0:
        return 'Excellent day for new beginnings and important decisions. The cosmic energy flows favorably, bringing opportunities for growth and success.';
      case 1:
        return 'Balanced energy flows today. A good day for routine activities and maintaining steady progress in your endeavors.';
      case 2:
        return 'Exercise caution today. The energy may be challenging, so focus on patience and avoid major decisions or new ventures.';
      default:
        return 'Balanced energy flows today.';
    }
  }

  List<String> _getGoodActivities(int type) {
    switch (type) {
      case 0:
        return [
          'Starting new projects',
          'Business meetings',
          'Investment decisions',
          'Travel planning',
          'Relationship discussions'
        ];
      case 1:
        return [
          'Routine work',
          'Study and learning',
          'Health activities',
          'Family time',
          'Planning and organizing'
        ];
      case 2:
        return [
          'Rest and meditation',
          'Reflection and review',
          'Light exercise',
          'Reading and research'
        ];
      default:
        return [];
    }
  }

  List<String> _getAvoidActivities(int type) {
    switch (type) {
      case 0:
        return [
          'Procrastination',
          'Negative thinking',
          'Avoiding opportunities'
        ];
      case 1:
        return ['Overexertion', 'Major changes', 'Impulsive decisions'];
      case 2:
        return [
          'Important meetings',
          'Major purchases',
          'New ventures',
          'Confrontations',
          'Risky investments'
        ];
      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            CalendarHeaderWidget(
              currentMonth: _focusedDay,
              isWeekView: _isWeekView,
              onPreviousMonth: _onPreviousMonth,
              onNextMonth: _onNextMonth,
              onToggleView: _onToggleView,
              onSearch: _onSearch,
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: _onRefresh,
                color: AppTheme.lightTheme.colorScheme.primary,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    children: [
                      SizedBox(height: 2.h),
                      CalendarGridWidget(
                        focusedDay: _focusedDay,
                        selectedDay: _selectedDay,
                        calendarFormat: _calendarFormat,
                        onDaySelected: _onDaySelected,
                        onPageChanged: _onPageChanged,
                        events: _events,
                        auspiciousDates: _auspiciousDates,
                      ),
                      SizedBox(height: 4.h),
                      if (_selectedDay != null) _buildSelectedDayInfo(),
                      SizedBox(height: 10.h), // Space for bottom navigation
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationWidget(
        currentIndex: 1, // Calendar tab is active
        onTap: _onBottomNavTap,
      ),
    );
  }

  Widget _buildSelectedDayInfo() {
    if (_selectedDay == null) return const SizedBox.shrink();

    final normalizedDate =
        DateTime(_selectedDay!.year, _selectedDay!.month, _selectedDay!.day);
    final events = _events[normalizedDate] ?? [];
    final analysis = _dailyAnalyses[normalizedDate] ?? {};

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Selected Day Overview',
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppTheme.lightTheme.colorScheme.onSurface,
                ),
              ),
              GestureDetector(
                onTap: _showDailyAnalysisSheet,
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                  decoration: BoxDecoration(
                    color: AppTheme.lightTheme.colorScheme.primary,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'View Details',
                        style:
                            AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                          color: AppTheme.lightTheme.colorScheme.onPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 1.w),
                      CustomIconWidget(
                        iconName: 'arrow_forward',
                        color: AppTheme.lightTheme.colorScheme.onPrimary,
                        size: 14,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          if (events.isNotEmpty) ...[
            Text(
              'Events: ${events.length}',
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurface,
              ),
            ),
            SizedBox(height: 1.h),
          ],
          Text(
            analysis['fortune'] as String? ?? 'No analysis available',
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurface
                  .withValues(alpha: 0.8),
              height: 1.4,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  void _onDaySelected(DateTime selectedDay, DateTime focusedDay) {
    setState(() {
      _selectedDay = selectedDay;
      _focusedDay = focusedDay;
    });
  }

  void _onPageChanged(DateTime focusedDay) {
    setState(() {
      _focusedDay = focusedDay;
    });
  }

  void _onPreviousMonth() {
    setState(() {
      _focusedDay = DateTime(_focusedDay.year, _focusedDay.month - 1, 1);
    });
  }

  void _onNextMonth() {
    setState(() {
      _focusedDay = DateTime(_focusedDay.year, _focusedDay.month + 1, 1);
    });
  }

  void _onToggleView() {
    setState(() {
      _isWeekView = !_isWeekView;
      _calendarFormat =
          _isWeekView ? CalendarFormat.week : CalendarFormat.month;
    });
  }

  void _onSearch() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Search Dates',
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Search for specific dates and activities',
              style: AppTheme.lightTheme.textTheme.bodyMedium,
            ),
            SizedBox(height: 2.h),
            TextField(
              decoration: const InputDecoration(
                hintText: 'Enter date or activity...',
                prefixIcon: Icon(Icons.search),
              ),
              style: AppTheme.lightTheme.textTheme.bodyMedium,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurface
                    .withValues(alpha: 0.7),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Implement search functionality
            },
            child: const Text('Search'),
          ),
        ],
      ),
    );
  }

  Future<void> _onRefresh() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate API call delay
    await Future.delayed(const Duration(seconds: 1));

    // Refresh data (in real app, this would fetch from API)
    _initializeMockData();

    setState(() {
      _isLoading = false;
    });
  }

  void _showDailyAnalysisSheet() {
    if (_selectedDay == null) return;

    final normalizedDate =
        DateTime(_selectedDay!.year, _selectedDay!.month, _selectedDay!.day);
    final events = _events[normalizedDate] ?? [];
    final analysis = _dailyAnalyses[normalizedDate] ?? {};

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => DailyAnalysisSheetWidget(
        selectedDate: _selectedDay!,
        dailyAnalysis: analysis,
        events: events,
        onClose: () => Navigator.pop(context),
        onAddEvent: (type) {
          Navigator.pop(context);
          Navigator.pushNamed(context, '/event-creation');
        },
        onSetReminder: (date) {
          Navigator.pop(context);
          _showReminderDialog(date);
        },
        onShareFortune: (fortune) {
          Navigator.pop(context);
          _shareFortune(fortune);
        },
      ),
    );
  }

  void _showReminderDialog(DateTime date) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Set Reminder',
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          'Set a reminder for auspicious timing on ${date.day}/${date.month}/${date.year}?',
          style: AppTheme.lightTheme.textTheme.bodyMedium,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              'Cancel',
              style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurface
                    .withValues(alpha: 0.7),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Implement reminder setting
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: const Text('Reminder set successfully'),
                  backgroundColor: AppTheme.lightTheme.colorScheme.primary,
                ),
              );
            },
            child: const Text('Set Reminder'),
          ),
        ],
      ),
    );
  }

  void _shareFortune(String fortune) {
    // Implement sharing functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Fortune shared successfully'),
        backgroundColor: AppTheme.lightTheme.colorScheme.secondary,
      ),
    );
  }

  void _onBottomNavTap(int index) {
    final routes = [
      '/today-dashboard',
      '/tong-shu-calendar',
      '/personal-journal',
      '/ba-zi-analysis',
      '/settings-profile',
    ];

    if (index != 1) {
      // Don't navigate if already on calendar
      Navigator.pushNamed(context, routes[index]);
    }
  }
}
