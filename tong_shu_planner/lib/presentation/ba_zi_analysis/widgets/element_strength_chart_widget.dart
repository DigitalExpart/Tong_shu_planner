import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class ElementStrengthChartWidget extends StatelessWidget {
  final Map<String, dynamic> elementData;

  const ElementStrengthChartWidget({
    Key? key,
    required this.elementData,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final elements = elementData['elements'] as List<dynamic>;

    return Container(
      height: 30.h,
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
          Text(
            'Five Elements Balance',
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  flex: 3,
                  child: _buildBarChart(elements),
                ),
                SizedBox(width: 4.w),
                Expanded(
                  flex: 2,
                  child: _buildLegend(elements),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBarChart(List<dynamic> elements) {
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        maxY: 100,
        barTouchData: BarTouchData(
          enabled: true,
          touchTooltipData: BarTouchTooltipData(
            tooltipBgColor: AppTheme.lightTheme.colorScheme.surface,
            tooltipBorder: BorderSide(
              color: AppTheme.lightTheme.colorScheme.outline
                  .withValues(alpha: 0.3),
            ),
            getTooltipItem: (group, groupIndex, rod, rodIndex) {
              final element = elements[group.x.toInt()];
              return BarTooltipItem(
                '${element['name']}\n${element['strength']}%',
                AppTheme.lightTheme.textTheme.bodySmall!,
              );
            },
          ),
        ),
        titlesData: FlTitlesData(
          show: true,
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                if (value.toInt() < elements.length) {
                  final element = elements[value.toInt()];
                  return Padding(
                    padding: EdgeInsets.only(top: 1.h),
                    child: Text(
                      (element['name'] as String).substring(0, 1),
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: _getElementColor(element['name'] as String),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 8.w,
              getTitlesWidget: (value, meta) {
                return Text(
                  '${value.toInt()}',
                  style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                  ),
                );
              },
            ),
          ),
          topTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles:
              const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(show: false),
        gridData: FlGridData(
          show: true,
          horizontalInterval: 20,
          getDrawingHorizontalLine: (value) {
            return FlLine(
              color: AppTheme.lightTheme.colorScheme.outline
                  .withValues(alpha: 0.1),
              strokeWidth: 1,
            );
          },
          drawVerticalLine: false,
        ),
        barGroups: elements.asMap().entries.map((entry) {
          final index = entry.key;
          final element = entry.value as Map<String, dynamic>;

          return BarChartGroupData(
            x: index,
            barRods: [
              BarChartRodData(
                toY: (element['strength'] as num).toDouble(),
                color: _getElementColor(element['name'] as String),
                width: 4.w,
                borderRadius: BorderRadius.circular(2),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildLegend(List<dynamic> elements) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: elements.map((element) {
        final elementMap = element as Map<String, dynamic>;
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 0.5.h),
          child: Row(
            children: [
              Container(
                width: 3.w,
                height: 3.w,
                decoration: BoxDecoration(
                  color: _getElementColor(elementMap['name'] as String),
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: 2.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      elementMap['name'] as String,
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '${elementMap['strength']}%',
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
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
        return AppTheme.lightTheme.colorScheme.primary;
    }
  }
}