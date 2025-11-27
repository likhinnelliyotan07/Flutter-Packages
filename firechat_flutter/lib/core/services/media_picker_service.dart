import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:file_picker/file_picker.dart';
import '../config/fire_chat_settings.dart';

abstract class MediaPickerService {
  Future<File?> pickImage({ImageSource source = ImageSource.gallery});
  Future<File?> pickVideo({ImageSource source = ImageSource.gallery});
  Future<FilePickerResult?> pickDocument();
}

class MediaPickerServiceImpl implements MediaPickerService {
  final ImagePicker _imagePicker = ImagePicker();
  final FilePicker _filePicker = FilePicker.platform;
  final FireChatSettings _settings = FireChatSettings.instance;

  @override
  Future<File?> pickImage({ImageSource source = ImageSource.gallery}) async {
    try {
      final XFile? pickedFile = await _imagePicker.pickImage(
        source: source,
        maxWidth: 1920,
        maxHeight: 1920,
        imageQuality: 85,
      );
      if (pickedFile != null) {
        final file = File(pickedFile.path);
        final sizeInMB = await file.length() / (1024 * 1024);
        if (sizeInMB > _settings.maxImageSizeMB) {
          throw Exception(
            'Image size exceeds ${_settings.maxImageSizeMB}MB limit',
          );
        }
        return file;
      }
      return null;
    } catch (e) {
      throw Exception('Failed to pick image: $e');
    }
  }

  @override
  Future<File?> pickVideo({ImageSource source = ImageSource.gallery}) async {
    try {
      final XFile? pickedFile = await _imagePicker.pickVideo(
        source: source,
        maxDuration: const Duration(minutes: 5),
      );
      if (pickedFile != null) {
        final file = File(pickedFile.path);
        final sizeInMB = await file.length() / (1024 * 1024);
        if (sizeInMB > _settings.maxVideoSizeMB) {
          throw Exception(
            'Video size exceeds ${_settings.maxVideoSizeMB}MB limit',
          );
        }
        return file;
      }
      return null;
    } catch (e) {
      throw Exception('Failed to pick video: $e');
    }
  }

  @override
  Future<FilePickerResult?> pickDocument() async {
    try {
      final result = await _filePicker.pickFiles(
        type: FileType.custom,
        allowedExtensions: _settings.allowedDocumentFormats,
      );
      if (result != null && result.files.single.path != null) {
        final file = File(result.files.single.path!);
        final sizeInMB = await file.length() / (1024 * 1024);
        if (sizeInMB > _settings.maxDocumentSizeMB) {
          throw Exception(
            'Document size exceeds ${_settings.maxDocumentSizeMB}MB limit',
          );
        }
        return result;
      }
      return null;
    } catch (e) {
      throw Exception('Failed to pick document: $e');
    }
  }
}
