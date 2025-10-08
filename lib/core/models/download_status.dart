enum DownloadStatus {
  idle,
  detecting,
  downloading,
  processing,
  completed,
  failed,
}

class DownloadProgress {
  final DownloadStatus status;
  final double progress; // 0.0 to 1.0
  final String message;
  final String? errorMessage;
  final String? videoUrl;

  DownloadProgress({
    required this.status,
    this.progress = 0.0,
    this.message = '',
    this.errorMessage,
    this.videoUrl,
  });

  bool get isLoading =>
      status == DownloadStatus.detecting ||
          status == DownloadStatus.downloading ||
          status == DownloadStatus.processing;

  bool get isCompleted => status == DownloadStatus.completed;
  bool get isFailed => status == DownloadStatus.failed;
  bool get isIdle => status == DownloadStatus.idle;

  // Copy with method for state updates
  DownloadProgress copyWith({
    DownloadStatus? status,
    double? progress,
    String? message,
    String? errorMessage,
    String? videoUrl,
  }) {
    return DownloadProgress(
      status: status ?? this.status,
      progress: progress ?? this.progress,
      message: message ?? this.message,
      errorMessage: errorMessage ?? this.errorMessage,
      videoUrl: videoUrl ?? this.videoUrl,
    );
  }

  // Get percentage (0-100)
  int get percentage => (progress * 100).round();

  // Get status message based on current status
  String get statusMessage {
    switch (status) {
      case DownloadStatus.idle:
        return 'Ready';
      case DownloadStatus.detecting:
        return 'Detecting video...';
      case DownloadStatus.downloading:
        return 'Downloading... $percentage%';
      case DownloadStatus.processing:
        return 'Processing video...';
      case DownloadStatus.completed:
        return 'Download completed!';
      case DownloadStatus.failed:
        return errorMessage ?? 'Download failed';
    }
  }
}