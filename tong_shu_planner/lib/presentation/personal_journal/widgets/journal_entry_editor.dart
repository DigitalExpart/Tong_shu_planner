
import 'package:camera/camera.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class JournalEntryEditor extends StatefulWidget {
  final Map<String, dynamic>? existingEntry;
  final Function(Map<String, dynamic>) onSave;
  final VoidCallback onCancel;

  const JournalEntryEditor({
    Key? key,
    this.existingEntry,
    required this.onSave,
    required this.onCancel,
  }) : super(key: key);

  @override
  State<JournalEntryEditor> createState() => _JournalEntryEditorState();
}

class _JournalEntryEditorState extends State<JournalEntryEditor> {
  late QuillController _quillController;
  final TextEditingController _titleController = TextEditingController();
  String _selectedMood = 'Content';
  List<String> _attachedPhotos = [];
  bool _isLoading = false;

  CameraController? _cameraController;
  List<CameraDescription>? _cameras;
  bool _isCameraInitialized = false;

  final ImagePicker _imagePicker = ImagePicker();

  final List<String> _moods = [
    'Joyful',
    'Peaceful',
    'Grateful',
    'Reflective',
    'Energetic',
    'Calm',
    'Inspired',
    'Content',
  ];

  @override
  void initState() {
    super.initState();
    _initializeEditor();
    _initializeCamera();
  }

  void _initializeEditor() {
    if (widget.existingEntry != null) {
      _titleController.text = widget.existingEntry!['title'] ?? '';
      _selectedMood = widget.existingEntry!['mood'] ?? 'Content';
      _attachedPhotos =
          List<String>.from(widget.existingEntry!['photos'] ?? []);

      // Initialize with existing content
      final content = widget.existingEntry!['content'] ?? '';
      _quillController = QuillController(
        document: Document()..insert(0, content),
        selection: const TextSelection.collapsed(offset: 0),
      );
    } else {
      _quillController = QuillController.basic();
    }
  }

  Future<void> _initializeCamera() async {
    try {
      if (!kIsWeb) {
        _cameras = await availableCameras();
        if (_cameras != null && _cameras!.isNotEmpty) {
          final camera = _cameras!.firstWhere(
            (c) => c.lensDirection == CameraLensDirection.back,
            orElse: () => _cameras!.first,
          );

          _cameraController = CameraController(
            camera,
            ResolutionPreset.high,
          );

          await _cameraController!.initialize();
          if (mounted) {
            setState(() {
              _isCameraInitialized = true;
            });
          }
        }
      }
    } catch (e) {
      // Camera initialization failed, continue without camera
      print('Camera initialization failed: $e');
    }
  }

