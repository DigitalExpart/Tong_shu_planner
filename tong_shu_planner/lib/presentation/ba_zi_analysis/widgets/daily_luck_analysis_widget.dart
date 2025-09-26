import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class DailyLuckAnalysisWidget extends StatelessWidget {
  final Map<String, dynamic> dailyLuck;

  const DailyLuckAnalysisWidget({
    Key? key,
    required this.dailyLuck,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color:
                AppTheme.lightTheme.colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomIconWidget(
                iconName: 'star',
                color: AppTheme.lightTheme.colorScheme.secondary,
                size: 20,
              ),
              SizedBox(width: 2.w),
              Text(
                'Today\'s Luck Analysis',
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),

          // Overall Score
          Row(
            children: [
              Expanded(
                child: _buildScoreCard(
                  'Overall',
                  dailyLuck['overallScore'] as int,
                  AppTheme.lightTheme.colorScheme.primary,
                ),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: _buildScoreCard(
                  'Wealth',
                  dailyLuck['wealthScore'] as int,
                  AppTheme.lightTheme.colorScheme.secondary,
                ),
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: _buildScoreCard(
                  'Health',
                  dailyLuck['healthScore'] as int,
                  const Color(0xFF4CAF50),
                ),
              ),
            ],
          ),

          SizedBox(height: 3.h),

          // Recommendations
          Text(
            'Recommendations',
            style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),

          ...(dailyLuck['recommendations'] as List<dynamic>).map((rec) {
            final recommendation = rec as Map<String, dynamic>;
            return Container(
              margin: EdgeInsets.only(bottom: 1.h),
              padding: EdgeInsets.all(3.w),
              decoration: BoxDecoration(
                color: _getCategoryColor(recommendation['category'] as String)
                    .withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: _getCategoryColor(recommendation['category'] as String)
                      .withValues(alpha: 0.3),
                ),
              ),
              child: Row(
                children: [
                  CustomIconWidget(
                    iconName:
                        _getCategoryIcon(recommendation['category'] as String),
                    color:
                        _getCategoryColor(recommendation['category'] as String),
                    size: 16,
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          recommendation['category'] as String,
                          style: AppTheme.lightTheme.textTheme.labelMedium
                              ?.copyWith(
                            color: _getCategoryColor(
                                recommendation['category'] as String),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 0.5.h),
                        Text(
                          recommendation['text'] as String,
                          style:
                              AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }).toList(),

          SizedBox(height: 2.h),

          // Lucky Elements
          Text(
            'Lucky Elements Today',
            style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),

          Row(
            children: [
              _buildLuckyElement(
                'Color',
                dailyLuck['luckyColor'] as String,
                CustomIconWidget(
                  iconName: 'palette',
                  color: AppTheme.lightTheme.colorScheme.primary,
                  size: 16,
                ),
              ),
              SizedBox(width: 4.w),
              _buildLuckyElement(
                'Direction',
                dailyLuck['luckyDirection'] as String,
                CustomIconWidget(
                  iconName: 'navigation',
                  color: AppTheme.lightTheme.colorScheme.secondary,
                  size: 16,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildScoreCard(String title, int score, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 2.h, horizontal: 3.w),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 0.5.h),
          Text(
            '$score',
            style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            '/100',
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLuckyElement(String title, String value, Widget icon) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(3.w),
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color:
                AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.3),
          ),
        ),
        child: Row(
          children: [
            icon,
            SizedBox(width: 2.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    value,
                    style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Business':
        return AppTheme.lightTheme.colorScheme.primary;
      case 'Relationships':
        return const Color(0xFFE91E63);
      case 'Health':
        return const Color(0xFF4CAF50);
      case 'Travel':
        return const Color(0xFF2196F3);
      default:
        return AppTheme.lightTheme.colorScheme.secondary;
    }
  }

  String _getCategoryIcon(String category) {
    switch (category) {
      case 'Business':
        return 'business';
      case 'Relationships':
        return 'favorite';
      case 'Health':
        return 'health_and_safety';
      case 'Travel':
        return 'flight';
      default:
        return 'info';
    }
  }
}
