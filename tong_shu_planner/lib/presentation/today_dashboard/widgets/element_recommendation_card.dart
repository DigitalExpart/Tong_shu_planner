import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class ElementRecommendationCard extends StatefulWidget {
  final Map<String, dynamic> elementData;

  const ElementRecommendationCard({
    Key? key,
    required this.elementData,
  }) : super(key: key);

  @override
  State<ElementRecommendationCard> createState() =>
      _ElementRecommendationCardState();
}

class _ElementRecommendationCardState extends State<ElementRecommendationCard> {
  String _selectedDirection = '';

  @override
  void initState() {
    super.initState();
    _selectedDirection =
        (widget.elementData['auspicious_directions'] as List).first as String;
  }

  Color _getElementColor(String element) {
    switch (element.toLowerCase()) {
      case 'wood':
        return Colors.green[600]!;
      case 'fire':
        return Colors.red[600]!;
      case 'earth':
        return Colors.brown[600]!;
      case 'metal':
        return Colors.grey[600]!;
      case 'water':
        return Colors.blue[600]!;
      default:
        return AppTheme.lightTheme.primaryColor;
    }
  }

  void _onDirectionTap(String direction) {
    HapticFeedback.lightImpact();
    setState(() {
      _selectedDirection = direction;
    });
  }

  @override
  Widget build(BuildContext context) {
    final element = widget.elementData['element'] as String;
    final elementColor = _getElementColor(element);
    final auspiciousDirections =
        (widget.elementData['auspicious_directions'] as List).cast<String>();
    final colors = (widget.elementData['colors'] as List).cast<String>();

    return Container(
      width: 90.w,
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        child: Padding(
          padding: EdgeInsets.all(4.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(2.w),
                    decoration: BoxDecoration(
                      color: elementColor.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: CustomIconWidget(
                      iconName: _getElementIcon(element),
                      color: elementColor,
                      size: 6.w,
                    ),
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Today\'s Element',
                          style: AppTheme.lightTheme.textTheme.titleLarge
                              ?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          element.toUpperCase(),
                          style: AppTheme.lightTheme.textTheme.titleMedium
                              ?.copyWith(
                            color: elementColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: 3.h),

              // Element Description
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(3.w),
                decoration: BoxDecoration(
                  color: elementColor.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: elementColor.withValues(alpha: 0.2),
                  ),
                ),
                child: Text(
                  widget.elementData['description'] as String,
                  style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                    height: 1.4,
                  ),
                ),
              ),

              SizedBox(height: 3.h),

              // Auspicious Colors
              Text(
                'Auspicious Colors',
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 1.h),

              Wrap(
                spacing: 2.w,
                runSpacing: 1.h,
                children: colors
                    .map((color) => Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 3.w, vertical: 1.h),
                          decoration: BoxDecoration(
                            color:
                                _getColorFromName(color).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: _getColorFromName(color)
                                  .withValues(alpha: 0.3),
                            ),
                          ),
                          child: Text(
                            color,
                            style: AppTheme.lightTheme.textTheme.bodySmall
                                ?.copyWith(
                              color: _getColorFromName(color),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ))
                    .toList(),
              ),

              SizedBox(height: 3.h),

              // Interactive Compass
              Text(
                'Auspicious Directions',
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(height: 1.h),

              Center(
                child: Container(
                  width: 60.w,
                  height: 60.w,
                  child: Stack(
                    children: [
                      // Compass Background
                      Container(
                        width: 60.w,
                        height: 60.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppTheme.lightTheme.colorScheme.surface,
                          border: Border.all(
                            color: AppTheme.lightTheme.dividerColor,
                            width: 2,
                          ),
                        ),
                      ),

                      // Direction Buttons
                      ..._buildDirectionButtons(
                          auspiciousDirections, elementColor),

                      // Center Element
                      Center(
                        child: Container(
                          width: 15.w,
                          height: 15.w,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: elementColor,
                          ),
                          child: Center(
                            child: Text(
                              element[0].toUpperCase(),
                              style: AppTheme.lightTheme.textTheme.titleMedium
                                  ?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 2.h),

              // Selected Direction Info
              if (_selectedDirection.isNotEmpty)
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(3.w),
                  decoration: BoxDecoration(
                    color: elementColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      CustomIconWidget(
                        iconName: 'explore',
                        color: elementColor,
                        size: 5.w,
                      ),
                      SizedBox(width: 2.w),
                      Expanded(
                        child: Text(
                          'Face $_selectedDirection for enhanced energy flow and better decision making',
                          style: AppTheme.lightTheme.textTheme.bodyMedium
                              ?.copyWith(
                            color: elementColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  String _getElementIcon(String element) {
    switch (element.toLowerCase()) {
      case 'wood':
        return 'park';
      case 'fire':
        return 'local_fire_department';
      case 'earth':
        return 'terrain';
      case 'metal':
        return 'hardware';
      case 'water':
        return 'water_drop';
      default:
        return 'circle';
    }
  }

  Color _getColorFromName(String colorName) {
    switch (colorName.toLowerCase()) {
      case 'red':
        return Colors.red[600]!;
      case 'gold':
      case 'yellow':
        return Colors.amber[600]!;
      case 'green':
        return Colors.green[600]!;
      case 'blue':
        return Colors.blue[600]!;
      case 'white':
        return Colors.grey[600]!;
      case 'black':
        return Colors.grey[800]!;
      case 'brown':
        return Colors.brown[600]!;
      default:
        return AppTheme.lightTheme.primaryColor;
    }
  }

  List<Widget> _buildDirectionButtons(
      List<String> directions, Color elementColor) {
    final directionPositions = {
      'North': {'top': 2.w, 'left': 27.w},
      'Northeast': {'top': 8.w, 'left': 42.w},
      'East': {'top': 27.w, 'left': 50.w},
      'Southeast': {'top': 42.w, 'left': 42.w},
      'South': {'top': 50.w, 'left': 27.w},
      'Southwest': {'top': 42.w, 'left': 8.w},
      'West': {'top': 27.w, 'left': 2.w},
      'Northwest': {'top': 8.w, 'left': 8.w},
    };

    return directions.map((direction) {
      final position = directionPositions[direction];
      if (position == null) return SizedBox.shrink();

      final isSelected = _selectedDirection == direction;

      return Positioned(
        top: position['top']!,
        left: position['left']!,
        child: GestureDetector(
          onTap: () => _onDirectionTap(direction),
          child: Container(
            width: 12.w,
            height: 12.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected ? elementColor : Colors.white,
              border: Border.all(
                color: elementColor,
                width: 2,
              ),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: elementColor.withValues(alpha: 0.3),
                        blurRadius: 8,
                        spreadRadius: 2,
                      ),
                    ]
                  : null,
            ),
            child: Center(
              child: Text(
                direction.substring(0, direction.length > 2 ? 2 : 1),
                style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                  color: isSelected ? Colors.white : elementColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 8.sp,
                ),
              ),
            ),
          ),
        ),
      );
    }).toList();
  }
}
