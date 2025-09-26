import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/birth_data_input_widget.dart';
import './widgets/daily_luck_analysis_widget.dart';
import './widgets/element_strength_chart_widget.dart';
import './widgets/four_pillars_chart_widget.dart';
import './widgets/period_navigation_widget.dart';

class BaZiAnalysis extends StatefulWidget {
  const BaZiAnalysis({Key? key}) : super(key: key);

  @override
  State<BaZiAnalysis> createState() => _BaZiAnalysisState();
}

class _BaZiAnalysisState extends State<BaZiAnalysis>
    with TickerProviderStateMixin {
  late TabController _tabController;
  String _selectedPeriod = 'Daily';
  bool _hasUserData = false;
  Map<String, dynamic>? _userData;
  String? _selectedPillarDetail;

  // Mock BaZi data
  final Map<String, dynamic> _mockBaZiData = {
    'fourPillars': [
      {
        'type': 'Year',
        'heavenlyStem': {'symbol': '甲', 'element': 'Wood'},
        'earthlyBranch': {'symbol': '子', 'element': 'Water'},
      },
      {
        'type': 'Month',
        'heavenlyStem': {'symbol': '丙', 'element': 'Fire'},
        'earthlyBranch': {'symbol': '寅', 'element': 'Wood'},
      },
      {
        'type': 'Day',
        'heavenlyStem': {'symbol': '戊', 'element': 'Earth'},
        'earthlyBranch': {'symbol': '午', 'element': 'Fire'},
      },
      {
        'type': 'Hour',
        'heavenlyStem': {'symbol': '壬', 'element': 'Water'},
        'earthlyBranch': {'symbol': '申', 'element': 'Metal'},
      },
    ],
    'elementStrength': {
      'elements': [
        {'name': 'Wood', 'strength': 25},
        {'name': 'Fire', 'strength': 30},
        {'name': 'Earth', 'strength': 20},
        {'name': 'Metal', 'strength': 15},
        {'name': 'Water', 'strength': 10},
      ],
    },
    'dailyLuck': {
      'overallScore': 78,
      'wealthScore': 85,
      'healthScore': 72,
      'luckyColor': 'Red',
      'luckyDirection': 'South',
      'recommendations': [
        {
          'category': 'Business',
          'text':
              'Excellent day for signing contracts and making important business decisions. Fire energy supports leadership.',
        },
        {
          'category': 'Relationships',
          'text':
              'Good time for romantic encounters. Earth element brings stability to partnerships.',
        },
        {
          'category': 'Health',
          'text':
              'Focus on cardiovascular health. Avoid excessive stress and maintain work-life balance.',
        },
      ],
    },
  };

  final Map<String, dynamic> _pillarDetails = {
    'Year': {
      'title': 'Year Pillar - Ancestral Foundation',
      'description':
          'Represents your ancestral influence, early childhood (0-16 years), and inherited traits. The Year Pillar shows your family background and the foundation upon which your life is built.',
      'heavenlyStem': {
        'symbol': '甲',
        'element': 'Wood',
        'meaning':
            'Yang Wood represents growth, leadership, and pioneering spirit. Like a mighty tree, you have strong foundations and natural authority.',
      },
      'earthlyBranch': {
        'symbol': '子',
        'element': 'Water',
        'meaning':
            'Rat hour brings intelligence, adaptability, and resourcefulness. Water nourishes Wood, creating excellent growth potential.',
      },
    },
    'Month': {
      'title': 'Month Pillar - Career & Relationships',
      'description':
          'Governs your career path, relationships with peers, and middle age (17-32 years). This pillar reveals your professional aptitude and social connections.',
      'heavenlyStem': {
        'symbol': '丙',
        'element': 'Fire',
        'meaning':
            'Yang Fire represents passion, creativity, and charisma. You have natural leadership abilities and inspire others.',
      },
      'earthlyBranch': {
        'symbol': '寅',
        'element': 'Wood',
        'meaning':
            'Tiger brings courage, ambition, and independence. Wood feeds Fire, enhancing your creative and leadership potential.',
      },
    },
    'Day': {
      'title': 'Day Pillar - Core Self',
      'description':
          'Your true self, spouse relationship, and prime years (33-48). The Day Master is the most important pillar, representing your core personality and life approach.',
      'heavenlyStem': {
        'symbol': '戊',
        'element': 'Earth',
        'meaning':
            'Yang Earth represents stability, reliability, and nurturing nature. You are a natural provider and protector.',
      },
      'earthlyBranch': {
        'symbol': '午',
        'element': 'Fire',
        'meaning':
            'Horse brings energy, enthusiasm, and freedom-loving nature. Fire strengthens Earth, giving you warmth and magnetism.',
      },
    },
    'Hour': {
      'title': 'Hour Pillar - Legacy & Later Life',
      'description':
          'Represents your children, legacy, and later years (49+ years). This pillar shows what you will leave behind and your twilight years.',
      'heavenlyStem': {
        'symbol': '壬',
        'element': 'Water',
        'meaning':
            'Yang Water represents wisdom, intuition, and adaptability. Like a flowing river, you navigate life\'s challenges with grace.',
      },
      'earthlyBranch': {
        'symbol': '申',
        'element': 'Metal',
        'meaning':
            'Monkey brings intelligence, wit, and versatility. Metal generates Water, supporting your wisdom and analytical abilities.',
      },
    },
  };

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      appBar: _buildAppBar(),
      body: _hasUserData ? _buildAnalysisContent() : _buildInitialSetup(),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: Text(
        'BaZi Analysis',
        style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w600,
        ),
      ),
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: CustomIconWidget(
          iconName: 'arrow_back',
          color: AppTheme.lightTheme.colorScheme.onSurface,
          size: 24,
        ),
      ),
      actions: [
        if (_hasUserData) ...[
          IconButton(
            onPressed: _shareReport,
            icon: CustomIconWidget(
              iconName: 'share',
              color: AppTheme.lightTheme.colorScheme.onSurface,
              size: 24,
            ),
          ),
          PopupMenuButton<String>(
            onSelected: _handleMenuAction,
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'reset',
                child: Row(
                  children: [
                    Icon(Icons.refresh),
                    SizedBox(width: 8),
                    Text('New Analysis'),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: 'settings',
                child: Row(
                  children: [
                    Icon(Icons.settings),
                    SizedBox(width: 8),
                    Text('Settings'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildInitialSetup() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        children: [
          SizedBox(height: 2.h),

          // Welcome Section
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(6.w),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppTheme.lightTheme.colorScheme.primary
                      .withValues(alpha: 0.1),
                  AppTheme.lightTheme.colorScheme.secondary
                      .withValues(alpha: 0.1),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                CustomIconWidget(
                  iconName: 'auto_awesome',
                  color: AppTheme.lightTheme.colorScheme.primary,
                  size: 48,
                ),
                SizedBox(height: 2.h),
                Text(
                  'Discover Your BaZi',
                  style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 1.h),
                Text(
                  'Unlock the secrets of your Four Pillars of Destiny with traditional Chinese metaphysical analysis',
                  style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                    color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                    height: 1.4,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          SizedBox(height: 4.h),

          // Birth Data Input
          BirthDataInputWidget(
            onDataSubmitted: _processBirthData,
          ),

          SizedBox(height: 3.h),

          // Features Preview
          _buildFeaturesPreview(),
        ],
      ),
    );
  }

  Widget _buildFeaturesPreview() {
    final features = [
      {
        'icon': 'view_column',
        'title': 'Four Pillars Chart',
        'description':
            'Detailed analysis of Year, Month, Day, and Hour pillars',
      },
      {
        'icon': 'donut_small',
        'title': 'Element Balance',
        'description': 'Visual representation of Five Elements strength',
      },
      {
        'icon': 'star',
        'title': 'Daily Insights',
        'description': 'Personalized luck analysis and recommendations',
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'What You\'ll Discover',
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 2.h),
        ...features.map((feature) {
          return Container(
            margin: EdgeInsets.only(bottom: 2.h),
            padding: EdgeInsets.all(4.w),
            decoration: BoxDecoration(
              color: AppTheme.lightTheme.colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppTheme.lightTheme.colorScheme.outline
                    .withValues(alpha: 0.2),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: EdgeInsets.all(3.w),
                  decoration: BoxDecoration(
                    color: AppTheme.lightTheme.colorScheme.primary
                        .withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: CustomIconWidget(
                    iconName: feature['icon'] as String,
                    color: AppTheme.lightTheme.colorScheme.primary,
                    size: 24,
                  ),
                ),
                SizedBox(width: 4.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        feature['title'] as String,
                        style:
                            AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 0.5.h),
                      Text(
                        feature['description'] as String,
                        style:
                            AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                          color:
                              AppTheme.lightTheme.colorScheme.onSurfaceVariant,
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
      ],
    );
  }

  Widget _buildAnalysisContent() {
    return Column(
      children: [
        // Period Navigation
        PeriodNavigationWidget(
          selectedPeriod: _selectedPeriod,
          onPeriodChanged: (period) {
            setState(() => _selectedPeriod = period);
          },
        ),

        // Tab Bar
        Container(
          margin: EdgeInsets.symmetric(horizontal: 4.w),
          decoration: BoxDecoration(
            color: AppTheme.lightTheme.colorScheme.surface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: 'Pillars'),
              Tab(text: 'Elements'),
              Tab(text: 'Insights'),
            ],
          ),
        ),

        // Tab Content
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildPillarsTab(),
              _buildElementsTab(),
              _buildInsightsTab(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPillarsTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Four Pillars of Destiny',
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Tap on any pillar to explore detailed meanings',
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: 3.h),

          // Four Pillars Chart
          FourPillarsChartWidget(
            baZiData: _mockBaZiData,
            onPillarTap: (pillarType) {
              setState(() => _selectedPillarDetail = pillarType);
              _showPillarDetails(pillarType);
            },
          ),

          SizedBox(height: 3.h),

          // User Info Card
          if (_userData != null) _buildUserInfoCard(),
        ],
      ),
    );
  }

  Widget _buildElementsTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Five Elements Analysis',
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Understanding your elemental balance for optimal life harmony',
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: 3.h),

          // Element Strength Chart
          ElementStrengthChartWidget(
            elementData: _mockBaZiData['elementStrength'],
          ),

          SizedBox(height: 3.h),

          // Element Interactions
          _buildElementInteractions(),
        ],
      ),
    );
  }

  Widget _buildInsightsTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$_selectedPeriod Analysis',
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 1.h),
          Text(
            'Personalized insights based on your BaZi configuration',
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            ),
          ),
          SizedBox(height: 3.h),

          // Daily Luck Analysis
          DailyLuckAnalysisWidget(
            dailyLuck: _mockBaZiData['dailyLuck'],
          ),

          SizedBox(height: 3.h),

          // Compatibility Section
          _buildCompatibilitySection(),
        ],
      ),
    );
  }

  Widget _buildUserInfoCard() {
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
                iconName: 'person',
                color: AppTheme.lightTheme.colorScheme.primary,
                size: 20,
              ),
              SizedBox(width: 2.w),
              Text(
                'Birth Information',
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Row(
            children: [
              Expanded(
                child: _buildInfoItem('Name', _userData!['name'] as String),
              ),
              Expanded(
                child: _buildInfoItem('Gender', _userData!['gender'] as String),
              ),
            ],
          ),
          SizedBox(height: 1.h),
          Row(
            children: [
              Expanded(
                child: _buildInfoItem(
                  'Date',
                  '${(_userData!['birthDate'] as DateTime).day}/${(_userData!['birthDate'] as DateTime).month}/${(_userData!['birthDate'] as DateTime).year}',
                ),
              ),
              Expanded(
                child: _buildInfoItem(
                  'Time',
                  '${(_userData!['birthTime'] as TimeOfDay).hour.toString().padLeft(2, '0')}:${(_userData!['birthTime'] as TimeOfDay).minute.toString().padLeft(2, '0')}',
                ),
              ),
            ],
          ),
          SizedBox(height: 1.h),
          _buildInfoItem('Location', _userData!['location'] as String),
        ],
      ),
    );
  }

  Widget _buildInfoItem(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
            color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
          ),
        ),
        SizedBox(height: 0.5.h),
        Text(
          value,
          style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildElementInteractions() {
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
          Text(
            'Element Interactions',
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            'Your dominant Fire element brings passion and creativity, while Earth provides stability. The Wood element supports your Fire energy, creating excellent potential for leadership roles.',
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              height: 1.4,
            ),
          ),
          SizedBox(height: 2.h),
          Row(
            children: [
              _buildElementCycle('Wood → Fire', 'Productive'),
              SizedBox(width: 4.w),
              _buildElementCycle('Fire → Earth', 'Supportive'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildElementCycle(String cycle, String type) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(3.w),
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color:
                AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.3),
          ),
        ),
        child: Column(
          children: [
            Text(
              cycle,
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 0.5.h),
            Text(
              type,
              style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                color: AppTheme.lightTheme.colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompatibilitySection() {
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
                iconName: 'people',
                color: AppTheme.lightTheme.colorScheme.secondary,
                size: 20,
              ),
              SizedBox(width: 2.w),
              Text(
                'Compatibility Insights',
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Text(
            'Based on your BaZi configuration, you are most compatible with:',
            style: AppTheme.lightTheme.textTheme.bodyMedium,
          ),
          SizedBox(height: 1.h),
          _buildCompatibilityItem('Water Signs',
              'Excellent balance and mutual support', 0xFF2196F3),
          _buildCompatibilityItem(
              'Wood Signs', 'Natural harmony and growth together', 0xFF4CAF50),
          _buildCompatibilityItem(
              'Earth Signs', 'Stable and nurturing relationships', 0xFF795548),
        ],
      ),
    );
  }

  Widget _buildCompatibilityItem(
      String sign, String description, int colorValue) {
    return Container(
      margin: EdgeInsets.only(bottom: 1.h),
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: Color(colorValue).withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Color(colorValue).withValues(alpha: 0.3),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 3.w,
            height: 3.w,
            decoration: BoxDecoration(
              color: Color(colorValue),
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  sign,
                  style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Color(colorValue),
                  ),
                ),
                Text(
                  description,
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
  }

  void _processBirthData(Map<String, dynamic> birthData) {
    setState(() {
      _userData = birthData;
      _hasUserData = true;
    });

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('BaZi analysis generated for ${birthData['name']}'),
        backgroundColor: AppTheme.lightTheme.colorScheme.primary,
      ),
    );
  }

  void _showPillarDetails(String pillarType) {
    final details = _pillarDetails[pillarType];
    if (details == null) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: 80.h,
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          children: [
            // Handle
            Container(
              margin: EdgeInsets.only(top: 1.h),
              width: 10.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.outline
                    .withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(6.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      details['title'] as String,
                      style:
                          AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 2.h),

                    Text(
                      details['description'] as String,
                      style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                        height: 1.5,
                      ),
                    ),
                    SizedBox(height: 3.h),

                    // Heavenly Stem Details
                    _buildPillarDetailSection(
                      'Heavenly Stem',
                      details['heavenlyStem'] as Map<String, dynamic>,
                    ),
                    SizedBox(height: 2.h),

                    // Earthly Branch Details
                    _buildPillarDetailSection(
                      'Earthly Branch',
                      details['earthlyBranch'] as Map<String, dynamic>,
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

  Widget _buildPillarDetailSection(String title, Map<String, dynamic> details) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                details['symbol'] as String,
                style: AppTheme.lightTheme.textTheme.headlineMedium?.copyWith(
                  color: _getElementColor(details['element'] as String),
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 3.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    details['element'] as String,
                    style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                      color: _getElementColor(details['element'] as String),
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Text(
            details['meaning'] as String,
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              height: 1.4,
            ),
          ),
        ],
      ),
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
        return AppTheme.lightTheme.colorScheme.onSurface;
    }
  }

  void _shareReport() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('BaZi report shared successfully'),
        backgroundColor: AppTheme.lightTheme.colorScheme.primary,
      ),
    );
  }

  void _handleMenuAction(String action) {
    switch (action) {
      case 'reset':
        setState(() {
          _hasUserData = false;
          _userData = null;
          _selectedPillarDetail = null;
        });
        break;
      case 'settings':
        Navigator.pushNamed(context, '/settings-profile');
        break;
    }
  }
}
