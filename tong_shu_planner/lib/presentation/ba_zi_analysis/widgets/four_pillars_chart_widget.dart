import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class FourPillarsChartWidget extends StatelessWidget {
  final Map<String, dynamic> baZiData;
  final Function(String) onPillarTap;

  const FourPillarsChartWidget({
    Key? key,
    required this.baZiData,
    required this.onPillarTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final pillars = baZiData['fourPillars'] as List<dynamic>;

    return Container(
      height: 25.h,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 4.w),
        child: Row(
          children: pillars.asMap().entries.map((entry) {
            final index = entry.key;
            final pillar = entry.value as Map<String, dynamic>;

            return Container(
              width: 20.w,
              margin:
                  EdgeInsets.only(right: index < pillars.length - 1 ? 3.w : 0),
              child: _buildPillarCard(pillar, context),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildPillarCard(Map<String, dynamic> pillar, BuildContext context) {
    return GestureDetector(
      onTap: () => onPillarTap(pillar['type'] as String),
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color:
                AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.3),
          ),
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
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 1.h),
              decoration: BoxDecoration(
                color: _getPillarColor(pillar['type'] as String)
                    .withValues(alpha: 0.1),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              child: Text(
                pillar['type'] as String,
                textAlign: TextAlign.center,
                style: AppTheme.lightTheme.textTheme.labelMedium?.copyWith(
                  color: _getPillarColor(pillar['type'] as String),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            // Heavenly Stem
            Expanded(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 2.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      pillar['heavenlyStem']['symbol'] as String,
                      style:
                          AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                        color: _getElementColor(
                            pillar['heavenlyStem']['element'] as String),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 0.5.h),
                    Text(
                      pillar['heavenlyStem']['element'] as String,
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Divider
            Container(
              height: 1,
              margin: EdgeInsets.symmetric(horizontal: 2.w),
              color: AppTheme.lightTheme.colorScheme.outline
                  .withValues(alpha: 0.2),
            ),

            // Earthly Branch
            Expanded(
              child: Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 2.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      pillar['earthlyBranch']['symbol'] as String,
                      style:
                          AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                        color: _getElementColor(
                            pillar['earthlyBranch']['element'] as String),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 0.5.h),
                    Text(
                      pillar['earthlyBranch']['element'] as String,
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getPillarColor(String pillarType) {
    switch (pillarType) {
      case 'Year':
        return AppTheme.lightTheme.colorScheme.primary;
      case 'Month':
        return AppTheme.lightTheme.colorScheme.secondary;
      case 'Day':
        return AppTheme.lightTheme.colorScheme.tertiary;
      case 'Hour':
        return const Color(0xFF9C27B0);
      default:
        return AppTheme.lightTheme.colorScheme.primary;
    }
  }

  Color _getElementColor(String element) {
    switch (element) {
      case 'Wood':
        return const Color(0xFF4CAF50);
      case 'Fire':
        return const Color(0xFFF44336);
      case 'Earth':
        return const Color(0xFF795548);
      case 'Metal':
        return const Color(0xFF9E9E9E);
      case 'Water':
        return const Color(0xFF2196F3);
      default:
        return AppTheme.lightTheme.colorScheme.onSurface;
    }
  }
}
