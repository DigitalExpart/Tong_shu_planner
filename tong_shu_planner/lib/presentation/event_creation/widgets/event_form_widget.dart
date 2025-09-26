import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class EventFormWidget extends StatefulWidget {
  final TextEditingController titleController;
  final TextEditingController locationController;
  final TextEditingController descriptionController;
  final DateTime selectedDate;
  final TimeOfDay selectedTime;
  final String selectedCategory;
  final bool googleCalendarSync;
  final bool calendlyIntegration;
  final Function(DateTime) onDateChanged;
  final Function(TimeOfDay) onTimeChanged;
  final Function(String) onCategoryChanged;
  final Function(bool) onGoogleCalendarToggle;
  final Function(bool) onCalendlyToggle;

  const EventFormWidget({
    Key? key,
    required this.titleController,
    required this.locationController,
    required this.descriptionController,
    required this.selectedDate,
    required this.selectedTime,
    required this.selectedCategory,
    required this.googleCalendarSync,
    required this.calendlyIntegration,
    required this.onDateChanged,
    required this.onTimeChanged,
    required this.onCategoryChanged,
    required this.onGoogleCalendarToggle,
    required this.onCalendlyToggle,
  }) : super(key: key);

  @override
  State<EventFormWidget> createState() => _EventFormWidgetState();
}

class _EventFormWidgetState extends State<EventFormWidget> {
  final List<String> categories = [
    'Business',
    'Personal',
    'Health',
    'Relationships'
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Event Title
        Text(
          'Event Title *',
          style: AppTheme.lightTheme.textTheme.titleSmall,
        ),
        SizedBox(height: 1.h),
        TextFormField(
          controller: widget.titleController,
          decoration: InputDecoration(
            hintText: 'Enter event title',
            prefixIcon: Padding(
              padding: EdgeInsets.all(3.w),
              child: CustomIconWidget(
                iconName: 'event',
                color: AppTheme.textSecondaryLight,
                size: 5.w,
              ),
            ),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Event title is required';
            }
            return null;
          },
        ),

        SizedBox(height: 3.h),

