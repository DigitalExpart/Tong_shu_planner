import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';

class CustomPageIndicatorWidget extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final Color? activeColor;
  final Color? inactiveColor;

  const CustomPageIndicatorWidget({
    Key? key,
    required this.currentPage,
    required this.totalPages,
    this.activeColor,
    this.inactiveColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        totalPages,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: EdgeInsets.symmetric(horizontal: 1.w),
          height: 8,
          width: currentPage == index ? 24 : 8,
          decoration: BoxDecoration(
            color:
                currentPage == index
                    ? (activeColor ?? AppTheme.lightTheme.colorScheme.primary)
                    : (inactiveColor ??
                        AppTheme.lightTheme.colorScheme.primary.withValues(
                          alpha: 0.3,
                        )),
            borderRadius: BorderRadius.circular(4),
          ),
        ),
      ),
    );
  }
}
