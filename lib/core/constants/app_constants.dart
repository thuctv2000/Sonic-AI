class AppConstants {
  // App Info
  static const String appName = 'Sonic AI';
  static const String appTagline = 'Record • Analyze • Understand Voice';

  // Onboarding
  static const List<OnboardingPage> onboardingPages = [
    OnboardingPage(
      title: 'Record Voice Easily',
      description:
          'Capture every detail instantly. Our AI filters background noise so your voice stands out.',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuARtctvNF0ATv3IDqQ-8CXTIUIawnGdkCbnffGBmgJ_EEF0MTYMkr57U3hS7cfre99m_0D5CTYzV4No-Anf8TGPXvmXCxGefWrdfdj6oYa2pY0rE-oBysW4XFaco91tUuqkCyei7AGTz-HAG9EvGUGxOTaXfG7cLav7PPEyjXmu5DcWJwBFfaSdi3C0m5c10h99eeUWnrIhW_PBs-OEOXM6oCDWAnNTAhIK31CbyDAs7Ca6Z5JMs5nxBqBDL8fGVCa2f4gHCCVCcCU',
    ),
    OnboardingPage(
      title: 'Turn Talk into Text',
      description:
          'Our advanced AI engine transcribes your recordings in real-time. Focus on the conversation, not the note-taking.',
      imageUrl: '',
    ),
    OnboardingPage(
      title: 'Emotion &\nVoice Analysis',
      description:
          'Go beyond text. Detect the mood, tone, and sentiment of every conversation to truly understand the context.',
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuB65FwmqkpkuWlVOCE00mw_1pwFQK0RAbWwFm0DU46ey3-e_TaugAA2PayBXH41ByteDBXtVUovdCqRSsl-chTaFDKRE1M02II-7hwMqF9kvbQY50UI4bBg3KhMG5G-ANK1fNGCYAtF5mSecI87efOC792gQAk134oBU_4RdiF2S3-PuPdvR--iBwPnWU-bLTBdz165HreZ0j7ljSkleB3TMdKSzrvoxHdFwLmbqAizxOUHDXGVrAJ3i2pv5u3zepkRat7SZQahK_8',
    ),
  ];

  // Shared Preferences Keys
  static const String keyOnboardingCompleted = 'onboarding_completed';
  static const String keyMicPermissionAsked = 'mic_permission_asked';
  static const String keyThemeMode = 'theme_mode';

  // Animation Durations
  static const Duration splashDuration = Duration(seconds: 3);
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration longAnimationDuration = Duration(milliseconds: 500);

  // Routes
  static const String routeSplash = '/';
  static const String routeOnboarding = '/onboarding';
  static const String routePermission = '/permission';
  static const String routeHome = '/home';
  static const String routeRecording = '/recording';
  static const String routeHistory = '/history';
}

class OnboardingPage {
  final String title;
  final String description;
  final String imageUrl;

  const OnboardingPage({
    required this.title,
    required this.description,
    required this.imageUrl,
  });
}
