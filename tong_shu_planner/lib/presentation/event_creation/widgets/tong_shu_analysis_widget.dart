import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class TongShuAnalysisWidget extends StatelessWidget {
  final DateTime selectedDate;
  final TimeOfDay selectedTime;
  final String eventCategory;
  final VoidCallback onSuggestBetterTime;

  const TongShuAnalysisWidget({
    Key? key,
    required this.selectedDate,
    required this.selectedTime,
    required this.eventCategory,
    required this.onSuggestBetterTime,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final auspiciousnessRating = _calculateAuspiciousnessRating();
    final ratingColor = _getRatingColor(auspiciousnessRating);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(3.w),
        border: Border.all(
          color: ratingColor.withValues(alpha: 0.3),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomIconWidget(
                iconName: 'auto_awesome',
                color: AppTheme.primaryLight,
                size: 5.w,
              ),
              SizedBox(width: 2.w),
              Text(
                'Tong Shu Analysis',
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 3.h),

          // Auspiciousness Rating
          Row(
            children: [
              Text(
                'Auspiciousness Rating:',
                style: AppTheme.lightTheme.textTheme.bodyMedium,
              ),
              SizedBox(width: 2.w),
              Row(
                children: List.generate(5, (index) {
                  return CustomIconWidget(
                    iconName:
                        index < auspiciousnessRating ? 'star' : 'star_border',
                    color: ratingColor,
                    size: 4.w,
                  );
                }),
              ),
              SizedBox(width: 2.w),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 0.5.h),
                decoration: BoxDecoration(
                  color: ratingColor.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(1.w),
                ),
                child: Text(
                  _getRatingText(auspiciousnessRating),
                  style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                    color: ratingColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),

          SizedBox(height: 2.h),

          // Timing Analysis
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(3.w),
            decoration: BoxDecoration(
              color: ratingColor.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(2.w),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Timing Analysis for ${eventCategory}',
                  style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
                SizedBox(height: 1.h),
                Text(
                  _getTimingAnalysis(),
                  style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.textSecondaryLight,
                  ),
                ),
              ],
            ),
          ),

          if (auspiciousnessRating < 4) ...[
            SizedBox(height: 2.h),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: onSuggestBetterTime,
                icon: CustomIconWidget(
                  iconName: 'schedule',
                  color: AppTheme.primaryLight,
                  size: 4.w,
                ),
                label: Text('Suggest Better Time'),
                style: OutlinedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 1.5.h),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  int _calculateAuspiciousnessRating() {
    // Mock calculation based on date, time, and category
    final hour = selectedTime.hour;
    final dayOfWeek = selectedDate.weekday;

    int rating = 3; // Base rating

    // Time-based adjustments
    if (hour >= 9 && hour <= 11) rating += 1; // Dragon hour
    if (hour >= 13 && hour <= 15) rating += 1; // Horse hour
    if (hour >= 6 && hour <= 8) rating -= 1; // Rabbit hour

    // Day-based adjustments
    if (dayOfWeek == 1 || dayOfWeek == 3) rating += 1; // Monday, Wednesday
    if (dayOfWeek == 7) rating -= 1; // Sunday

    // Category-based adjustments
    switch (eventCategory) {
      case 'Business':
        if (dayOfWeek >= 2 && dayOfWeek <= 4) rating += 1;
        break;
      case 'Health':
        if (hour >= 7 && hour <= 9) rating += 1;
        break;
      case 'Relationships':
        if (dayOfWeek == 5 || dayOfWeek == 6) rating += 1;
        break;
    }

    return rating.clamp(1, 5);
  }

  Color _getRatingColor(int rating) {
    switch (rating) {
      case 5:
        return AppTheme.successLight;
      case 4:
        return AppTheme.secondaryLight;
      case 3:
        return AppTheme.warningLight;
      case 2:
        return Colors.orange;
      default:
        return AppTheme.errorLight;
    }
  }

  String _getRatingText(int rating) {
    switch (rating) {
      case 5:
        return 'Excellent';
      case 4:
        return 'Good';
      case 3:
        return 'Neutral';
      case 2:
        return 'Caution';
      default:
        return 'Avoid';
    }
  }

  String _getTimingAnalysis() {
    final hour = selectedTime.hour;
    final dayName = _getDayName(selectedDate.weekday);

    String analysis =
        'Selected timing: $dayName at ${selectedTime.hour.toString().padLeft(2, '0')}:${selectedTime.minute.toString().padLeft(2, '0')}\n\n';

    if (hour >= 9 && hour <= 11) {
      analysis +=
          'Dragon Hour (9-11 AM): Excellent for new beginnings and important decisions.';
    } else if (hour >= 13 && hour <= 15) {
      analysis +=
          'Horse Hour (1-3 PM): Favorable for meetings and collaborations.';
    } else if (hour >= 6 && hour <= 8) {
      analysis +=
          'Rabbit Hour (6-8 AM): Good for personal reflection but avoid major decisions.';
    } else {
      analysis +=
          'Current timing shows moderate energy flow for ${eventCategory.toLowerCase()} activities.';
    }

    return analysis;
  }

  String _getDayName(int weekday) {
    const days = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday'
    ];
    return days[weekday - 1];
  }
}