import 'dart:convert';
import 'dart:io' if (dart.library.io) 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sizer/sizer.dart';
import 'package:universal_html/html.dart' as html;

import '../../core/app_export.dart';
import './widgets/journal_calendar_view.dart';
import './widgets/journal_entry_card.dart';
import './widgets/journal_entry_detail.dart';
import './widgets/journal_entry_editor.dart';
import './widgets/journal_search_bar.dart';

class PersonalJournal extends StatefulWidget {
  const PersonalJournal({Key? key}) : super(key: key);

  @override
  State<PersonalJournal> createState() => _PersonalJournalState();
}

class _PersonalJournalState extends State<PersonalJournal>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final ScrollController _scrollController = ScrollController();

  List<Map<String, dynamic>> _allEntries = [];
  List<Map<String, dynamic>> _filteredEntries = [];
  bool _isLoading = false;
  bool _isCalendarView = false;
  DateTime _selectedDate = DateTime.now();
  String _searchQuery = '';
  DateTimeRange? _dateRangeFilter;
  String? _moodFilter;

  // Mock journal entries data
  final List<Map<String, dynamic>> _mockEntries = [
    {
      "id": 1,
      "title": "Morning Reflections",
      "content":
          "Today started with a beautiful sunrise meditation. The energy feels particularly strong today, and I can sense the wood element's influence encouraging growth and new beginnings. I've been thinking about the upcoming business presentation and how the timing aligns perfectly with the auspicious activities suggested in today's Tong Shu reading. The lunar calendar indicates this is an excellent day for communication and creative endeavors.",
      "mood": "Peaceful",
      "element": "Wood",
      "date": DateTime.now().subtract(const Duration(days: 1)),
      "lunarDate": "15th Day, 8th Month",
      "photos": [
        "https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=500&h=500&fit=crop",
        "https://images.pexels.com/photos/1029604/pexels-photo-1029604.jpeg?w=500&h=500&fit=crop"
      ],
      "createdAt": DateTime.now().subtract(const Duration(days: 1)),
      "updatedAt": DateTime.now().subtract(const Duration(days: 1)),
    },
    {
      "id": 2,
      "title": "Gratitude Practice",
      "content":
          "Spent the evening practicing gratitude meditation. The fire element's energy today has been intense but transformative. I'm grateful for the challenges that pushed me to grow stronger. The Tong Shu advised focusing on relationships today, and indeed, I had meaningful conversations with family members that brought us closer together. The lunar influence seems to enhance emotional connections.",
      "mood": "Grateful",
      "element": "Fire",
      "date": DateTime.now().subtract(const Duration(days: 3)),
      "lunarDate": "13th Day, 8th Month",
      "photos": [
        "https://images.pixabay.com/photo/2017/08/06/12/06/people-2591874_1280.jpg?w=500&h=500&fit=crop"
      ],
      "createdAt": DateTime.now().subtract(const Duration(days: 3)),
      "updatedAt": DateTime.now().subtract(const Duration(days: 3)),
    },
    {
      "id": 3,
      "title": "Creative Breakthrough",
      "content":
          "Had an amazing creative breakthrough while working on my art project! The metal element's precision and clarity really helped me focus on the details. According to today's Tong Shu reading, it was an auspicious day for artistic pursuits and craftsmanship. I can feel the cosmic energy supporting my creative endeavors. The lunar phase is perfect for manifesting artistic visions into reality.",
      "mood": "Inspired",
      "element": "Metal",
      "date": DateTime.now().subtract(const Duration(days: 5)),
      "lunarDate": "11th Day, 8th Month",
      "photos": [],
      "createdAt": DateTime.now().subtract(const Duration(days: 5)),
      "updatedAt": DateTime.now().subtract(const Duration(days: 5)),
    },
    {
      "id": 4,
      "title": "Peaceful Evening",
      "content":
          "Tonight was all about finding inner peace and balance. The earth element's grounding energy helped me feel more centered and stable. I practiced some feng shui adjustments in my living space based on today's flying star analysis. The Tong Shu recommended focusing on home and family matters, which aligned perfectly with my intention to create a more harmonious living environment.",
      "mood": "Calm",
      "element": "Earth",
      "date": DateTime.now().subtract(const Duration(days: 7)),
      "lunarDate": "9th Day, 8th Month",
      "photos": [
        "https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500&h=500&fit=crop",
        "https://images.pexels.com/photos/1571460/pexels-photo-1571460.jpeg?w=500&h=500&fit=crop",
        "https://images.pixabay.com/photo/2016/11/29/05/45/astronomy-1867616_1280.jpg?w=500&h=500&fit=crop"
      ],
      "createdAt": DateTime.now().subtract(const Duration(days: 7)),
      "updatedAt": DateTime.now().subtract(const Duration(days: 7)),
    },
    {
      "id": 5,
      "title": "Flow State Achievement",
      "content":
          "Experienced an incredible flow state during my work session today. The water element's influence brought fluidity and intuition to my problem-solving approach. I consulted the Tong Shu before starting my project, and it advised that today was excellent for intellectual pursuits and strategic planning. The lunar energy supported deep thinking and emotional intelligence in decision-making.",
      "mood": "Energetic",
      "element": "Water",
      "date": DateTime.now().subtract(const Duration(days: 10)),
      "lunarDate": "6th Day, 8th Month",
      "photos": [],
      "createdAt": DateTime.now().subtract(const Duration(days: 10)),
      "updatedAt": DateTime.now().subtract(const Duration(days: 10)),
    },
    {
      "id": 6,
      "title": "Joyful Celebration",
      "content":
          "Celebrated a wonderful milestone today with friends and family. The fire element's vibrant energy made everything feel more alive and exciting. The Tong Shu indicated this was an auspicious day for celebrations and social gatherings. I'm amazed at how the ancient wisdom continues to guide us toward the most harmonious timing for life's important moments.",
      "mood": "Joyful",
      "element": "Fire",
      "date": DateTime.now().subtract(const Duration(days: 14)),
      "lunarDate": "2nd Day, 8th Month",
      "photos": [
        "https://images.pexels.com/photos/1190298/pexels-photo-1190298.jpeg?w=500&h=500&fit=crop"
      ],
      "createdAt": DateTime.now().subtract(const Duration(days: 14)),
      "updatedAt": DateTime.now().subtract(const Duration(days: 14)),
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _initializeEntries();
    _setupScrollListener();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _initializeEntries() {
    setState(() {
      _allEntries = List.from(_mockEntries);
      _filteredEntries = List.from(_allEntries);
    });
  }

  void _setupScrollListener() {
    _scrollController.addListener(() {
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        _loadMoreEntries();
      }
    });
  }

  void _loadMoreEntries() {
    // Simulate loading more entries
    if (!_isLoading && _allEntries.length < 20) {
      setState(() {
        _isLoading = true;
      });

      // Simulate network delay
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) {
          setState(() {
            // Add more mock entries
            _allEntries.addAll(_generateMoreEntries());
            _applyFilters();
            _isLoading = false;
          });
        }
      });
    }
  }

  List<Map<String, dynamic>> _generateMoreEntries() {
    final List<String> elements = ['Wood', 'Fire', 'Earth', 'Metal', 'Water'];
    final List<String> moods = [
      'Joyful',
      'Peaceful',
      'Grateful',
      'Reflective',
      'Energetic',
      'Calm',
      'Inspired',
      'Content'
    ];
    final List<String> titles = [
      'Daily Reflection',
      'Morning Thoughts',
      'Evening Contemplation',
      'Mindful Moment',
      'Inner Journey',
      'Peaceful Interlude',
      'Creative Flow',
      'Spiritual Insight'
    ];

    return List.generate(5, (index) {
      final randomDate =
          DateTime.now().subtract(Duration(days: 15 + index * 2));
      return {
        "id": _allEntries.length + index + 1,
        "title": titles[index % titles.length],
        "content":
            "Another meaningful journal entry reflecting on the day's experiences and the wisdom of traditional Chinese metaphysics. The ${elements[index % elements.length].toLowerCase()} element's influence has been particularly noticeable today.",
        "mood": moods[index % moods.length],
        "element": elements[index % elements.length],
        "date": randomDate,
        "lunarDate": "${15 - index}th Day, 7th Month",
        "photos": index % 3 == 0
            ? [
                "https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=500&h=500&fit=crop"
              ]
            : [],
        "createdAt": randomDate,
        "updatedAt": randomDate,
      };
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Personal Journal'),
        leading: IconButton(
          icon: CustomIconWidget(
            iconName: 'menu',
            color: AppTheme.lightTheme.colorScheme.onSurface,
            size: 24,
          ),
          onPressed: () => Scaffold.of(context).openDrawer(),
        ),
        actions: [
          IconButton(
            icon: CustomIconWidget(
              iconName: _isCalendarView ? 'view_list' : 'calendar_month',
              color: AppTheme.lightTheme.colorScheme.primary,
              size: 24,
            ),
            onPressed: () {
              setState(() {
                _isCalendarView = !_isCalendarView;
              });
            },
          ),
          PopupMenuButton<String>(
            onSelected: _handleMenuAction,
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'export',
                child: Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'download',
                      color: AppTheme.lightTheme.colorScheme.onSurface,
                      size: 20,
                    ),
                    SizedBox(width: 3.w),
                    Text('Export Journal'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'backup',
                child: Row(
                  children: [
                    CustomIconWidget(
                      iconName: 'backup',
                      color: AppTheme.lightTheme.colorScheme.onSurface,
                      size: 20,
                    ),
                    SizedBox(width: 3.w),
                    Text('Backup Data'),
                  ],
                ),
              ),
            ],
          ),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Journal'),
            Tab(text: 'Analytics'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildJournalTab(),
          _buildAnalyticsTab(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _createNewEntry,
        child: CustomIconWidget(
          iconName: 'add',
          color: Colors.white,
          size: 24,
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildJournalTab() {
    return RefreshIndicator(
      onRefresh: _refreshEntries,
      child: Column(
        children: [
          // Search and Filter Bar
          JournalSearchBar(
            onSearchChanged: _onSearchChanged,
            onDateRangeChanged: _onDateRangeChanged,
            onMoodFilterChanged: _onMoodFilterChanged,
            onClearFilters: _clearFilters,
          ),

          // Calendar or List View
          Expanded(
            child: _isCalendarView ? _buildCalendarView() : _buildListView(),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarView() {
    return Column(
      children: [
        JournalCalendarView(
          entries: _filteredEntries,
          onDateSelected: _onDateSelected,
          selectedDate: _selectedDate,
        ),
        SizedBox(height: 2.h),
        Expanded(
          child: _buildSelectedDateEntries(),
        ),
      ],
    );
  }

  Widget _buildSelectedDateEntries() {
    final selectedDateEntries = _filteredEntries.where((entry) {
      final entryDate = entry['date'] as DateTime;
      return entryDate.year == _selectedDate.year &&
          entryDate.month == _selectedDate.month &&
          entryDate.day == _selectedDate.day;
    }).toList();

    if (selectedDateEntries.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomIconWidget(
              iconName: 'event_note',
              color: Colors.grey[400]!,
              size: 48,
            ),
            SizedBox(height: 2.h),
            Text(
              'No entries for this date',
              style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 1.h),
            TextButton(
              onPressed: _createNewEntry,
              child: Text('Create Entry'),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: selectedDateEntries.length,
      itemBuilder: (context, index) {
        return JournalEntryCard(
          entry: selectedDateEntries[index],
          onTap: () => _viewEntryDetail(selectedDateEntries[index]),
          onEdit: () => _editEntry(selectedDateEntries[index]),
          onShare: () => _shareEntry(selectedDateEntries[index]),
          onAddPhoto: () => _addPhotoToEntry(selectedDateEntries[index]),
          onDelete: () => _deleteEntry(selectedDateEntries[index]),
        );
      },
    );
  }

  Widget _buildListView() {
    if (_filteredEntries.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomIconWidget(
              iconName: 'book',
              color: Colors.grey[400]!,
              size: 64,
            ),
            SizedBox(height: 3.h),
            Text(
              'No journal entries yet',
              style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            SizedBox(height: 1.h),
            Text(
              'Start your journey by creating your first entry',
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: Colors.grey[500],
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 3.h),
            ElevatedButton(
              onPressed: _createNewEntry,
              child: Text('Create First Entry'),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      itemCount: _filteredEntries.length + (_isLoading ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == _filteredEntries.length) {
          return Container(
            padding: EdgeInsets.all(4.w),
            child: const Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        return JournalEntryCard(
          entry: _filteredEntries[index],
          onTap: () => _viewEntryDetail(_filteredEntries[index]),
          onEdit: () => _editEntry(_filteredEntries[index]),
          onShare: () => _shareEntry(_filteredEntries[index]),
          onAddPhoto: () => _addPhotoToEntry(_filteredEntries[index]),
          onDelete: () => _deleteEntry(_filteredEntries[index]),
        );
      },
    );
  }

  Widget _buildAnalyticsTab() {
    return SingleChildScrollView(
      padding: EdgeInsets.all(4.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Journal Analytics',
            style: AppTheme.lightTheme.textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 3.h),

          // Mood Distribution
          _buildMoodAnalytics(),
          SizedBox(height: 3.h),

          // Element Analysis
          _buildElementAnalytics(),
          SizedBox(height: 3.h),

          // Writing Frequency
          _buildFrequencyAnalytics(),
        ],
      ),
    );
  }

  Widget _buildMoodAnalytics() {
    final moodCounts = <String, int>{};
    for (final entry in _allEntries) {
      final mood = entry['mood'] as String;
      moodCounts[mood] = (moodCounts[mood] ?? 0) + 1;
    }

    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Mood Distribution',
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),
          ...moodCounts.entries.map((entry) {
            final percentage = (entry.value / _allEntries.length * 100).round();
            return Padding(
              padding: EdgeInsets.symmetric(vertical: 0.5.h),
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Text(entry.key),
                  ),
                  Expanded(
                    flex: 5,
                    child: LinearProgressIndicator(
                      value: entry.value / _allEntries.length,
                      backgroundColor: Colors.grey[300],
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppTheme.lightTheme.colorScheme.primary,
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Text(
                      '$percentage%',
                      textAlign: TextAlign.end,
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildElementAnalytics() {
    final elementCounts = <String, int>{};
    for (final entry in _allEntries) {
      final element = entry['element'] as String;
      elementCounts[element] = (elementCounts[element] ?? 0) + 1;
    }

    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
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
          Wrap(
            spacing: 2.w,
            runSpacing: 1.h,
            children: elementCounts.entries.map((entry) {
              return Container(
                padding: EdgeInsets.symmetric(horizontal: 3.w, vertical: 1.h),
                decoration: BoxDecoration(
                  color: _getElementColor(entry.key).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: _getElementColor(entry.key),
                  ),
                ),
                child: Text(
                  '${entry.key}: ${entry.value}',
                  style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                    color: _getElementColor(entry.key),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildFrequencyAnalytics() {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Writing Statistics',
            style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),
          Row(
            children: [
              Expanded(
                child: _buildStatCard('Total Entries', '${_allEntries.length}'),
              ),
              SizedBox(width: 2.w),
              Expanded(
                child: _buildStatCard('This Month', '${_getThisMonthCount()}'),
              ),
            ],
          ),
          SizedBox(height: 2.h),
          Row(
            children: [
              Expanded(
                child: _buildStatCard('Avg per Week',
                    '${_getAveragePerWeek().toStringAsFixed(1)}'),
              ),
              SizedBox(width: 2.w),
              Expanded(
                child: _buildStatCard(
                    'Longest Streak', '${_getLongestStreak()} days'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value) {
    return Container(
      padding: EdgeInsets.all(3.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: AppTheme.lightTheme.colorScheme.primary,
            ),
          ),
          SizedBox(height: 0.5.h),
          Text(
            title,
            style: AppTheme.lightTheme.textTheme.bodySmall,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      currentIndex: 2, // Journal tab is active
      onTap: (index) {
        switch (index) {
          case 0:
            Navigator.pushReplacementNamed(context, '/today-dashboard');
            break;
          case 1:
            Navigator.pushReplacementNamed(context, '/tong-shu-calendar');
            break;
          case 2:
            // Current screen - do nothing
            break;
          case 3:
            Navigator.pushReplacementNamed(context, '/ba-zi-analysis');
            break;
          case 4:
            Navigator.pushReplacementNamed(context, '/settings-profile');
            break;
        }
      },
      items: [
        BottomNavigationBarItem(
          icon: CustomIconWidget(
            iconName: 'dashboard',
            color: Colors.grey[600]!,
            size: 24,
          ),
          label: 'Dashboard',
        ),
        BottomNavigationBarItem(
          icon: CustomIconWidget(
            iconName: 'calendar_today',
            color: Colors.grey[600]!,
            size: 24,
          ),
          label: 'Calendar',
        ),
        BottomNavigationBarItem(
          icon: CustomIconWidget(
            iconName: 'book',
            color: AppTheme.lightTheme.colorScheme.primary,
            size: 24,
          ),
          label: 'Journal',
        ),
        BottomNavigationBarItem(
          icon: CustomIconWidget(
            iconName: 'psychology',
            color: Colors.grey[600]!,
            size: 24,
          ),
          label: 'BaZi',
        ),
        BottomNavigationBarItem(
          icon: CustomIconWidget(
            iconName: 'settings',
            color: Colors.grey[600]!,
            size: 24,
          ),
          label: 'Settings',
        ),
      ],
    );
  }

  // Event Handlers
  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
    });
    _applyFilters();
  }

  void _onDateRangeChanged(DateTimeRange? dateRange) {
    setState(() {
      _dateRangeFilter = dateRange;
    });
    _applyFilters();
  }

  void _onMoodFilterChanged(String? mood) {
    setState(() {
      _moodFilter = mood;
    });
    _applyFilters();
  }

  void _clearFilters() {
    setState(() {
      _searchQuery = '';
      _dateRangeFilter = null;
      _moodFilter = null;
    });
    _applyFilters();
  }

  void _onDateSelected(DateTime date) {
    setState(() {
      _selectedDate = date;
    });
  }

  void _applyFilters() {
    setState(() {
      _filteredEntries = _allEntries.where((entry) {
        // Search filter
        if (_searchQuery.isNotEmpty) {
          final content = (entry['content'] as String).toLowerCase();
          final title = (entry['title'] as String? ?? '').toLowerCase();
          if (!content.contains(_searchQuery.toLowerCase()) &&
              !title.contains(_searchQuery.toLowerCase())) {
            return false;
          }
        }

        // Date range filter
        if (_dateRangeFilter != null) {
          final entryDate = entry['date'] as DateTime;
          if (entryDate.isBefore(_dateRangeFilter!.start) ||
              entryDate.isAfter(_dateRangeFilter!.end)) {
            return false;
          }
        }

        // Mood filter
        if (_moodFilter != null && entry['mood'] != _moodFilter) {
          return false;
        }

        return true;
      }).toList();

      // Sort by date (newest first)
      _filteredEntries.sort((a, b) {
        final dateA = a['date'] as DateTime;
        final dateB = b['date'] as DateTime;
        return dateB.compareTo(dateA);
      });
    });
  }

  Future<void> _refreshEntries() async {
    // Simulate refresh delay
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _allEntries = List.from(_mockEntries);
      _applyFilters();
    });
  }

  void _createNewEntry() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => JournalEntryEditor(
          onSave: _saveEntry,
          onCancel: () => Navigator.pop(context),
        ),
      ),
    );
  }

  void _editEntry(Map<String, dynamic> entry) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => JournalEntryEditor(
          existingEntry: entry,
          onSave: _saveEntry,
          onCancel: () => Navigator.pop(context),
        ),
      ),
    );
  }

  void _viewEntryDetail(Map<String, dynamic> entry) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => JournalEntryDetail(
          entry: entry,
          onEdit: () {
            Navigator.pop(context);
            _editEntry(entry);
          },
          onDelete: () {
            Navigator.pop(context);
            _deleteEntry(entry);
          },
          onShare: () => _shareEntry(entry),
          onClose: () => Navigator.pop(context),
        ),
      ),
    );
  }

  void _saveEntry(Map<String, dynamic> entry) {
    setState(() {
      final existingIndex =
          _allEntries.indexWhere((e) => e['id'] == entry['id']);
      if (existingIndex != -1) {
        _allEntries[existingIndex] = entry;
      } else {
        _allEntries.insert(0, entry);
      }
      _applyFilters();
    });

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Journal entry saved successfully'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _deleteEntry(Map<String, dynamic> entry) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Delete Entry'),
        content: Text(
            'Are you sure you want to delete this journal entry? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _allEntries.removeWhere((e) => e['id'] == entry['id']);
                _applyFilters();
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Journal entry deleted'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            style: TextButton.styleFrom(
              foregroundColor: AppTheme.lightTheme.colorScheme.error,
            ),
            child: Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _shareEntry(Map<String, dynamic> entry) {
    final content = '''
${entry['title'] ?? 'Journal Entry'}

Date: ${_formatDate(entry['date'] as DateTime)}
Mood: ${entry['mood']}
Element: ${entry['element']}

${entry['content']}

---
Shared from Tong Shu Planner
''';

    if (kIsWeb) {
      // Web sharing using clipboard
      Clipboard.setData(ClipboardData(text: content));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Entry copied to clipboard'),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      // Mobile sharing would use share_plus package
      Clipboard.setData(ClipboardData(text: content));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Entry copied to clipboard'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  void _addPhotoToEntry(Map<String, dynamic> entry) {
    // This would open the photo picker and add to the entry
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Photo feature coming soon'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  void _handleMenuAction(String action) {
    switch (action) {
      case 'export':
        _exportJournal();
        break;
      case 'backup':
        _backupData();
        break;
    }
  }

  Future<void> _exportJournal() async {
    try {
      final jsonData = json.encode({
        'entries': _allEntries,
        'exportDate': DateTime.now().toIso8601String(),
        'totalEntries': _allEntries.length,
      });

      await _downloadFile(jsonData,
          'journal_export_${DateTime.now().millisecondsSinceEpoch}.json');

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Journal exported successfully'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Export failed. Please try again.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _backupData() async {
    try {
      final backupData = json.encode({
        'entries': _allEntries,
        'settings': {
          'version': '1.0.0',
          'backupDate': DateTime.now().toIso8601String(),
        },
      });

      await _downloadFile(backupData,
          'journal_backup_${DateTime.now().millisecondsSinceEpoch}.json');

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Backup created successfully'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Backup failed. Please try again.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _downloadFile(String content, String filename) async {
    if (kIsWeb) {
      final bytes = utf8.encode(content);
      final blob = html.Blob([bytes]);
      final url = html.Url.createObjectUrlFromBlob(blob);
      final anchor = html.AnchorElement(href: url)
        ..setAttribute("download", filename)
        ..click();
      html.Url.revokeObjectUrl(url);
    } else {
      final directory = await getApplicationDocumentsDirectory();
      final file = File('${directory.path}/$filename');
      await file.writeAsString(content);
    }
  }

  // Helper methods
  Color _getElementColor(String element) {
    switch (element.toLowerCase()) {
      case 'wood':
        return Colors.green;
      case 'fire':
        return Colors.red;
      case 'earth':
        return Colors.brown;
      case 'metal':
        return Colors.grey;
      case 'water':
        return Colors.blue;
      default:
        return AppTheme.lightTheme.colorScheme.primary;
    }
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  int _getThisMonthCount() {
    final now = DateTime.now();
    return _allEntries.where((entry) {
      final entryDate = entry['date'] as DateTime;
      return entryDate.year == now.year && entryDate.month == now.month;
    }).length;
  }

  double _getAveragePerWeek() {
    if (_allEntries.isEmpty) return 0.0;

    final oldestEntry = _allEntries.reduce((a, b) {
      final dateA = a['date'] as DateTime;
      final dateB = b['date'] as DateTime;
      return dateA.isBefore(dateB) ? a : b;
    });

    final oldestDate = oldestEntry['date'] as DateTime;
    final daysDifference = DateTime.now().difference(oldestDate).inDays;
    final weeks = daysDifference / 7;

    return weeks > 0 ? _allEntries.length / weeks : 0.0;
  }

  int _getLongestStreak() {
    if (_allEntries.isEmpty) return 0;

    final sortedEntries = List<Map<String, dynamic>>.from(_allEntries);
    sortedEntries.sort((a, b) {
      final dateA = a['date'] as DateTime;
      final dateB = b['date'] as DateTime;
      return dateA.compareTo(dateB);
    });

    int longestStreak = 1;
    int currentStreak = 1;

    for (int i = 1; i < sortedEntries.length; i++) {
      final currentDate = sortedEntries[i]['date'] as DateTime;
      final previousDate = sortedEntries[i - 1]['date'] as DateTime;

      final daysDifference = currentDate.difference(previousDate).inDays;

      if (daysDifference == 1) {
        currentStreak++;
        longestStreak =
            currentStreak > longestStreak ? currentStreak : longestStreak;
      } else {
        currentStreak = 1;
      }
    }

    return longestStreak;
  }
}
