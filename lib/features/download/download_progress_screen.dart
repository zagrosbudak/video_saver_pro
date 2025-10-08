import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/providers/app_provider.dart';
import '../../core/models/download_status.dart';
import '../../core/models/video_model.dart';
import '../../core/services/video_parser_service.dart';
import '../../core/services/download_service.dart';
import '../../shared/theme/app_theme.dart';

class DownloadProgressScreen extends StatefulWidget {
  final String videoUrl;

  const DownloadProgressScreen({
    super.key,
    required this.videoUrl,
  });

  @override
  State<DownloadProgressScreen> createState() => _DownloadProgressScreenState();
}

class _DownloadProgressScreenState extends State<DownloadProgressScreen> {
  final VideoParserService _parserService = VideoParserService();
  final DownloadService _downloadService = DownloadService();

  @override
  void initState() {
    super.initState();
    _startDownload();
  }

  Future<void> _startDownload() async {
    final provider = Provider.of<AppProvider>(context, listen: false);

    try {
      // Step 1: Validate URL
      if (!_parserService.isValidUrl(widget.videoUrl)) {
        provider.updateDownloadProgress(
          DownloadProgress(
            status: DownloadStatus.failed,
            progress: 0.0,
            message: 'Invalid URL',
            errorMessage: 'This platform is not supported',
          ),
        );
        await Future.delayed(const Duration(seconds: 2));
        if (mounted) Navigator.pop(context);
        return;
      }

      // Step 2: Detecting video
      provider.updateDownloadProgress(
        DownloadProgress(
          status: DownloadStatus.detecting,
          progress: 0.0,
          message: 'Detecting video...',
        ),
      );

      await Future.delayed(const Duration(seconds: 1));

      // Step 3: Parse video URL
      provider.updateDownloadProgress(
        DownloadProgress(
          status: DownloadStatus.detecting,
          progress: 0.2,
          message: 'Extracting video information...',
        ),
      );

      final videoInfo = await _parserService.parseVideoUrl(widget.videoUrl);

      await Future.delayed(const Duration(milliseconds: 500));

      // Step 4: Start downloading
      provider.updateDownloadProgress(
        DownloadProgress(
          status: DownloadStatus.downloading,
          progress: 0.3,
          message: 'Starting download...',
        ),
      );

      final fileName = 'video_${DateTime.now().millisecondsSinceEpoch}.mp4';

      // Download video with progress
      final filePath = await _downloadService.downloadVideo(
        videoUrl: videoInfo['videoUrl'] as String,
        fileName: fileName,
        onProgress: (progress) {
          // Update download progress (30% to 90%)
          final adjustedProgress = 0.3 + (progress * 0.6);
          provider.updateDownloadProgress(
            DownloadProgress(
              status: DownloadStatus.downloading,
              progress: adjustedProgress,
              message: 'Downloading video...',
            ),
          );
        },
      );

      // Step 5: Processing
      provider.updateDownloadProgress(
        DownloadProgress(
          status: DownloadStatus.processing,
          progress: 0.95,
          message: 'Finalizing...',
        ),
      );

      await Future.delayed(const Duration(seconds: 1));

      // Step 6: Get file size
      final fileSize = await _downloadService.getFileSize(filePath);

      // Step 7: Completed
      provider.updateDownloadProgress(
        DownloadProgress(
          status: DownloadStatus.completed,
          progress: 1.0,
          message: 'Video saved successfully',
        ),
      );

      // Add video to collection
      final newVideo = VideoModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: fileName,
        url: widget.videoUrl,
        videoPath: filePath,
        fileSize: fileSize > 0 ? fileSize : (videoInfo['fileSize'] as int? ?? 0),
        downloadDate: DateTime.now(),
        platform: videoInfo['platform'] as String,
        duration: videoInfo['duration'] as int? ?? 0,
      );

      provider.addVideo(newVideo);

      // Wait and close
      await Future.delayed(const Duration(seconds: 1));

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Video downloaded successfully!'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
          ),
        );
      }
    } catch (e) {
      // Error handling
      provider.updateDownloadProgress(
        DownloadProgress(
          status: DownloadStatus.failed,
          progress: 0.0,
          message: 'Download failed',
          errorMessage: e.toString(),
        ),
      );

      await Future.delayed(const Duration(seconds: 2));

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Download failed: ${e.toString()}'),
            backgroundColor: Colors.red,
            duration: const Duration(seconds: 3),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withOpacity(0.8),
      body: Center(
        child: Consumer<AppProvider>(
          builder: (context, provider, child) {
            final progress = provider.downloadProgress;

            return Container(
              margin: const EdgeInsets.all(40),
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 60,
                    offset: const Offset(0, 20),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Animated Icon
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      gradient: progress.isFailed
                          ? const LinearGradient(colors: [Colors.red, Colors.redAccent])
                          : AppTheme.primaryGradient,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: (progress.isFailed ? Colors.red : AppTheme.primary)
                              .withOpacity(0.3),
                          blurRadius: 20,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      _getIconForStatus(progress.status),
                      color: Colors.white,
                      size: 36,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Status Text
                  Text(
                    progress.statusMessage,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.dark,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 10),

                  // Detail Text
                  Text(
                    progress.isFailed
                        ? (progress.errorMessage ?? 'An error occurred')
                        : progress.message,
                    style: TextStyle(
                      fontSize: 14,
                      color: progress.isFailed ? Colors.red : AppTheme.gray,
                    ),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 24),

                  // Progress Bar
                  if (!progress.isFailed)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: SizedBox(
                        height: 8,
                        width: double.infinity,
                        child: LinearProgressIndicator(
                          value: progress.progress,
                          backgroundColor: AppTheme.grayLight,
                          valueColor: const AlwaysStoppedAnimation<Color>(
                            AppTheme.primary,
                          ),
                        ),
                      ),
                    ),

                  if (!progress.isFailed) const SizedBox(height: 12),

                  // Percentage
                  if (!progress.isFailed)
                    Text(
                      '${progress.percentage}%',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.primary,
                      ),
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  IconData _getIconForStatus(DownloadStatus status) {
    switch (status) {
      case DownloadStatus.idle:
        return Icons.download_rounded;
      case DownloadStatus.detecting:
        return Icons.search_rounded;
      case DownloadStatus.downloading:
        return Icons.downloading_rounded;
      case DownloadStatus.processing:
        return Icons.sync_rounded;
      case DownloadStatus.completed:
        return Icons.check_circle_rounded;
      case DownloadStatus.failed:
        return Icons.error_rounded;
    }
  }
}