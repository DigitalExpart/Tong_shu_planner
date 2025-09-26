import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';
import './calendar_date_cell_widget.dart';

class CalendarGridWidget extends StatelessWidget {
  final DateTime focusedDay;
  final DateTime? selectedDay;
  final CalendarFormat calendarFormat;
  final Function(DateTime, DateTime) onDaySelected;
  final Function(DateTime) onPageChanged;
  final Map<DateTime, List<Map<String, dynamic>>> events;
  final Map<DateTime, DateAuspiciousness> auspiciousDates;

  const CalendarGridWidget({
    Key? key,
    required this.focusedDay,
    this.selectedDay,
    required this.calendarFormat,
    required this.onDaySelected,
    required this.onPageChanged,
    required this.events,
    required this.auspiciousDates,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 2.w),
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
      child: TableCalendar<Map<String, dynamic>>(
        firstDay: DateTime.utc(2020, 1, 1),
        lastDay: DateTime.utc(2030, 12, 31),
        focusedDay: focusedDay,
        selectedDayPredicate: (day) => isSameDay(selectedDay, day),
        calendarFormat: calendarFormat,
        eventLoader: (day) => events[day] ?? [],
        startingDayOfWeek: StartingDayOfWeek.sunday,
        onDaySelected: onDaySelected,
        onPageChanged: onPageChanged,
        headerVisible: false,
        daysOfWeekVisible: true,
        calendarStyle: CalendarStyle(
          outsideDaysVisible: true,
          weekendTextStyle: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onSurface,
          ) ?? const TextStyle(),
          holidayTextStyle: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.lightTheme.colorScheme.error,
          ) ?? const TextStyle(),
          defaultTextStyle: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onSurface,
          ) ?? const TextStyle(),
          outsideTextStyle: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onSurface
                .withValues(alpha: 0.4),
          ) ?? const TextStyle(),
          selectedTextStyle: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onPrimary,
            fontWeight: FontWeight.w600,
          ) ?? const TextStyle(),
          todayTextStyle: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.lightTheme.colorScheme.primary,
            fontWeight: FontWeight.w700,
          ) ?? const TextStyle(),
          selectedDecoration: BoxDecoration(
            color: AppTheme.lightTheme.colorScheme.primary,
            shape: BoxShape.circle,
          ),
          todayDecoration: BoxDecoration(
            color:
                AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.2),
            shape: BoxShape.circle,
            border: Border.all(
              color: AppTheme.lightTheme.colorScheme.primary,
              width: 1.5,
            ),
          ),
          defaultDecoration: const BoxDecoration(),
          weekendDecoration: const BoxDecoration(),
          outsideDecoration: const BoxDecoration(),
          markerDecoration: BoxDecoration(
            color: AppTheme.lightTheme.colorScheme.secondary,
            shape: BoxShape.circle,
          ),
          markersMaxCount: 3,
          canMarkersOverflow: false,
          markersOffset: const PositionedOffset(bottom: 4),
          markerSize: 1.5.w,
          markerMargin: EdgeInsets.symmetric(horizontal: 0.3.w),
        ),
        daysOfWeekStyle: DaysOfWeekStyle(
          weekdayStyle: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ) ?? const TextStyle(),
          weekendStyle: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onSurface,
            fontWeight: FontWeight.w600,
          ) ?? const TextStyle(),
        ),
        calendarBuilders: CalendarBuilders(
          defaultBuilder: (context, day, focusedDay) => _buildCustomCell(
            day,
            true,
            isSameDay(day, DateTime.now()),
            isSameDay(day, selectedDay),
          ),
          outsideBuilder: (context, day, focusedDay) => _buildCustomCell(
            day,
            false,
            false,
            false,
          ),
          selectedBuilder: (context, day, focusedDay) => _buildCustomCell(
            day,
            true,
            isSameDay(day, DateTime.now()),
            true,
          ),
          todayBuilder: (context, day, focusedDay) => _buildCustomCell(
            day,
            true,
            true,
            isSameDay(day, selectedDay),
          ),
          markerBuilder: (context, day, events) => Container(),
        ),
      ),
    );
  }

  Widget _buildCustomCell(
      DateTime day, bool isCurrentMonth, bool isToday, bool isSelected) {
    final eventList = events[day] ?? [];
    final eventColors = eventList
        .map((event) => _getEventColor(event['type'] as String? ?? 'default'))
        .toList();
    final auspiciousness = auspiciousDates[day] ?? DateAuspiciousness.neutral;

    return CalendarDateCellWidget(
      date: day,
      isCurrentMonth: isCurrentMonth,
      isToday: isToday,
      isSelected: isSelected,
      auspiciousness: auspiciousness,
      eventColors: eventColors,
      onTap: () => onDaySelected(day, focusedDay),
      onLongPress: () => _showQuickActions(day),
    );
  }

  Color _getEventColor(String eventType) {
    switch (eventType) {
      case 'meeting':
        return AppTheme.lightTheme.colorScheme.primary;
      case 'personal':
        return AppTheme.lightTheme.colorScheme.secondary;
      case 'health':
        return Colors.green;
      case 'travel':
        return Colors.blue;
      default:
        return AppTheme.lightTheme.colorScheme.tertiary;
    }
  }

  void _showQuickActions(DateTime day) {
    // This would show a context menu or bottom sheet with quick actions
    // Implementation would be handled by the parent widget
  }
}