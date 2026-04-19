class AppConstants {
  AppConstants._();

  static const String appName = 'MINDBLOOM';
  static const String appTagline = 'Embrace Your Better Self';
  static const String bloomerName = 'Bloomer';

  // OTP
  static const int otpLength = 4;
  static const int otpExpirySeconds = 300; // 5 minutes

  // Mood options
  static const List<Map<String, String>> moodOptions = [
    {'label': 'Very well', 'emoji': '😄'},
    {'label': 'Fairly well', 'emoji': '🙂'},
    {'label': 'Kind of', 'emoji': '😐'},
    {'label': 'Poor', 'emoji': '😕'},
    {'label': 'Bad', 'emoji': '😞'},
  ];

  static const List<Map<String, String>> frequencyOptions = [
    {'label': 'Not at all', 'emoji': '😄'},
    {'label': 'Rarely', 'emoji': '🙂'},
    {'label': 'Sometimes', 'emoji': '😐'},
    {'label': 'Often', 'emoji': '😕'},
    {'label': 'Constantly', 'emoji': '😞'},
  ];

  static const List<String> activityTags = [
    'Friends', 'Family', 'Reading', 'Sleep', 'Weather', 'Sickness',
  ];

  static const List<String> otherFactorTags = [
    'Medication', 'Diet', 'Depression', 'High activities',
    'Period', 'Anxiety', 'Stress', 'Low activities', 'Body pain',
  ];

  // Mood check questions
  static const List<String> moodQuestions = [
    'How would you describe your general state of mind today?',
    'How is your mood today?',
    'Did you have a restful night?',
    'How often have you felt a lack of interest or pleasure in things you usually enjoy?',
    'How often have you been feeling anxious or uneasy?',
  ];

  // Assertion quotes
  static const List<String> assertionQuotes = [
    'I love myself for who I am',
    'I am worthy of happiness and peace',
    'Every day I am growing stronger',
    'I choose joy and positivity today',
    'I am enough, just as I am',
    'I embrace my journey with courage',
    'My feelings are valid and important',
    'I deserve love and kindness',
  ];

  // Workout types
  static const List<Map<String, dynamic>> workouts = [
    {'name': 'Yoga', 'duration': '10 min', 'icon': 'yoga'},
    {'name': 'Swimming', 'duration': '10 min', 'icon': 'swimming'},
    {'name': 'Cycling', 'duration': '10 min', 'icon': 'cycling'},
    {'name': 'Weight lifting', 'duration': '10 min', 'icon': 'weights'},
    {'name': 'Brisk walking', 'duration': '10 min', 'icon': 'walking'},
  ];

  // Premium plans
  static const List<Map<String, dynamic>> premiumPlans = [
    {'label': 'Weekly', 'price': '\$3.99', 'period': '/week'},
    {'label': 'Monthly', 'price': '\$2.99', 'period': '/month'},
    {'label': 'Yearly', 'price': '\$1.99', 'period': '/year'},
  ];

  // FAQ
  static const List<Map<String, String>> faqItems = [
    {
      'question': 'Is Mindbloom app free to use?',
      'answer':
          'We offer a free version with core features, including Mood tracking, and exercises, premium features like 1-on-1 therapy and soothing music',
    },
    {
      'question': 'What kind of support does it provide?',
      'answer':
          'MindBloom provides AI-powered chat support, mood tracking, workout guidance, and access to self-care articles.',
    },
    {
      'question': 'Can I speak to a licensed therapist?',
      'answer':
          'Yes, with our premium subscription you get access to 1-on-1 therapy sessions with licensed professionals.',
    },
    {
      'question': 'Who can use this app?',
      'answer':
          'MindBloom is designed primarily for teens and young adults, but anyone seeking mental wellness support can benefit.',
    },
    {
      'question': 'How can I cancel or manage my subscription?',
      'answer':
          'You can manage your subscription from your device\'s app store settings or from the Premium page in the app.',
    },
    {
      'question': 'Does it work offline?',
      'answer':
          'Some features like mood logging and reading saved articles are available offline. AI chat and live therapy require internet.',
    },
  ];

  // Self-care tips
  static const List<Map<String, String>> selfCareTips = [
    {
      'title': 'Talk to someone',
      'description':
          'Sharing your feelings with a trusted friend or family member can provide relief and perspective.',
    },
    {
      'title': 'Nutrition matters',
      'description':
          'Eating balanced meals and staying hydrated has a direct impact on your mood and energy levels.',
    },
    {
      'title': 'Focus on yourself',
      'description':
          'Take time each day to do something that brings you joy — even 10 minutes makes a difference.',
    },
  ];
}
