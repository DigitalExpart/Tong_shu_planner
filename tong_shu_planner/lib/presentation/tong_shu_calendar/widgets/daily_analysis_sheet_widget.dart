import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class DailyAnalysisSheetWidget extends StatelessWidget {
  final DateTime selectedDate;
  final Map<String, dynamic> dailyAnalysis;
  final List<Map<String, dynamic>> events;
  final VoidCallback onClose;
  final Function(String) onAddEvent;
  final Function(DateTime) onSetReminder;
  final Function(String) onShareFortune;

  const DailyAnalysisSheetWidget({
    Key? key,
    required this.selectedDate,
    required this.dailyAnalysis,
    required this.events,
    required this.onClose,
    required this.onAddEvent,
    required this.onSetReminder,
    required this.onShareFortune,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80.h,
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          _buildHeader(),
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildDateInfo(),
                  SizedBox(height: 3.h),
                  _buildAuspiciousnessCard(),
                  SizedBox(height: 3.h),
                  _buildRecommendedActivities(),
                  SizedBox(height: 3.h),
                  _buildElementAnalysis(),
                  SizedBox(height: 3.h),
                  _buildEventsSection(),
                  SizedBox(height: 3.h),
                  _buildQuickActions(),
                  SizedBox(height: 4.h),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Daily Analysis',
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
              color: AppTheme.lightTheme.colorScheme.onSurface,
            ),
          ),
          GestureDetector(
            onTap: onClose,
            child: Container(
              padding: EdgeInsets.all(1.w),
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppTheme.lightTheme.colorScheme.outline
                      .withValues(alpha: 0.3),
                ),
              ),
              child: CustomIconWidget(
                iconName: 'close',
                color: AppTheme.lightTheme.colorScheme.onSurface,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateInfo() {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _formatDate(selectedDate),
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppTheme.lightTheme.colorScheme.primary,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            _getLunarDate(selectedDate),
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.lightTheme.colorScheme.secondary,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAuspiciousnessCard() {
    final auspiciousness =
        dailyAnalysis['auspiciousness'] as String? ?? 'neutral';
    final fortune =
        dailyAnalysis['fortune'] as String? ?? 'Balanced energy flows today';

    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: _getAuspiciousnessColor(auspiciousness).withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _getAuspiciousnessColor(auspiciousness).withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomIconWidget(
                iconName: _getAuspiciousnessIcon(auspiciousness),
                color: _getAuspiciousnessColor(auspiciousness),
                size: 24,
              ),
              SizedBox(width: 2.w),
              Text(
                _getAuspiciousnessTitle(auspiciousness),
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: _getAuspiciousnessColor(auspiciousness),
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Text(
            fortune,
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurface,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRecommendedActivities() {
    final goodActivities =
        (dailyAnalysis['goodActivities'] as List<dynamic>?) ?? [];
    final avoidActivities =
        (dailyAnalysis['avoidActivities'] as List<dynamic>?) ?? [];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Recommended Activities',
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppTheme.lightTheme.colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 2.h),
        if (goodActivities.isNotEmpty) ...[
          _buildActivitySection(
              'Auspicious', goodActivities, Colors.green, 'check_circle'),
          SizedBox(height: 2.h),
        ],
        if (avoidActivities.isNotEmpty) ...[
          _buildActivitySection('Avoid', avoidActivities,
              AppTheme.lightTheme.colorScheme.error, 'cancel'),
        ],
      ],
    );
  }

  Widget _buildActivitySection(
      String title, List<dynamic> activities, Color color, String iconName) {
    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: color.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomIconWidget(
                iconName: iconName,
                color: color,
                size: 18,
              ),
              SizedBox(width: 2.w),
              Text(
                title,
                style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
          SizedBox(height: 1.h),
          ...activities
              .map((activity) => Padding(
                    padding: EdgeInsets.only(bottom: 0.5.h),
                    child: Text(
                      '• ${activity as String}',
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurface,
                      ),
                    ),
                  ))
              .toList(),
        ],
      ),
    );
  }

  Widget _buildElementAnalysis() {
    final element = dailyAnalysis['element'] as String? ?? 'Wood';
    final direction = dailyAnalysis['direction'] as String? ?? 'East';
    final color = dailyAnalysis['color'] as String? ?? 'Green';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Five Elements Analysis',
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppTheme.lightTheme.colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 2.h),
        Row(
          children: [
            Expanded(
              child: _buildElementCard('Element', element, 'nature'),
            ),
            SizedBox(width: 2.w),
            Expanded(
              child: _buildElementCard('Direction', direction, 'explore'),
            ),
            SizedBox(width: 2.w),
            Expanded(
              child: _buildElementCard('Color', color, 'palette'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildElementCard(String title, String value, String iconName) {
    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        children: [
          CustomIconWidget(
            iconName: iconName,
            color: AppTheme.lightTheme.colorScheme.secondary,
            size: 20,
          ),
          SizedBox(height: 1.h),
          Text(
            title,
            style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurface
                  .withValues(alpha: 0.7),
            ),
          ),
          SizedBox(height: 0.5.h),
          Text(
            value,
            style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: AppTheme.lightTheme.colorScheme.onSurface,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildEventsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Events Today',
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppTheme.lightTheme.colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 2.h),
        events.isEmpty
            ? Container(
                padding: EdgeInsets.all(4.w),
                decoration: BoxDecoration(
                  color: AppTheme.lightTheme.colorScheme.surface
                      .withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: AppTheme.lightTheme.colorScheme.outline
                        .withValues(alpha: 0.3),
                  ),
                ),
                child: Text(
                  'No events scheduled for this day',
                  style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.onSurface
                        .withValues(alpha: 0.7),
                  ),
                ),
              )
            : Column(
                children:
                    events.map((event) => _buildEventCard(event)).toList(),
              ),
      ],
    );
  }

  Widget _buildEventCard(Map<String, dynamic> event) {
    return Container(
      margin: EdgeInsets.only(bottom: 2.h),
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 1.w,
            height: 6.h,
            decoration: BoxDecoration(
              color: _getEventColor(event['type'] as String? ?? 'default'),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event['title'] as String? ?? 'Untitled Event',
                  style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppTheme.lightTheme.colorScheme.onSurface,
                  ),
                ),
                SizedBox(height: 0.5.h),
                Text(
                  event['time'] as String? ?? 'All day',
                  style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.onSurface
                        .withValues(alpha: 0.7),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: AppTheme.lightTheme.colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 2.h),
        Row(
          children: [
            Expanded(
              child: _buildActionButton(
                'Add Event',
                'add',
                AppTheme.lightTheme.colorScheme.primary,
                () => onAddEvent('event'),
              ),
            ),
            SizedBox(width: 2.w),
            Expanded(
              child: _buildActionButton(
                'Set Reminder',
                'notifications',
                AppTheme.lightTheme.colorScheme.secondary,
                () => onSetReminder(selectedDate),
              ),
            ),
            SizedBox(width: 2.w),
            Expanded(
              child: _buildActionButton(
                'Share Fortune',
                'share',
                AppTheme.lightTheme.colorScheme.tertiary,
                () => onShareFortune(dailyAnalysis['fortune'] as String? ?? ''),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionButton(
      String title, String iconName, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 2.h),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: color.withValues(alpha: 0.3),
          ),
        ),
        child: Column(
          children: [
            CustomIconWidget(
              iconName: iconName,
              color: color,
              size: 24,
            ),
            SizedBox(height: 1.h),
            Text(
              title,
              style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: color,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December'
    ];
    const weekdays = [
      'Sunday',
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday'
    ];

    return '${weekdays[date.weekday % 7]}, ${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  String _getLunarDate(DateTime date) {
    // Mock lunar date calculation
    return '农历九月十五 甲辰年';
  }

  Color _getAuspiciousnessColor(String auspiciousness) {
    switch (auspiciousness) {
      case 'auspicious':
        return AppTheme.lightTheme.colorScheme.secondary;
      case 'inauspicious':
        return AppTheme.lightTheme.colorScheme.error;
      default:
        return AppTheme.lightTheme.colorScheme.tertiary;
    }
  }

  String _getAuspiciousnessIcon(String auspiciousness) {
    switch (auspiciousness) {
      case 'auspicious':
        return 'star';
      case 'inauspicious':
        return 'warning';
      default:
        return 'balance';
    }
  }

  String _getAuspiciousnessTitle(String auspiciousness) {
    switch (auspiciousness) {
      case 'auspicious':
        return 'Auspicious Day';
      case 'inauspicious':
        return 'Inauspicious Day';
      default:
        return 'Neutral Day';
    }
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
}
