import 'package:flutter/material.dart';

import '../../../core/app_export.dart';

class BirthDataInputWidget extends StatefulWidget {
  final Function(Map<String, dynamic>) onDataChanged;

  const BirthDataInputWidget({
    Key? key,
    required this.onDataChanged,
  }) : super(key: key);

  @override
  State<BirthDataInputWidget> createState() => _BirthDataInputWidgetState();
}

class _BirthDataInputWidgetState extends State<BirthDataInputWidget> {
  final TextEditingController _nameController = TextEditingController();
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;
  String? _selectedGender;
  String? _selectedLocation;

  final List<String> _genderOptions = ['Male', 'Female'];
  final List<String> _locationOptions = [
    'Singapore',
    'Kuala Lumpur, Malaysia',
    'Hong Kong',
    'Beijing, China',
    'Taipei, Taiwan',
    'Bangkok, Thailand',
    'Jakarta, Indonesia',
    'Manila, Philippines',
    'Other'
  ];

  @override
  void initState() {
    super.initState();
    _nameController.addListener(_updateData);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _updateData() {
    final data = {
      'name': _nameController.text,
      'birthDate': _selectedDate?.toIso8601String(),
      'birthTime': _selectedTime != null
          ? '${_selectedTime!.hour.toString().padLeft(2, '0')}:${_selectedTime!.minute.toString().padLeft(2, '0')}'
          : null,
      'gender': _selectedGender,
      'location': _selectedLocation,
    };
    widget.onDataChanged(data);
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      padding: EdgeInsets.all(screenWidth * 0.04),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color:
                AppTheme.lightTheme.colorScheme.shadow.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            children: [
              CustomIconWidget(
                iconName: 'person_outline',
                color: AppTheme.lightTheme.colorScheme.primary,
                size: 24,
              ),
              SizedBox(width: screenWidth * 0.02),
              Text(
                'Personal Information',
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),

          SizedBox(height: screenHeight * 0.03),

          // Name Input
          _buildInputField(
            label: 'Full Name',
            child: TextField(
              controller: _nameController,
              decoration: InputDecoration(
                hintText: 'Enter your full name',
                prefixIcon: Icon(
                  Icons.person,
                  color: AppTheme.lightTheme.colorScheme.primary,
                ),
              ),
            ),
            screenHeight: screenHeight,
          ),

          SizedBox(height: screenHeight * 0.02),

          // Birth Date
          _buildInputField(
            label: 'Birth Date',
            child: GestureDetector(
              onTap: _selectDate,
              child: Container(
                padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.04,
                    vertical: screenHeight * 0.02),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppTheme.lightTheme.colorScheme.outline
                        .withValues(alpha: 0.5),
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'calendar_today',
                      color: AppTheme.lightTheme.colorScheme.primary,
                      size: 20,
                    ),
                    SizedBox(width: screenWidth * 0.03),
                    Text(
                      _selectedDate != null
                          ? '${_selectedDate!.day}/${_selectedDate!.month}/${_selectedDate!.year}'
                          : 'Select birth date',
                      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                        color: _selectedDate != null
                            ? AppTheme.lightTheme.colorScheme.onSurface
                            : AppTheme.lightTheme.colorScheme.onSurface
                                .withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            screenHeight: screenHeight,
          ),

          SizedBox(height: screenHeight * 0.02),

          // Birth Time
          _buildInputField(
            label: 'Birth Time',
            child: GestureDetector(
              onTap: _selectTime,
              child: Container(
                padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.04,
                    vertical: screenHeight * 0.02),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: AppTheme.lightTheme.colorScheme.outline
                        .withValues(alpha: 0.5),
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'access_time',
                      color: AppTheme.lightTheme.colorScheme.primary,
                      size: 20,
                    ),
                    SizedBox(width: screenWidth * 0.03),
                    Text(
                      _selectedTime != null
                          ? '${_selectedTime!.hour.toString().padLeft(2, '0')}:${_selectedTime!.minute.toString().padLeft(2, '0')}'
                          : 'Select birth time',
                      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                        color: _selectedTime != null
                            ? AppTheme.lightTheme.colorScheme.onSurface
                            : AppTheme.lightTheme.colorScheme.onSurface
                                .withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            screenHeight: screenHeight,
          ),

          SizedBox(height: screenHeight * 0.02),

          // Gender Selection
          _buildInputField(
            label: 'Gender',
            child: DropdownButtonFormField<String>(
              value: _selectedGender,
              decoration: InputDecoration(
                prefixIcon: Icon(
                  Icons.wc,
                  color: AppTheme.lightTheme.colorScheme.primary,
                ),
              ),
              hint: const Text('Select gender'),
              items: _genderOptions.map((gender) {
                return DropdownMenuItem(
                  value: gender,
                  child: Text(gender),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedGender = value;
                });
                _updateData();
              },
            ),
            screenHeight: screenHeight,
          ),

          SizedBox(height: screenHeight * 0.02),

          // Location Selection
          _buildInputField(
            label: 'Birth Location',
            child: DropdownButtonFormField<String>(
              value: _selectedLocation,
              decoration: InputDecoration(
                prefixIcon: Icon(
                  Icons.location_on,
                  color: AppTheme.lightTheme.colorScheme.primary,
                ),
              ),
              hint: const Text('Select birth location'),
              items: _locationOptions.map((location) {
                return DropdownMenuItem(
                  value: location,
                  child: Text(location),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedLocation = value;
                });
                _updateData();
              },
            ),
            screenHeight: screenHeight,
          ),

          SizedBox(height: screenHeight * 0.03),

          // Privacy Notice
          Container(
            padding: EdgeInsets.all(screenWidth * 0.03),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.secondary
                  .withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: AppTheme.lightTheme.colorScheme.secondary
                    .withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomIconWidget(
                  iconName: 'security',
                  color: AppTheme.lightTheme.colorScheme.secondary,
                  size: 20,
                ),
                SizedBox(width: screenWidth * 0.02),
                Expanded(
                  child: Text(
                    'Your personal information is stored securely on your device and used only for personalized Tong Shu recommendations.',
                    style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                      color: AppTheme.lightTheme.colorScheme.secondary,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInputField(
      {required String label,
      required Widget child,
      required double screenHeight}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onSurface,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: screenHeight * 0.01),
        child,
      ],
    );
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ??
          DateTime.now().subtract(const Duration(days: 365 * 25)),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
                  primary: AppTheme.lightTheme.colorScheme.primary,
                ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
      _updateData();
    }
  }

  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? const TimeOfDay(hour: 12, minute: 0),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
                  primary: AppTheme.lightTheme.colorScheme.primary,
                ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
      _updateData();
    }
  }
}
