import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/alternative_timing_widget.dart';
import './widgets/event_form_widget.dart';
import './widgets/tong_shu_analysis_widget.dart';

class EventCreation extends StatefulWidget {
  const EventCreation({Key? key}) : super(key: key);

  @override
  State<EventCreation> createState() => _EventCreationState();
}

class _EventCreationState extends State<EventCreation> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _locationController = TextEditingController();
  final _descriptionController = TextEditingController();

  DateTime _selectedDate = DateTime.now().add(const Duration(days: 1));
  TimeOfDay _selectedTime = const TimeOfDay(hour: 10, minute: 0);
  String _selectedCategory = 'Business';
  bool _googleCalendarSync = true;
  bool _calendlyIntegration = false;
  bool _showAdvancedOptions = false;
  bool _showAlternativeTiming = false;
  bool _isLoading = false;

  // Mock data for conflicts and suggestions
  final List<Map<String, dynamic>> _mockConflicts = [
    {
      "title": "Team Meeting",
      "time": "10:00 AM - 11:00 AM",
      "type": "conflict"
    },
    {"title": "Client Call", "time": "2:00 PM - 3:00 PM", "type": "conflict"}
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _locationController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          'Create Event',
          style: AppTheme.lightTheme.textTheme.titleLarge,
        ),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: CustomIconWidget(
            iconName: 'close',
            color: AppTheme.textPrimaryLight,
            size: 6.w,
          ),
        ),
        actions: [
          TextButton(
            onPressed: _isFormValid() ? _saveEvent : null,
            child: _isLoading
                ? SizedBox(
                    width: 4.w,
                    height: 4.w,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppTheme.primaryLight,
                      ),
                    ),
                  )
                : Text(
                    'Save',
                    style: TextStyle(
                      color: _isFormValid()
                          ? AppTheme.primaryLight
                          : AppTheme.textDisabledLight,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
          ),
        ],
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          padding: EdgeInsets.all(4.w),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Event Form
                EventFormWidget(
                  titleController: _titleController,
                  locationController: _locationController,
                  descriptionController: _descriptionController,
                  selectedDate: _selectedDate,
                  selectedTime: _selectedTime,
                  selectedCategory: _selectedCategory,
                  googleCalendarSync: _googleCalendarSync,
                  calendlyIntegration: _calendlyIntegration,
                  onDateChanged: (date) => setState(() => _selectedDate = date),
                  onTimeChanged: (time) => setState(() => _selectedTime = time),
                  onCategoryChanged: (category) =>
                      setState(() => _selectedCategory = category),
                  onGoogleCalendarToggle: (value) =>
                      setState(() => _googleCalendarSync = value),
                  onCalendlyToggle: (value) =>
                      setState(() => _calendlyIntegration = value),
                ),

                SizedBox(height: 4.h),

                // Tong Shu Analysis
                TongShuAnalysisWidget(
                  selectedDate: _selectedDate,
                  selectedTime: _selectedTime,
                  eventCategory: _selectedCategory,
                  onSuggestBetterTime: () {
                    setState(
                        () => _showAlternativeTiming = !_showAlternativeTiming);
                    HapticFeedback.lightImpact();
                  },
                ),

                // Alternative Timing Suggestions
                if (_showAlternativeTiming) ...[
                  SizedBox(height: 3.h),
                  AlternativeTimingWidget(
                    eventCategory: _selectedCategory,
                    originalDate: _selectedDate,
                    originalTime: _selectedTime,
                    onTimingSelected: (date, time) {
                      setState(() {
                        _selectedDate = date;
                        _selectedTime = time;
                        _showAlternativeTiming = false;
                      });
                      HapticFeedback.selectionClick();
                      _showTimingUpdatedSnackBar();
                    },
                  ),
                ],

                SizedBox(height: 4.h),

                // Advanced Options
                InkWell(
                  onTap: () {
                    setState(
                        () => _showAdvancedOptions = !_showAdvancedOptions);
                    HapticFeedback.lightImpact();
                  },
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: 2.h),
                    child: Row(
                      children: [
                        CustomIconWidget(
                          iconName: _showAdvancedOptions
                              ? 'expand_less'
                              : 'expand_more',
                          color: AppTheme.primaryLight,
                          size: 5.w,
                        ),
                        SizedBox(width: 2.w),
                        Text(
                          'Advanced Options',
                          style: AppTheme.lightTheme.textTheme.titleSmall
                              ?.copyWith(
                            color: AppTheme.primaryLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                if (_showAdvancedOptions) ...[
                  _buildAdvancedOptions(),
                ],

                // Calendar Conflicts Warning
                if (_hasConflicts()) ...[
                  SizedBox(height: 3.h),
                  _buildConflictsWarning(),
                ],

                SizedBox(height: 8.h), // Extra space for bottom padding
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAdvancedOptions() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(3.w),
        border: Border.all(
          color: AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Recurring Event
          Row(
            children: [
              CustomIconWidget(
                iconName: 'repeat',
                color: AppTheme.textSecondaryLight,
                size: 5.w,
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: Text(
                  'Recurring Event',
                  style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Switch(
                value: false,
                onChanged: (value) {
                  // Handle recurring event toggle
                },
              ),
            ],
          ),

          SizedBox(height: 2.h),

          // Reminder Settings
          Row(
            children: [
              CustomIconWidget(
                iconName: 'notifications',
                color: AppTheme.textSecondaryLight,
                size: 5.w,
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Reminder',
                      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '15 minutes before',
                      style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                        color: AppTheme.textSecondaryLight,
                      ),
                    ),
                  ],
                ),
              ),
              CustomIconWidget(
                iconName: 'keyboard_arrow_right',
                color: AppTheme.textSecondaryLight,
                size: 5.w,
              ),
            ],
          ),

          SizedBox(height: 2.h),

          // Guest Invitation
          Row(
            children: [
              CustomIconWidget(
                iconName: 'person_add',
                color: AppTheme.textSecondaryLight,
                size: 5.w,
              ),
              SizedBox(width: 3.w),
              Expanded(
                child: Text(
                  'Invite Guests',
                  style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              CustomIconWidget(
                iconName: 'keyboard_arrow_right',
                color: AppTheme.textSecondaryLight,
                size: 5.w,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildConflictsWarning() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.warningLight.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(3.w),
        border: Border.all(
          color: AppTheme.warningLight.withValues(alpha: 0.3),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CustomIconWidget(
                iconName: 'warning',
                color: AppTheme.warningLight,
                size: 5.w,
              ),
              SizedBox(width: 2.w),
              Text(
                'Schedule Conflicts Detected',
                style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                  color: AppTheme.warningLight,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          ..._mockConflicts.map((conflict) => Padding(
                padding: EdgeInsets.only(bottom: 1.h),
                child: Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'event_busy',
                      color: AppTheme.warningLight,
                      size: 4.w,
                    ),
                    SizedBox(width: 2.w),
                    Expanded(
                      child: Text(
                        '${conflict['title']} (${conflict['time']})',
                        style: AppTheme.lightTheme.textTheme.bodySmall,
                      ),
                    ),
                  ],
                ),
              )),
          SizedBox(height: 2.h),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                setState(() => _showAlternativeTiming = true);
              },
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: AppTheme.warningLight),
                foregroundColor: AppTheme.warningLight,
              ),
              child: Text('Find Alternative Time'),
            ),
          ),
        ],
      ),
    );
  }

  bool _isFormValid() {
    return _titleController.text.trim().isNotEmpty;
  }

  bool _hasConflicts() {
    // Mock conflict detection logic
    final selectedHour = _selectedTime.hour;
    return selectedHour == 10 ||
        selectedHour == 14; // Mock conflicts at 10 AM and 2 PM
  }

  Future<void> _saveEvent() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Mock event data
      final eventData = {
        'title': _titleController.text.trim(),
        'date': _selectedDate.toIso8601String(),
        'time':
            '${_selectedTime.hour}:${_selectedTime.minute.toString().padLeft(2, '0')}',
        'category': _selectedCategory,
        'location': _locationController.text.trim(),
        'description': _descriptionController.text.trim(),
        'googleCalendarSync': _googleCalendarSync,
        'calendlyIntegration': _calendlyIntegration,
        'createdAt': DateTime.now().toIso8601String(),
      };

      // Show success message
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                CustomIconWidget(
                  iconName: 'check_circle',
                  color: Colors.white,
                  size: 5.w,
                ),
                SizedBox(width: 2.w),
                Expanded(
                  child: Text(
                    'Event created successfully!',
                    style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            backgroundColor: AppTheme.successLight,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(2.w),
            ),
          ),
        );

        // Navigate back after short delay
        await Future.delayed(const Duration(milliseconds: 500));
        Navigator.pop(context, eventData);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                CustomIconWidget(
                  iconName: 'error',
                  color: Colors.white,
                  size: 5.w,
                ),
                SizedBox(width: 2.w),
                Expanded(
                  child: Text(
                    'Failed to create event. Please try again.',
                    style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
            backgroundColor: AppTheme.errorLight,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(2.w),
            ),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  void _showTimingUpdatedSnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            CustomIconWidget(
              iconName: 'schedule',
              color: Colors.white,
              size: 5.w,
            ),
            SizedBox(width: 2.w),
            Expanded(
              child: Text(
                'Timing updated to more auspicious time',
                style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
        backgroundColor: AppTheme.successLight,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(2.w),
        ),
      ),
    );
  }
}
