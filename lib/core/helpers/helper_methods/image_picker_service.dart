import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerService {
  final ImagePicker _picker = ImagePicker();

  /// Pick an image from the gallery
  Future<File?> pickFromGallery() async {
    final XFile? file = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80, // optional
    );

    if (file == null) return null;
    return File(file.path);
  }

  /// Capture a new image using the camera
  Future<File?> pickFromCamera() async {
    final XFile? file = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );

    if (file == null) return null;
    return File(file.path);
  }

  /// A helper method to show a dialog and choose the source
  Future<File?> pickImageWithDialog({
    required Future<ImageSource?> Function() openSourceDialog,
  }) async {
    final source = await openSourceDialog();
    if (source == null) return null;

    final XFile? file = await _picker.pickImage(
      source: source,
      imageQuality: 80,
    );

    if (file == null) return null;
    return File(file.path);
  }

  /// Static method to pick image with bottom sheet
  static Future<String?> pickImage(BuildContext context) async {
    final ImagePicker picker = ImagePicker();

    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder:
          (context) => SafeArea(
            child: Wrap(
              children: [
                ListTile(
                  leading: const Icon(Icons.photo_library),
                  title: const Text('Gallery'),
                  onTap: () => Navigator.pop(context, ImageSource.gallery),
                ),
                ListTile(
                  leading: const Icon(Icons.photo_camera),
                  title: const Text('Camera'),
                  onTap: () => Navigator.pop(context, ImageSource.camera),
                ),
              ],
            ),
          ),
    );

    if (source == null) return null;

    final XFile? file = await picker.pickImage(
      source: source,
      imageQuality: 80,
    );

    return file?.path;
  }
}
