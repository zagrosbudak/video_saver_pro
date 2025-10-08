class AppConstants {
  // App Info
  static const String appName = 'VideoMaster';
  static const String appTagline = 'Social Media Downloader';
  static const String appVersion = '1.0.0';

  // URLs
  static const String privacyPolicyUrl = 'https://yourdomain.com/privacy';
  static const String termsOfUseUrl = 'https://yourdomain.com/terms';
  static const String supportEmail = 'support@yourdomain.com';

  // Supported Platforms
  static const List<String> supportedPlatforms = [
    'facebook.com',
    'instagram.com',
    'pinterest.com',
    'linkedin.com',
    'fb.watch',
    'fb.com',
  ];

  // Premium Prices
  static const String weeklyPrice = '₺79.99';
  static const String monthlyPrice = '₺149.99';
  static const String yearlyPrice = '₺599.99';

  // AdMob IDs (Test IDs - değiştirmen gerekecek)
  static const String androidBannerId = 'ca-app-pub-3940256099942544/6300978111'; // Test ID
  static const String iosBannerId = 'ca-app-pub-3940256099942544/2934735716'; // Test ID

  static const String androidInterstitialId = 'ca-app-pub-3940256099942544/1033173712'; // Test ID
  static const String iosInterstitialId = 'ca-app-pub-3940256099942544/4411468910'; // Test ID

  // Limits
  static const int freeDownloadLimit = 5; // per day
  static const int maxVideoSizeMB = 500;

  // Messages
  static const String downloadSuccess = 'Video saved successfully!';
  static const String downloadFailed = 'Failed to save video. Please try again.';
  static const String invalidUrl = 'Invalid URL. Please enter a valid video link.';
  static const String unsupportedPlatform = 'This platform is not supported yet.';
  static const String permissionDenied = 'Storage permission is required to save videos.';

  // Storage Keys (SharedPreferences)
  static const String keyDownloadCount = 'download_count';
  static const String keyLastDownloadDate = 'last_download_date';
  static const String keyIsPremium = 'is_premium';
}