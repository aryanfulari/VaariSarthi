import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../l10n/app_localizations.dart';
import '../../utils/app_theme.dart';

abstract class PhotoPicker {
  Future<String?> pick(ImageSource source);
}

class DefaultPhotoPicker implements PhotoPicker {
  const DefaultPhotoPicker();

  @override
  Future<String?> pick(ImageSource source) async {
    final picker = ImagePicker();
    final file = await picker.pickImage(
      source: source,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 80,
    );
    return file?.path;
  }
}

class PhotoPickerField extends StatelessWidget {
  final String? photoPath;
  final ValueChanged<String?> onPhotoChanged;
  final PhotoPicker photoPicker;

  const PhotoPickerField({
    super.key,
    required this.photoPath,
    required this.onPhotoChanged,
    this.photoPicker = const DefaultPhotoPicker(),
  });

  void _showPickerOptions(BuildContext context, AppLocalizations l10n) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (bottomSheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  l10n.selectPhoto,
                  style: Theme.of(bottomSheetContext)
                      .textTheme
                      .titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                ListTile(
                  leading: const Icon(Icons.camera_alt_outlined,
                      color: AppTheme.primaryColor),
                  title: Text(l10n.photoPickerCamera),
                  onTap: () async {
                    Navigator.pop(bottomSheetContext);
                    final path = await photoPicker.pick(ImageSource.camera);
                    if (path != null) {
                      onPhotoChanged(path);
                    }
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.photo_library_outlined,
                      color: AppTheme.primaryColor),
                  title: Text(l10n.photoPickerGallery),
                  onTap: () async {
                    Navigator.pop(bottomSheetContext);
                    final path = await photoPicker.pick(ImageSource.gallery);
                    if (path != null) {
                      onPhotoChanged(path);
                    }
                  },
                ),
                if (photoPath != null && photoPath!.isNotEmpty)
                  ListTile(
                    leading:
                        const Icon(Icons.delete_outline, color: Colors.red),
                    title: Text(l10n.photoPickerRemove,
                        style: const TextStyle(color: Colors.red)),
                    onTap: () {
                      Navigator.pop(bottomSheetContext);
                      onPhotoChanged(null);
                    },
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final hasPhoto = photoPath != null && photoPath!.isNotEmpty;

    return Center(
      child: Column(
        children: [
          InkWell(
            onTap: () => _showPickerOptions(context, l10n),
            borderRadius: BorderRadius.circular(16),
            child: Container(
              width: 130,
              height: 130,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: hasPhoto ? AppTheme.primaryColor : Colors.grey[300]!,
                  width: hasPhoto ? 2 : 1,
                ),
              ),
              child: hasPhoto
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          _buildImage(photoPath!),
                          Positioned(
                            right: 4,
                            bottom: 4,
                            child: Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Colors.black54,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.edit,
                                size: 14,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.add_a_photo_outlined,
                          size: 36,
                          color: Colors.grey[600],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          l10n.addPhotoOptional,
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImage(String path) {
    if (path.startsWith('assets/')) {
      return Image.asset(path, fit: BoxFit.cover);
    }
    return Image.file(File(path), fit: BoxFit.cover);
  }
}
