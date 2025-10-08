class VideoModel {
  final String id;
  final String title;
  final String url;
  final String? thumbnailPath;
  final String videoPath;
  final int fileSize; // bytes
  final DateTime downloadDate;
  final String platform; // facebook, instagram, pinterest, linkedin
  final int duration; // seconds

  VideoModel({
    required this.id,
    required this.title,
    required this.url,
    this.thumbnailPath,
    required this.videoPath,
    required this.fileSize,
    required this.downloadDate,
    required this.platform,
    required this.duration,
  });

  // Convert to Map for Database
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'url': url,
      'thumbnailPath': thumbnailPath,
      'videoPath': videoPath,
      'fileSize': fileSize,
      'downloadDate': downloadDate.toIso8601String(),
      'platform': platform,
      'duration': duration,
    };
  }

  // Create from Map
  factory VideoModel.fromMap(Map<String, dynamic> map) {
    return VideoModel(
      id: map['id'] as String,
      title: map['title'] as String,
      url: map['url'] as String,
      thumbnailPath: map['thumbnailPath'] as String?,
      videoPath: map['videoPath'] as String,
      fileSize: map['fileSize'] as int,
      downloadDate: DateTime.parse(map['downloadDate'] as String),
      platform: map['platform'] as String,
      duration: map['duration'] as int,
    );
  }

  // File size in readable format
  String get readableFileSize {
    if (fileSize < 1024) return '$fileSize B';
    if (fileSize < 1024 * 1024) {
      return '${(fileSize / 1024).toStringAsFixed(1)} KB';
    }
    if (fileSize < 1024 * 1024 * 1024) {
      return '${(fileSize / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(fileSize / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }

  // Duration in readable format (MM:SS)
  String get readableDuration {
    final minutes = duration ~/ 60;
    final seconds = duration % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  // Platform badge color
  String get platformBadge {
    switch (platform.toLowerCase()) {
      case 'instagram':
        return 'IG';
      case 'facebook':
        return 'FB';
      case 'pinterest':
        return 'Pinterest';
      case 'linkedin':
        return 'LinkedIn';
      default:
        return platform.substring(0, 2).toUpperCase();
    }
  }
}