        // Date and Time Row
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Date *',
                    style: AppTheme.lightTheme.textTheme.titleSmall,
                  ),
                  SizedBox(height: 1.h),
                  InkWell(
                    onTap: () => _selectDate(context),
                    child: Container(
                      width: double.infinity,
                      padding:
                          EdgeInsets.symmetric(horizontal: 4.w, vertical: 3.h),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppTheme.lightTheme.colorScheme.outline
                              .withValues(alpha: 0.5),
                        ),
                        borderRadius: BorderRadius.circular(2.w),
                        color: AppTheme.lightTheme.colorScheme.surface,
                      ),
                      child: Row(
                        children: [
                          CustomIconWidget(
                            iconName: 'calendar_today',
                            color: AppTheme.textSecondaryLight,
                            size: 5.w,
                          ),
                          SizedBox(width: 2.w),
                          Text(
                            '${widget.selectedDate.day}/${widget.selectedDate.month}/${widget.selectedDate.year}',
                            style: AppTheme.lightTheme.textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Time *',
                    style: AppTheme.lightTheme.textTheme.titleSmall,
                  ),
                  SizedBox(height: 1.h),
                  InkWell(
                    onTap: () => _selectTime(context),
                    child: Container(
                      width: double.infinity,
                      padding:
                          EdgeInsets.symmetric(horizontal: 4.w, vertical: 3.h),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppTheme.lightTheme.colorScheme.outline
                              .withValues(alpha: 0.5),
                        ),
                        borderRadius: BorderRadius.circular(2.w),
                        color: AppTheme.lightTheme.colorScheme.surface,
                      ),
                      child: Row(
                        children: [
                          CustomIconWidget(
                            iconName: 'access_time',
                            color: AppTheme.textSecondaryLight,
                            size: 5.w,
                          ),
                          SizedBox(width: 2.w),
                          Text(
                            widget.selectedTime.format(context),
                            style: AppTheme.lightTheme.textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        SizedBox(height: 3.h),

        // Category Selection
        Text(
          'Category *',
          style: AppTheme.lightTheme.textTheme.titleSmall,
        ),
        SizedBox(height: 1.h),
        Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          decoration: BoxDecoration(
            border: Border.all(
              color: AppTheme.lightTheme.colorScheme.outline
                  .withValues(alpha: 0.5),
            ),
            borderRadius: BorderRadius.circular(2.w),
            color: AppTheme.lightTheme.colorScheme.surface,
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: widget.selectedCategory,
              isExpanded: true,
              icon: CustomIconWidget(
                iconName: 'keyboard_arrow_down',
                color: AppTheme.textSecondaryLight,
                size: 5.w,
              ),
              items: categories.map((String category) {
                return DropdownMenuItem<String>(
                  value: category,
                  child: Row(
                    children: [
                      CustomIconWidget(
                        iconName: _getCategoryIcon(category),
                        color: _getCategoryColor(category),
                        size: 5.w,
                      ),
                      SizedBox(width: 2.w),
                      Text(
                        category,
                        style: AppTheme.lightTheme.textTheme.bodyMedium,
                      ),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  widget.onCategoryChanged(newValue);
                }
              },
            ),
          ),
        ),

        SizedBox(height: 3.h),

        // Location
        Text(
          'Location',
          style: AppTheme.lightTheme.textTheme.titleSmall,
        ),
        SizedBox(height: 1.h),
        TextFormField(
          controller: widget.locationController,
          decoration: InputDecoration(
            hintText: 'Enter location',
            prefixIcon: Padding(
              padding: EdgeInsets.all(3.w),
              child: CustomIconWidget(
                iconName: 'location_on',
                color: AppTheme.textSecondaryLight,
                size: 5.w,
              ),
            ),
          ),
        ),

        SizedBox(height: 3.h),

        // Description
        Text(
          'Description',
          style: AppTheme.lightTheme.textTheme.titleSmall,
        ),
        SizedBox(height: 1.h),
        TextFormField(
          controller: widget.descriptionController,
          maxLines: 3,
          decoration: InputDecoration(
            hintText: 'Enter event description',
            prefixIcon: Padding(
              padding: EdgeInsets.all(3.w),
              child: CustomIconWidget(
                iconName: 'description',
                color: AppTheme.textSecondaryLight,
                size: 5.w,
              ),
            ),
          ),
        ),

        SizedBox(height: 3.h),

        // Integration Toggles
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            color:
                AppTheme.lightTheme.colorScheme.surface.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(3.w),
            border: Border.all(
              color: AppTheme.lightTheme.colorScheme.outline
                  .withValues(alpha: 0.2),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Integration Options',
                style: AppTheme.lightTheme.textTheme.titleSmall,
              ),
              SizedBox(height: 2.h),

              // Google Calendar Toggle
              Row(
                children: [
                  CustomIconWidget(
                    iconName: 'event_available',
                    color: AppTheme.primaryLight,
                    size: 5.w,
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Sync with Google Calendar',
                          style: AppTheme.lightTheme.textTheme.bodyMedium
                              ?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          'Automatically add to your Google Calendar',
                          style:
                              AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                            color: AppTheme.textSecondaryLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: widget.googleCalendarSync,
                    onChanged: widget.onGoogleCalendarToggle,
                  ),
                ],
              ),

              SizedBox(height: 2.h),

              // Calendly Toggle
              Row(
                children: [
                  CustomIconWidget(
                    iconName: 'schedule',
                    color: AppTheme.secondaryLight,
                    size: 5.w,
                  ),
                  SizedBox(width: 3.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Calendly Integration',
                          style: AppTheme.lightTheme.textTheme.bodyMedium
                              ?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Text(
                          'Generate booking link for others',
                          style:
                              AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                            color: AppTheme.textSecondaryLight,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: widget.calendlyIntegration,
                    onChanged: widget.onCalendlyToggle,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: widget.selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
                  primary: AppTheme.primaryLight,
                ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != widget.selectedDate) {
      widget.onDateChanged(picked);
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: widget.selectedTime,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
                  primary: AppTheme.primaryLight,
                ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != widget.selectedTime) {
      widget.onTimeChanged(picked);
    }
  }

  String _getCategoryIcon(String category) {
    switch (category) {
      case 'Business':
        return 'business';
      case 'Personal':
        return 'person';
      case 'Health':
        return 'favorite';
      case 'Relationships':
        return 'people';
      default:
        return 'category';
    }
  }

  Color _getCategoryColor(String category) {
    switch (category) {
      case 'Business':
        return AppTheme.primaryLight;
      case 'Personal':
        return AppTheme.accentLight;
      case 'Health':
        return AppTheme.successLight;
      case 'Relationships':
        return AppTheme.secondaryLight;
      default:
        return AppTheme.textSecondaryLight;
    }
  }
}
