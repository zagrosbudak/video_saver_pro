import 'package:flutter/material.dart';
import '../models/video_model.dart';
import '../models/download_status.dart';

class AppProvider extends ChangeNotifier {
  // Download Progress
  DownloadProgress _downloadProgress = DownloadProgress(status: DownloadStatus.idle);
  DownloadProgress get downloadProgress => _downloadProgress;

  // Collection
  List<VideoModel> _videos = [];
  List<VideoModel> get videos => _videos;

  // Stats
  int _totalDownloads = 0;
  double _totalStorage = 0.0; // in MB
  int get totalDownloads => _totalDownloads;
  String get totalStorageFormatted => '${_totalStorage.toStringAsFixed(1)} MB';

  // Premium Status
  bool _isPremium = false;
  bool get isPremium => _isPremium;

  // Current Page Index
  int _currentPageIndex = 0;
  int get currentPageIndex => _currentPageIndex;

  void setCurrentPage(int index) {
    _currentPageIndex = index;
    notifyListeners();
  }

  // Update download progress
  void updateDownloadProgress(DownloadProgress progress) {
    _downloadProgress = progress;
    notifyListeners();
  }

  // Add video to collection
  void addVideo(VideoModel video) {
    _videos.insert(0, video); // Add to beginning
    _totalDownloads++;
    _totalStorage += video.fileSize / (1024 * 1024); // Convert bytes to MB
    notifyListeners();
  }

  // Remove video
  void removeVideo(String videoId) {
    final video = _videos.firstWhere((v) => v.id == videoId);
    _totalStorage -= video.fileSize / (1024 * 1024);
    _videos.removeWhere((v) => v.id == videoId);
    _totalDownloads--;
    notifyListeners();
  }

  // Get videos by platform
  List<VideoModel> getVideosByPlatform(String platform) {
    return _videos.where((v) => v.platform.toLowerCase() == platform.toLowerCase()).toList();
  }

  // Load videos (from database - will implement later)
  Future<void> loadVideos() async {
    // TODO: Load from database
    // For now, add some dummy data for testing
    _videos = [
      VideoModel(
        id: '1',
        title: 'summer_vacation.mp4',
        url: 'https://example.com/video1',
        videoPath: '/path/to/video1.mp4',
        fileSize: 15300000, // 15.3 MB
        downloadDate: DateTime.now().subtract(const Duration(days: 2)),
        platform: 'instagram',
        duration: 154, // 02:34
      ),
      VideoModel(
        id: '2',
        title: 'funny_cat.mp4',
        url: 'https://example.com/video2',
        videoPath: '/path/to/video2.mp4',
        fileSize: 8700000, // 8.7 MB
        downloadDate: DateTime.now().subtract(const Duration(days: 1)),
        platform: 'facebook',
        duration: 45, // 00:45
      ),
    ];

    _totalDownloads = _videos.length;
    _totalStorage = _videos.fold(0.0, (sum, video) => sum + (video.fileSize / (1024 * 1024)));

    notifyListeners();
  }

  // Set premium status
  void setPremiumStatus(bool status) {
    _isPremium = status;
    notifyListeners();
  }

  // Reset download progress
  void resetDownloadProgress() {
    _downloadProgress = DownloadProgress(status: DownloadStatus.idle);
    notifyListeners();
  }
}