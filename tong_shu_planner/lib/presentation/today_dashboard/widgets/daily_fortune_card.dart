import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class DailyFortuneCard extends StatefulWidget {
  final Map<String, dynamic> fortuneData;

  const DailyFortuneCard({
    Key? key,
    required this.fortuneData,
  }) : super(key: key);

  @override
  State<DailyFortuneCard> createState() => _DailyFortuneCardState();
}

class _DailyFortuneCardState extends State<DailyFortuneCard> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final auspiciousActivities =
        (widget.fortuneData['auspicious'] as List).cast<String>();
    final inauspiciousActivities =
        (widget.fortuneData['inauspicious'] as List).cast<String>();

    return Container(
      width: 90.w,
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: InkWell(
          onTap: () {
            setState(() {
              _isExpanded = !_isExpanded;
            });
          },
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: EdgeInsets.all(4.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'stars',
                      color: AppTheme.lightTheme.primaryColor,
                      size: 6.w,
                    ),
                    SizedBox(width: 3.w),
                    Expanded(
                      child: Text(
                        'Daily Fortune',
                        style:
                            AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    CustomIconWidget(
                      iconName: _isExpanded ? 'expand_less' : 'expand_more',
                      color: AppTheme.lightTheme.colorScheme.onSurface,
                      size: 6.w,
                    ),
                  ],
                ),
                SizedBox(height: 3.h),

                // Fortune Score
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                  decoration: BoxDecoration(
                    color:
                        AppTheme.lightTheme.primaryColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      CustomIconWidget(
                        iconName: 'trending_up',
                        color: AppTheme.lightTheme.primaryColor,
                        size: 4.w,
                      ),
                      SizedBox(width: 2.w),
                      Text(
                        'Fortune Score: ${widget.fortuneData['score']}/10',
                        style:
                            AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                          color: AppTheme.lightTheme.primaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 2.h),

                // Auspicious Activities
                _buildActivitySection(
                  'Auspicious Activities',
                  auspiciousActivities,
                  AppTheme.lightTheme.primaryColor,
                  'check_circle',
                ),

                SizedBox(height: 2.h),

                // Inauspicious Activities
                _buildActivitySection(
                  'Avoid Today',
                  inauspiciousActivities,
                  Colors.red[700]!,
                  'cancel',
                ),

                if (_isExpanded) ...[
                  SizedBox(height: 2.h),
                  Divider(color: AppTheme.lightTheme.dividerColor),
                  SizedBox(height: 2.h),

                  // Detailed Explanation
                  Text(
                    'Detailed Analysis',
                    style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 1.h),
                  Text(
                    widget.fortuneData['detailed_explanation'] as String,
                    style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                      height: 1.5,
                    ),
                  ),

                  SizedBox(height: 2.h),

                  // Best Time
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(3.w),
                    decoration: BoxDecoration(
                      color: AppTheme.lightTheme.colorScheme.surface,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: AppTheme.lightTheme.dividerColor,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CustomIconWidget(
                              iconName: 'schedule',
                              color: AppTheme.lightTheme.colorScheme.primary,
                              size: 4.w,
                            ),
                            SizedBox(width: 2.w),
                            Text(
                              'Best Time for Important Activities',
                              style: AppTheme.lightTheme.textTheme.bodyMedium
                                  ?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 1.h),
                        Text(
                          widget.fortuneData['best_time'] as String,
                          style: AppTheme.lightTheme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActivitySection(
      String title, List<String> activities, Color color, String iconName) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CustomIconWidget(
              iconName: iconName,
              color: color,
              size: 4.w,
            ),
            SizedBox(width: 2.w),
            Text(
              title,
              style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        SizedBox(height: 1.h),
        ...activities
            .take(_isExpanded ? activities.length : 3)
            .map(
              (activity) => Padding(
                padding: EdgeInsets.only(left: 6.w, bottom: 0.5.h),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 1.w,
                      height: 1.w,
                      margin: EdgeInsets.only(top: 1.5.w),
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 2.w),
                    Expanded(
                      child: Text(
                        activity,
                        style: AppTheme.lightTheme.textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
        if (!_isExpanded && activities.length > 3)
          Padding(
            padding: EdgeInsets.only(left: 6.w, top: 0.5.h),
            child: Text(
              '+${activities.length - 3} more',
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                color: AppTheme.lightTheme.colorScheme.primary,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
      ],
    );
  }
}
