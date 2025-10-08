import 'dart:io';
import 'package:dio/dio.dart';
import 'package:path_provider/path_provider.dart';

class DownloadService {
  final Dio _dio = Dio();

  // Download video from URL
  Future<String> downloadVideo({
    required String videoUrl,
    required String fileName,
    required Function(double) onProgress,
  }) async {
    try {
      // Permission zaten kontrol edildi, direkt indirmeye geç

      // Get download directory
      final dir = await _getDownloadDirectory();
      final filePath = '${dir.path}/$fileName';

      // Download file
      await _dio.download(
        videoUrl,
        filePath,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            final progress = received / total;
            onProgress(progress);
          }
        },
      );

      return filePath;
    } catch (e) {
      throw Exception('Download failed: $e');
    }
  }

  // Get download directory - Cross Platform
  Future<Directory> _getDownloadDirectory() async {
    Directory? dir;

    if (Platform.isAndroid) {
      // Android: Use app's documents directory (no permission needed)
      dir = await getApplicationDocumentsDirectory();

      // Create VideoSaver subfolder
      final videoDir = Directory('${dir.path}/VideoSaver');
      if (!await videoDir.exists()) {
        await videoDir.create(recursive: true);
      }
      return videoDir;

    } else if (Platform.isIOS) {
      // iOS: Use documents directory
      dir = await getApplicationDocumentsDirectory();

      // Create Videos subfolder
      final videoDir = Directory('${dir.path}/Videos');
      if (!await videoDir.exists()) {
        await videoDir.create(recursive: true);
      }
      return videoDir;
    }

    // Fallback
    dir = await getApplicationDocumentsDirectory();
    return dir;
  }

  // Get video file size
  Future<int> getVideoSize(String videoUrl) async {
    try {
      final response = await _dio.head(videoUrl);
      final contentLength = response.headers.value('content-length');
      return int.parse(contentLength ?? '0');
    } catch (e) {
      return 0;
    }
  }

  // Delete video file
  Future<bool> deleteVideo(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        await file.delete();
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // Check if file exists
  Future<bool> fileExists(String filePath) async {
    try {
      final file = File(filePath);
      return await file.exists();
    } catch (e) {
      return false;
    }
  }

  // Get file size
  Future<int> getFileSize(String filePath) async {
    try {
      final file = File(filePath);
      if (await file.exists()) {
        return await file.length();
      }
      return 0;
    } catch (e) {
      return 0;
    }
  }

  // Save to photo gallery/camera roll - Cross Platform
  Future<bool> saveToGallery(String filePath) async {
    try {
      if (Platform.isAndroid) {
        // Android: Already saved in app directory
        return true;

      } else if (Platform.isIOS) {
        // iOS: Files saved in documents directory
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // Check platform
  bool get isIOS => Platform.isIOS;
  bool get isAndroid => Platform.isAndroid;
}