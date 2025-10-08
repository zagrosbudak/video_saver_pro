import 'package:dio/dio.dart';

class VideoParserService {
  final Dio _dio = Dio();

  // Railway backend URL
  static const String backendUrl = 'https://video-downloader-api-backend-production.up.railway.app';

  // Parse video URL and extract download link
  Future<Map<String, dynamic>> parseVideoUrl(String url) async {
    try {
      final response = await _dio.get(
        '$backendUrl/api/download',
        queryParameters: {'url': url},
        options: Options(
          receiveTimeout: const Duration(seconds: 30),
          sendTimeout: const Duration(seconds: 30),
        ),
      );

      if (response.statusCode == 200 && response.data != null) {
        return response.data as Map<String, dynamic>;
      } else {
        throw Exception('Failed to parse video');
      }
    } catch (e) {
      throw Exception('Failed to parse video: $e');
    }
  }

  // Validate URL
  bool isValidUrl(String url) {
    final supportedPlatforms = [
      'instagram.com',
      'facebook.com',
      'fb.com',
      'pinterest.com',
      'linkedin.com',
    ];

    return supportedPlatforms.any((platform) => url.contains(platform));
  }

  // Get platform name from URL
  String getPlatformName(String url) {
    if (url.contains('instagram.com')) return 'Instagram';
    if (url.contains('facebook.com') || url.contains('fb.com')) return 'Facebook';
    if (url.contains('pinterest.com')) return 'Pinterest';
    if (url.contains('linkedin.com')) return 'LinkedIn';
    return 'Unknown';
  }
}