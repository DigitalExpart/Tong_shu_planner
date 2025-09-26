import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class AlternativeTimingWidget extends StatelessWidget {
  final String eventCategory;
  final DateTime originalDate;
  final TimeOfDay originalTime;
  final Function(DateTime, TimeOfDay) onTimingSelected;

  const AlternativeTimingWidget({
    Key? key,
    required this.eventCategory,
    required this.originalDate,
    required this.originalTime,
    required this.onTimingSelected,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final suggestions = _generateTimingSuggestions();

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(3.w),
        border: Border.all(
          color: AppTheme.successLight.withValues(alpha: 0.3),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomIconWidget(
                iconName: 'lightbulb',
                color: AppTheme.successLight,
                size: 5.w,
              ),
              SizedBox(width: 2.w),
              Text(
                'Better Timing Suggestions',
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppTheme.successLight,
                ),
              ),
            ],
          ),

          SizedBox(height: 2.h),

          Text(
            'Based on Tong Shu principles for ${eventCategory.toLowerCase()} activities:',
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textSecondaryLight,
            ),
          ),

          SizedBox(height: 3.h),

          // Timing Suggestions List
          ...suggestions
              .map((suggestion) => _buildTimingSuggestion(suggestion)),
        ],
      ),
    );
  }

  Widget _buildTimingSuggestion(Map<String, dynamic> suggestion) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(bottom: 2.h),
      child: InkWell(
        onTap: () => onTimingSelected(
          suggestion['date'] as DateTime,
          suggestion['time'] as TimeOfDay,
        ),
        borderRadius: BorderRadius.circular(2.w),
        child: Container(
          padding: EdgeInsets.all(3.w),
          decoration: BoxDecoration(
            color: AppTheme.successLight.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(2.w),
            border: Border.all(
              color: AppTheme.successLight.withValues(alpha: 0.2),
            ),
          ),
          child: Row(
            children: [
              // Rating Stars
              Row(
                children: List.generate(5, (index) {
                  return CustomIconWidget(
                    iconName: index < (suggestion['rating'] as int)
                        ? 'star'
                        : 'star_border',
                    color: AppTheme.successLight,
                    size: 3.5.w,
                  );
                }),
              ),

              SizedBox(width: 3.w),

              // Date and Time Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CustomIconWidget(
                          iconName: 'calendar_today',
                          color: AppTheme.textSecondaryLight,
                          size: 4.w,
                        ),
                        SizedBox(width: 1.w),
                        Text(
                          _formatDate(suggestion['date'] as DateTime),
                          style: AppTheme.lightTheme.textTheme.bodyMedium
                              ?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(width: 3.w),
                        CustomIconWidget(
                          iconName: 'access_time',
                          color: AppTheme.textSecondaryLight,
                          size: 4.w,
                        ),
                        SizedBox(width: 1.w),
                        Text(
                          _formatTimeOfDay(suggestion['time'] as TimeOfDay),
                          style: AppTheme.lightTheme.textTheme.bodyMedium
                              ?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 0.5.h),
                    Text(
                      suggestion['reason'] as String,
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondaryLight,
                      ),
                    ),
                  ],
                ),
              ),

              // Select Button
              CustomIconWidget(
                iconName: 'arrow_forward_ios',
                color: AppTheme.successLight,
                size: 4.w,
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Map<String, dynamic>> _generateTimingSuggestions() {
    final List<Map<String, dynamic>> suggestions = [];
    final now = DateTime.now();

    // Generate suggestions for the next 7 days
    for (int i = 0; i < 7; i++) {
      final date = now.add(Duration(days: i));
      final auspiciousTimes = _getAuspiciousTimesForDate(date);

      for (final timeData in auspiciousTimes) {
        if (suggestions.length >= 3) break; // Limit to 3 suggestions

        suggestions.add({
          'date': date,
          'time': timeData['time'],
          'rating': timeData['rating'],
          'reason': timeData['reason'],
        });
      }

      if (suggestions.length >= 3) break;
    }

    return suggestions;
  }

  List<Map<String, dynamic>> _getAuspiciousTimesForDate(DateTime date) {
    final List<Map<String, dynamic>> times = [];

    // Dragon Hour (9-11 AM) - Generally auspicious
    times.add({
      'time': const TimeOfDay(hour: 9, minute: 30),
      'rating': 5,
      'reason':
          'Dragon Hour: Excellent for new beginnings and important decisions',
    });

    // Horse Hour (1-3 PM) - Good for meetings
    times.add({
      'time': const TimeOfDay(hour: 14, minute: 0),
      'rating': 4,
      'reason': 'Horse Hour: Favorable for meetings and collaborations',
    });

    // Category-specific timing
    switch (eventCategory) {
      case 'Business':
        times.add({
          'time': const TimeOfDay(hour: 10, minute: 0),
          'rating': 5,
          'reason': 'Optimal business timing with strong yang energy',
        });
        break;
      case 'Health':
        times.add({
          'time': const TimeOfDay(hour: 7, minute: 30),
          'rating': 4,
          'reason': 'Morning energy supports health and wellness activities',
        });
        break;
      case 'Relationships':
        times.add({
          'time': const TimeOfDay(hour: 19, minute: 0),
          'rating': 4,
          'reason': 'Evening hours promote harmony and connection',
        });
        break;
      case 'Personal':
        times.add({
          'time': const TimeOfDay(hour: 16, minute: 30),
          'rating': 4,
          'reason': 'Afternoon timing supports personal growth activities',
        });
        break;
    }

    // Sort by rating (highest first)
    times.sort((a, b) => (b['rating'] as int).compareTo(a['rating'] as int));

    return times.take(2).toList(); // Return top 2 times for this date
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = date.difference(now).inDays;

    if (difference == 0) {
      return 'Today';
    } else if (difference == 1) {
      return 'Tomorrow';
    } else {
      const months = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec'
      ];
      return '${date.day} ${months[date.month - 1]}';
    }
  }

  String _formatTimeOfDay(TimeOfDay time) {
    final hour = time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    final displayHour = hour == 0 ? 12 : hour;
    return '$displayHour:$minute $period';
  }
}