  @override
  void dispose() {
    _quillController.dispose();
    _titleController.dispose();
    _cameraController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.existingEntry != null ? 'Edit Entry' : 'New Entry'),
        leading: IconButton(
          icon: CustomIconWidget(
            iconName: 'close',
            color: AppTheme.lightTheme.colorScheme.onSurface,
            size: 24,
          ),
          onPressed: widget.onCancel,
        ),
        actions: [
          TextButton(
            onPressed: _isLoading ? null : _saveEntry,
            child: _isLoading
                ? SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppTheme.lightTheme.colorScheme.primary,
                      ),
                    ),
                  )
                : Text(
                    'Save',
                    style: TextStyle(
                      color: AppTheme.lightTheme.colorScheme.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title Input
                  TextField(
                    controller: _titleController,
                    decoration: InputDecoration(
                      hintText: 'Entry title (optional)',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Colors.grey[100],
                    ),
                    style: AppTheme.lightTheme.textTheme.titleMedium,
                  ),

                  SizedBox(height: 3.h),

                  // Mood Selection
                  Text(
                    'How are you feeling?',
                    style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 1.h),
                  Wrap(
                    spacing: 2.w,
                    runSpacing: 1.h,
                    children: _moods.map((mood) {
                      final isSelected = _selectedMood == mood;
                      return InkWell(
                        onTap: () {
                          setState(() {
                            _selectedMood = mood;
                          });
                        },
                        child: Container(
                          padding: EdgeInsets.symmetric(
                              horizontal: 3.w, vertical: 1.h),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppTheme.lightTheme.colorScheme.primary
                                : Colors.transparent,
                            border: Border.all(
                              color: isSelected
                                  ? AppTheme.lightTheme.colorScheme.primary
                                  : Colors.grey[300]!,
                            ),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            mood,
                            style: AppTheme.lightTheme.textTheme.bodySmall
                                ?.copyWith(
                              color: isSelected
                                  ? Colors.white
                                  : AppTheme.lightTheme.colorScheme.onSurface,
                              fontWeight: isSelected
                                  ? FontWeight.w500
                                  : FontWeight.w400,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  SizedBox(height: 3.h),

                  // Rich Text Editor
                  Text(
                    'Your thoughts',
                    style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 1.h),
                  Container(
                    height: 30.h,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey[300]!),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      children: [
                        // Toolbar
                        QuillSimpleToolbar(
                          controller: _quillController,
                          config: const QuillSimpleToolbarConfig(
                            showBoldButton: true,
                            showItalicButton: true,
                            showUnderLineButton: true,
                            showStrikeThrough: false,
                            showColorButton: false,
                            showBackgroundColorButton: false,
                            showListNumbers: true,
                            showListBullets: true,
                            showCodeBlock: false,
                            showQuote: true,
                            showIndent: false,
                            showLink: false,
                            showUndo: true,
                            showRedo: true,
                            showDirection: false,
                            showSearchButton: false,
                          ),
                        ),
                        Divider(height: 1, color: Colors.grey[300]),
                        // Editor
                        Expanded(
                          child: QuillEditor.basic(
                            controller: _quillController,
                            config: QuillEditorConfig(
                              placeholder: 'Write your thoughts here...',
                              padding: EdgeInsets.all(3.w),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 3.h),

                  // Photo Attachments
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Photos',
                        style:
                            AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Row(
                        children: [
                          IconButton(
                            onPressed: _takePicture,
                            icon: CustomIconWidget(
                              iconName: 'camera_alt',
                              color: AppTheme.lightTheme.colorScheme.primary,
                              size: 24,
                            ),
                          ),
                          IconButton(
                            onPressed: _pickFromGallery,
                            icon: CustomIconWidget(
                              iconName: 'photo_library',
                              color: AppTheme.lightTheme.colorScheme.primary,
                              size: 24,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  if (_attachedPhotos.isNotEmpty) ...[
                    SizedBox(height: 1.h),
                    SizedBox(
                      height: 15.h,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: _attachedPhotos.length,
                        itemBuilder: (context, index) {
                          return Container(
                            margin: EdgeInsets.only(right: 2.w),
                            child: Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: CustomImageWidget(
                                    imageUrl: _attachedPhotos[index],
                                    width: 20.w,
                                    height: 15.h,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Positioned(
                                  top: 1.w,
                                  right: 1.w,
                                  child: InkWell(
                                    onTap: () => _removePhoto(index),
                                    child: Container(
                                      padding: EdgeInsets.all(1.w),
                                      decoration: BoxDecoration(
                                        color: Colors.red,
                                        shape: BoxShape.circle,
                                      ),
                                      child: CustomIconWidget(
                                        iconName: 'close',
                                        color: Colors.white,
                                        size: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _takePicture() async {
    try {
      if (kIsWeb) {
        // Web implementation using image picker
        final XFile? photo = await _imagePicker.pickImage(
          source: ImageSource.camera,
          maxWidth: 1920,
          maxHeight: 1080,
          imageQuality: 85,
        );

        if (photo != null) {
          setState(() {
            _attachedPhotos.add(photo.path);
          });
        }
      } else {
        // Mobile implementation
        if (!await _requestCameraPermission()) {
          _showPermissionDeniedDialog();
          return;
        }

        if (_cameraController != null && _isCameraInitialized) {
          final XFile photo = await _cameraController!.takePicture();
          setState(() {
            _attachedPhotos.add(photo.path);
          });
        } else {
          // Fallback to image picker
          final XFile? photo = await _imagePicker.pickImage(
            source: ImageSource.camera,
            maxWidth: 1920,
            maxHeight: 1080,
            imageQuality: 85,
          );

          if (photo != null) {
            setState(() {
              _attachedPhotos.add(photo.path);
            });
          }
        }
      }
    } catch (e) {
      _showErrorDialog('Failed to take picture. Please try again.');
    }
  }

  Future<void> _pickFromGallery() async {
    try {
      final XFile? image = await _imagePicker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1920,
        maxHeight: 1080,
        imageQuality: 85,
      );

      if (image != null) {
        setState(() {
          _attachedPhotos.add(image.path);
        });
      }
    } catch (e) {
      _showErrorDialog('Failed to pick image. Please try again.');
    }
  }

  Future<bool> _requestCameraPermission() async {
    if (kIsWeb) return true;

    final status = await Permission.camera.request();
    return status.isGranted;
  }

  void _removePhoto(int index) {
    setState(() {
      _attachedPhotos.removeAt(index);
    });
  }

  void _showPermissionDeniedDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Camera Permission Required'),
        content: Text('Please grant camera permission to take photos.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Error'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  Future<void> _saveEntry() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final content = _quillController.document.toPlainText();

      if (content.trim().isEmpty) {
        _showErrorDialog('Please write something before saving.');
        return;
      }

      final entry = {
        'id': widget.existingEntry?['id'] ??
            DateTime.now().millisecondsSinceEpoch,
        'title': _titleController.text.trim(),
        'content': content,
        'mood': _selectedMood,
        'photos': _attachedPhotos,
        'date': widget.existingEntry?['date'] ?? DateTime.now(),
        'lunarDate': widget.existingEntry?['lunarDate'] ?? 'Lunar Date',
        'element': widget.existingEntry?['element'] ?? 'Wood',
        'createdAt': widget.existingEntry?['createdAt'] ?? DateTime.now(),
        'updatedAt': DateTime.now(),
      };

      widget.onSave(entry);
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }
}