import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class BackgroundGradientWidget extends StatefulWidget {
  const BackgroundGradientWidget({Key? key}) : super(key: key);

  @override
  State<BackgroundGradientWidget> createState() =>
      _BackgroundGradientWidgetState();
}

class _BackgroundGradientWidgetState extends State<BackgroundGradientWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _gradientAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 3000),
      vsync: this,
    );

    _gradientAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Container(
          width: 100.w,
          height: 100.h,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(
                  const Color(0xFF8B0000),
                  AppTheme.lightTheme.colorScheme.primary,
                  _gradientAnimation.value,
                )!,
                Color.lerp(
                  const Color(0xFF4A0000),
                  AppTheme.lightTheme.colorScheme.primaryContainer,
                  _gradientAnimation.value,
                )!,
                Color.lerp(
                  const Color(0xFF2D1B00),
                  AppTheme.lightTheme.colorScheme.secondary,
                  _gradientAnimation.value,
                )!,
              ],
              stops: const [0.0, 0.6, 1.0],
            ),
          ),
          child: Stack(
            children: [
              // Flowing qi patterns
              Positioned(
                top: 10.h,
                right: -5.w,
                child: Transform.rotate(
                  angle: _gradientAnimation.value * 0.2,
                  child: Container(
                    width: 30.w,
                    height: 30.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          Colors.white.withValues(
                              alpha: 0.1 * _gradientAnimation.value),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 15.h,
                left: -10.w,
                child: Transform.rotate(
                  angle: -_gradientAnimation.value * 0.15,
                  child: Container(
                    width: 40.w,
                    height: 40.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          AppTheme.lightTheme.colorScheme.secondary.withValues(
                              alpha: 0.2 * _gradientAnimation.value),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              // Traditional Chinese pattern overlay
              Positioned(
                top: 25.h,
                left: 10.w,
                child: Opacity(
                  opacity: 0.1 * _gradientAnimation.value,
                  child: Transform.rotate(
                    angle: _gradientAnimation.value * 0.1,
                    child: CustomIconWidget(
                      iconName: 'auto_awesome',
                      color: Colors.white,
                      size: 15.w,
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 30.h,
                right: 15.w,
                child: Opacity(
                  opacity: 0.08 * _gradientAnimation.value,
                  child: Transform.rotate(
                    angle: -_gradientAnimation.value * 0.12,
                    child: CustomIconWidget(
                      iconName: 'stars',
                      color: Colors.white,
                      size: 12.w,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
