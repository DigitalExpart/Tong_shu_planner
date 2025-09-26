import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

enum DateAuspiciousness { auspicious, neutral, inauspicious }

class CalendarDateCellWidget extends StatelessWidget {
  final DateTime date;
  final bool isCurrentMonth;
  final bool isToday;
  final bool isSelected;
  final DateAuspiciousness auspiciousness;
  final List<Color> eventColors;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  const CalendarDateCellWidget({
    Key? key,
    required this.date,
    required this.isCurrentMonth,
    required this.isToday,
    required this.isSelected,
    required this.auspiciousness,
    required this.eventColors,
    required this.onTap,
    required this.onLongPress,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        margin: EdgeInsets.all(0.5.w),
        decoration: BoxDecoration(
          color: _getBackgroundColor(),
          borderRadius: BorderRadius.circular(8),
          border: _getBorder(),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppTheme.lightTheme.colorScheme.primary
                        .withValues(alpha: 0.3),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Gregorian date
            Text(
              date.day.toString(),
              style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                color: _getTextColor(),
                fontWeight: isToday ? FontWeight.w700 : FontWeight.w600,
              ),
            ),
            SizedBox(height: 0.5.h),
            // Lunar date
            Text(
              _getLunarDate(),
              style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                color: _getTextColor().withValues(alpha: 0.7),
                fontSize: 8.sp,
              ),
            ),
            SizedBox(height: 1.h),
            // Event indicators
            if (eventColors.isNotEmpty) _buildEventIndicators(),
          ],
        ),
      ),
    );
  }

  Color _getBackgroundColor() {
    if (isSelected) {
      return AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.1);
    }
    if (isToday) {
      return AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.05);
    }
    if (!isCurrentMonth) {
      return AppTheme.lightTheme.colorScheme.surface.withValues(alpha: 0.5);
    }
    return AppTheme.lightTheme.colorScheme.surface;
  }

  Border? _getBorder() {
    if (isSelected) {
      return Border.all(
        color: AppTheme.lightTheme.colorScheme.primary,
        width: 2,
      );
    }

    switch (auspiciousness) {
      case DateAuspiciousness.auspicious:
        return Border.all(
          color: AppTheme.lightTheme.colorScheme.secondary,
          width: 1.5,
        );
      case DateAuspiciousness.inauspicious:
        return Border.all(
          color: AppTheme.lightTheme.colorScheme.error,
          width: 1.5,
        );
      case DateAuspiciousness.neutral:
        return Border.all(
          color: AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.2),
          width: 1,
        );
    }
  }

  Color _getTextColor() {
    if (isSelected) {
      return AppTheme.lightTheme.colorScheme.primary;
    }
    if (!isCurrentMonth) {
      return AppTheme.lightTheme.colorScheme.onSurface.withValues(alpha: 0.4);
    }
    return AppTheme.lightTheme.colorScheme.onSurface;
  }

  String _getLunarDate() {
    // Mock lunar date calculation - in real app would use proper lunar calendar library
    final lunarDay = (date.day + 10) % 30 + 1;
    return lunarDay.toString();
  }

  Widget _buildEventIndicators() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: eventColors
          .take(3)
          .map((color) => Container(
                width: 1.w,
                height: 1.w,
                margin: EdgeInsets.symmetric(horizontal: 0.2.w),
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ))
          .toList(),
    );
  }
}
