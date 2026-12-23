import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _localePrefKey = 'app_locale';

class LocaleNotifier extends Notifier<Locale> {
  LocaleNotifier({this.defaultLocale = const Locale('my')});

  final Locale defaultLocale;
  bool _selected = false;

  @override
  Locale build() {
    _loadSavedLocale();
    return defaultLocale;
  }

  Future<void> _loadSavedLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString(_localePrefKey);
    if (ref.mounted && !_selected && (saved == 'en' || saved == 'my')) {
      state = Locale(saved!);
    }
  }

  Future<void> toggle() => setLocale(
    state.languageCode == 'my' ? const Locale('en') : const Locale('my'),
  );

  Future<void> setLocale(Locale next) async {
    _selected = true;
    state = next;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_localePrefKey, next.languageCode);
  }
}

final localeProvider = NotifierProvider<LocaleNotifier, Locale>(
  LocaleNotifier.new,
);

final gedLocaleProvider = NotifierProvider<LocaleNotifier, Locale>(
  () => LocaleNotifier(defaultLocale: const Locale('en')),
);

class AppLocalizations {
  const AppLocalizations(this.locale);

  final Locale locale;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations) ??
        const AppLocalizations(Locale('my'));
  }

  bool get isBurmese => locale.languageCode == 'my';

  String _pick(String my, String en) => isBurmese ? my : en;

  // Auth
  String get appName => _pick('JLPT N5 မြန်မာ', 'JLPT N5 Prep');
  String get toggleLanguageLabel => _pick('EN', 'မြန်မာ');
  String get welcome => _pick('ကြိုဆိုပါတယ်', 'Welcome');
  String get welcomeBack => _pick('ပြန်လည်ကြိုဆိုပါတယ်', 'Welcome back');
  String get gedSignUpIntro => _pick(
    'အကောင့်ဖွင့်ပြီး အရည်အချင်းစစ်ကို အခမဲ့ ဖြေဆိုပါ။',
    'Create an account to take your free diagnostic.',
  );
  String get gedSignInIntro => _pick(
    'သင်၏ လေ့လာမှုကို ဆက်လုပ်ရန် အကောင့်ဝင်ပါ။',
    'Sign in to pick up where you left off.',
  );
  String get emailLabel => _pick('အီးမေးလ်', 'Email');
  String get passwordLabel => _pick('စကားဝှက်', 'Password');
  String get showPasswordLabel => _pick('စကားဝှက်ပြ', 'Show password');
  String get hidePasswordLabel => _pick('စကားဝှက်ဖျောက်', 'Hide password');
  String get signIn => _pick('ဝင်မည်', 'Sign in');
  String get signUp => _pick('အကောင့်ဖွင့်မည်', 'Sign up');
  String get continueWithGoogle =>
      _pick('Google ဖြင့် ဝင်မည်', 'Continue with Google');
  String get switchToSignUp =>
      _pick('အကောင့်မရှိဘူးလား? ဖွင့်မည်', 'New here? Sign up');
  String get switchToSignIn =>
      _pick('အကောင့်ရှိပြီးလား? ဝင်မည်', 'Have an account? Sign in');
  String get authFieldsRequired =>
      _pick('အီးမေးလ်နှင့် စကားဝှက် ထည့်ပါ။', 'Enter your email and password.');
  String get forgotPassword =>
      _pick('စကားဝှက် မေ့နေပါသလား။', 'Forgot password?');
  String get resetPassword =>
      _pick('စကားဝှက် ပြန်သတ်မှတ်ရန်', 'Reset password');
  String get sendResetCode => _pick('ကုဒ် ပို့ရန်', 'Send code');
  String get resendResetCode => _pick('ကုဒ် ထပ်ပို့ရန်', 'Resend code');
  String get changeResetEmail => _pick('အီးမေးလ် ပြောင်းရန်', 'Change email');
  String get resetCodeLabel => _pick('အီးမေးလ်ကုဒ်', 'Email code');
  String get verifyResetCode => _pick('ကုဒ် စစ်ဆေးရန်', 'Verify code');
  String get resetCodeSent => _pick(
    'ဤအီးမေးလ်ဖြင့် အကောင့်ရှိပါက ပြန်သတ်မှတ်ရန် ကုဒ်ရပါမည်။',
    'If an account exists for this email, you’ll receive a reset code.',
  );
  String get invalidResetCode => _pick(
    'ကုဒ် မှားနေသည် သို့မဟုတ် သက်တမ်းကုန်နေသည်။ ထပ်စမ်းပါ သို့မဟုတ် ကုဒ်အသစ် တောင်းပါ။',
    'This code is incorrect or expired. Try again or request a new code.',
  );
  String get newPasswordLabel => _pick('စကားဝှက်အသစ်', 'New password');
  String get confirmPasswordLabel =>
      _pick('စကားဝှက်အသစ် ထပ်ရိုက်ပါ', 'Confirm new password');
  String get passwordsDoNotMatch =>
      _pick('စကားဝှက်နှစ်ခု မတူပါ။', 'Passwords don’t match.');
  String get saveNewPassword =>
      _pick('စကားဝှက်အသစ် သိမ်းရန်', 'Save new password');
  String get passwordResetComplete => _pick(
    'စကားဝှက် ပြောင်းပြီးပါပြီ။ စကားဝှက်အသစ်ဖြင့် ဝင်ပါ။',
    'Password updated. Sign in with your new password.',
  );
  String get passwordResetFailed => _pick(
    'လုပ်ဆောင်၍ မရပါ။ ထပ်စမ်းကြည့်ပါ။',
    'Couldn’t complete the request. Try again.',
  );
  String get resetRateLimited =>
      _pick('ခဏစောင့်ပြီး ထပ်စမ်းကြည့်ပါ။', 'Wait a moment and try again.');
  String get fieldRequired =>
      _pick('ဤအကွက်ကို ဖြည့်ပါ။', 'Fill in this field.');
  String get resendConfirmation => _pick(
    'အတည်ပြုအီးမေးလ် ထပ်ပို့ရန်',
    'Resend confirmation email',
  );
  String authFeedback(String? code) => switch (code) {
    'check_email' || 'email_not_confirmed' => _pick(
      'အီးမေးလ်ထဲက လင့်ခ်ကို နှိပ်ပြီးနောက် ဝင်ပါ။',
      'Check your email for the confirmation link, then sign in.',
    ),
    'over_email_send_rate_limit' || 'over_request_rate_limit' => _pick(
      'တောင်းဆိုမှု များလွန်းနေပါသည်။ ခဏစောင့်ပြီး ထပ်စမ်းပါ။',
      'Too many requests. Wait a while before trying again.',
    ),
    'email_address_not_authorized' || 'confirmation_failed' => _pick(
      'အတည်ပြုအီးမေးလ် ပို့မရပါ။ အကူအညီ တောင်းပါ။',
      'We couldn’t send the confirmation email. Please contact support.',
    ),
    'invalid_credentials' => _pick(
      'အီးမေးလ် သို့မဟုတ် စကားဝှက် မမှန်ပါ။',
      'The email or password is incorrect.',
    ),
    'weak_password' => _pick(
      'ပိုမိုခိုင်မာသော စကားဝှက်ကို ရွေးပါ။',
      'Choose a stronger password.',
    ),
    _ => _pick(
      'အကောင့် ဝင်မရပါ။ ပြန်စမ်းကြည့်ပါ။',
      'Couldn’t sign in. Try again.',
    ),
  };
  String get supabaseNotConfigured =>
      _pick('ဆာဗာ မချိတ်ရသေးပါ။', 'Server not set up yet.');

  // Tabs & screens
  String get tabPractice => _pick('လေ့ကျင့်', 'Practice');
  String get tabReview => _pick('ပြန်လေ့ကျင့်', 'Review');
  String get tabMockTest => _pick('စာမေးပွဲ', 'Mock');
  String get tabStudyHub => _pick('လေ့လာ', 'Study');
  String get tabProfile => _pick('ပရိုဖိုင်', 'Profile');
  String get profileTitle => _pick('ပရိုဖိုင်', 'Profile');
  String get mistakeBank => _pick('အမှားများ', 'Mistakes');
  String get mockTestTitle => _pick('N5 စာမေးပွဲ', 'Mock test');
  String get mockTestResult => _pick('ရလဒ်', 'Result');
  String get onboardingTitle => _pick('အစီအစဉ်', 'Your plan');

  // Skills — short forms everywhere (segmented controls, bars, chips)
  String get vocabSkill => _pick('ဝေါဟာရ', 'Vocab');
  String get grammarSkill => _pick('သဒ္ဒါ', 'Grammar');
  String get readingSkill => _pick('စာဖတ်', 'Reading');
  String get readingTextSize => _pick('စာသားအရွယ်အစား', 'Text size');
  String readingSizeOption(String size) => switch (size) {
    'XS' => _pick('အလွန်သေး', 'Extra small'),
    'SM' => _pick('သေး', 'Small'),
    'MD' => _pick('အလယ်အလတ်', 'Medium'),
    _ => _pick('ကြီး', 'Large'),
  };
  String get listeningSkill => _pick('နားထောင်', 'Listen');
  String get allSkillsFilter => _pick('အားလုံး', 'All');

  // Study plan
  String get studyPlanHeader => _pick('အစီအစဉ်', 'Study plan');
  String get studyPlanSaveFailed =>
      _pick('အစီအစဉ် သိမ်းမရပါ', 'Couldn’t save your study plan');
  String get examDateLabel => _pick('စာမေးပွဲရက်', 'Exam date');
  String get dailyGoalLabel => _pick('နေ့စဉ်ပန်းတိုင်', 'Daily goal');
  String get dailyGoalPrompt => _pick('တစ်နေ့လျှင် မိနစ်', 'Minutes a day');
  String get dailyLessonsLabel =>
      _pick('တစ်နေ့လျှင် သင်ခန်းစာ', 'Lessons a day');
  String get saveAndContinue => _pick('သိမ်းပြီး စတင်မည်', 'Save and start');
  String get goalScoreLabel => _pick('ပန်းတိုင်', 'Goal');
  String get daysUntilExamShort => _pick('ရက်ကျန်', 'days left');
  String get notSetLabel => _pick('မသတ်မှတ်', 'Not set');
  String get adjustPlanLabel => _pick('ပြင်ရန်', 'Edit plan');

  // Practice hub
  String get predictedN5ScoreLabel =>
      _pick('ခန့်မှန်းရမှတ်', 'Predicted score');
  String get topFocusAreaTitle => _pick('အာရုံစိုက်', 'Focus');
  String get modeInstantExplain => _pick('ရှင်းချက်', 'Explain');
  String get modeTimedDrill => _pick('အချိန်နှင့်', 'Timed');
  String get startPracticeCta => _pick('စတင်မည်', 'Start practice');
  String get practiceAllSkillsLabel => _pick('ကဏ္ဍအားလုံး', 'All skills');
  String practiceFocusAction(String skill) =>
      _pick('$skill လေ့ကျင့်ရန်', 'Practice $skill');
  String practiceQuestionCount(int count) => _pick(
    'မေးခွန်း $count ခု',
    '$count ${count == 1 ? 'question' : 'questions'}',
  );
  String practiceTimeLimit(int minutes, int seconds) {
    final time = '$minutes:${seconds.toString().padLeft(2, '0')}';
    return _pick('အချိန် $time', '$time limit');
  }

  String get practicePreparingLabel =>
      _pick('မေးခွန်းများ ပြင်ဆင်နေသည်…', 'Preparing questions…');
  String get practiceNoQuestions => _pick(
    'ကိုက်ညီသော မေးခွန်းမရှိသေးပါ။ ကဏ္ဍပြောင်း၍ စမ်းကြည့်ပါ။',
    'No matching questions. Try another skill or try again.',
  );
  String get practiceScoreNeedsAnswers => _pick(
    'ရမှတ်ခန့်မှန်းရန် ကဏ္ဍတိုင်းမှ မေးခွန်းများ ဖြေကြည့်ပါ။',
    'Practice each skill to get a score estimate.',
  );
  String get skillSectionLabel => _pick('ကဏ္ဍ', 'Skill');
  String get modeSectionLabel => _pick('ပုံစံ', 'Mode');
  String get loadFailedLabel =>
      _pick('မဖွင့်ရပါ။ ပြန်ကြိုးစားပါ။', "Couldn't load. Try again.");
  String get retryAction => _pick('ပြန်ကြိုးစားမည်', 'Try again');
  String get reorderPlaceholder => _pick('သင့်ဝါကျ', 'Your sentence');
  String get noQuestionsCachedHint =>
      _pick('မေးခွန်း မရှိသေးပါ', 'No questions downloaded yet');
  String get minutesUnit => _pick('မိနစ်', 'min');
  String get lessonsCompletedLabel => _pick('သင်ခန်း', 'lessons');
  String get lessonsPerDayLabel => _pick('သင်ခန်း/နေ့', 'lessons/day');
  String get streakDays => _pick('ရက်ဆက်', 'day streak');

  // Lesson
  String get checkAnswer => _pick('စစ်မည်', 'Check');
  String get correctFeedback => _pick('မှန်သည်', 'Correct');
  String get wrongFeedback => _pick('မမှန်ပါ', 'Not quite');
  String get nextQuestion => _pick('ဆက်မည်', 'Continue');
  String get previousQuestion => _pick('နောက်သို့', 'Back');
  String get finishLesson => _pick('ပြီးမည်', 'Finish');
  String get tapWordsHint => _pick('အစဉ်လိုက် နှိပ်ပါ', 'Tap in order');
  String get clearWords => _pick('ရှင်းမည်', 'Clear');
  String get playAudio => _pick('ဖွင့်မည်', 'Play');
  String get pauseAudio => _pick('ခဏရပ်မည်', 'Pause');
  String get cancelAudioLoading =>
      _pick('အသံဖွင့်ခြင်း ပယ်ဖျက်မည်', 'Cancel loading');
  String get audioLoadFailed => _pick(
    'အသံ ဖွင့်မရပါ။ ပြန်စမ်းကြည့်ပါ။',
    'Audio couldn’t load. Try again.',
  );
  String get kanjiTypeLabel => _pick('ခန်းဂျိ ရိုက်ထည့်ရန်', 'Type kanji');
  String get kanjiDrawLabel => _pick('ခန်းဂျိ ရေးရန်', 'Draw kanji');
  String get noAudioAvailable => _pick('အသံ မရှိပါ', 'No audio');
  String get lessonComplete => _pick('ပြီးပါပြီ', 'Done');
  String get closeAction => _pick('ပိတ်မည်', 'Close');
  String get attemptSaveFailed =>
      _pick('အဖြေမှတ်တမ်း သိမ်းမရပါ', 'Couldn’t save this attempt');
  String get lessonSaveFailed =>
      _pick('သင်ခန်းစာမှတ်တမ်း သိမ်းမရပါ', 'Couldn’t save lesson progress');
  String get lessonTimeUp => _pick('အချိန်ပြည့်ပါပြီ', 'Time is up');
  String lessonTimeRemaining(int seconds) =>
      _pick('$seconds စက္ကန့် ကျန်ပါသည်', '$seconds seconds remaining');
  String get leaveLessonTitle =>
      _pick('သင်ခန်းစာမှ ထွက်မည်လား', 'Leave lesson?');
  String get leaveSessionAction => _pick('ထွက်မည်', 'Leave');
  String get leaveSessionMessage => _pick(
    'ထွက်ပါက ဤအကြိမ်ကို အစမှ ပြန်စရပါမည်။',
    'You’ll have to start this session again.',
  );
  String get accuracyLabel => _pick('မှန်ကန်မှု', 'Accuracy');
  String get recentProgressLabel =>
      _pick('မကြာသေးမီ တိုးတက်မှု', 'Recent progress');
  String get todayStudyLabel => _pick('ယနေ့ လေ့လာမှု', 'Today’s study');
  String get xpEarnedLabel => _pick('XP', 'XP');
  String get backToHome => _pick('ပင်မ', 'Home');
  String get noQuestionsInLesson =>
      _pick('မေးခွန်း မရှိသေးပါ', 'No questions yet');
  String get learnPhaseLabel => _pick('သင်ယူ', 'Learn');
  String get learnPreviousCard => _pick('နောက်သို့', 'Back');
  String get learnNextCard => _pick('ရှေ့သို့', 'Next');
  String get hintLabel => _pick('အကြံ', 'Hint');
  String get hideHintLabel => _pick('ဖျောက်မည်', 'Hide');
  String get undoLabel => _pick('ပြန်ဆုတ်မည်', 'Undo');
  String get eliminateOptionLabel => _pick('ပယ်ဖျက်မည်', 'Eliminate');
  String get restoreOptionLabel => _pick('ပြန်ဖွင့်မည်', 'Restore');

  // Mistakes
  String get dueForReview => _pick('ပြန်လေ့ကျင့်ရန်', 'due');
  String get startReview => _pick('ပြန်လေ့ကျင့်မည်', 'Review');
  String get noMistakesDue => _pick('မလိုသေးပါ', 'Nothing due');
  String get upcomingReviews => _pick('နောက်မှ', 'Later');

  // Mock test
  String get startMockTest => _pick('စတင်မည်', 'Start test');
  String get submitConfirmTitle => _pick('တင်မည်လား?', 'Submit test?');
  String get submitMockTest => _pick('တင်မည်', 'Submit');
  String get noCachedQuestionsForMock =>
      _pick('စာမေးပွဲမေးခွန်း မရှိသေးပါ', 'No mock questions available');
  String get leaveMockTitle => _pick('စာမေးပွဲမှ ထွက်မည်လား', 'Leave test?');
  String get mockSubmitFailed => _pick(
    'အဖြေများကို မတင်နိုင်သေးပါ။ ပြန်ကြိုးစားနိုင်ပါသည်။',
    'Couldn’t submit. Your answers are ready to retry.',
  );
  String get firstMockFreeBadge =>
      _pick('ပထမစာမေးပွဲ အခမဲ့', 'First test free');
  String get mockPracticeTargetMet =>
      _pick('လေ့ကျင့်မှုပန်းတိုင် ပြည့်မီသည်', 'Practice target met');
  String get mockBelowPracticeTarget =>
      _pick('လေ့ကျင့်မှုပန်းတိုင် မပြည့်မီသေးပါ', 'Below practice target');
  String get mockEstimateNote => _pick(
    'လေ့ကျင့်ရမှတ် ခန့်မှန်းချက်။ JLPT တွင် တွက်ချက်ထားသောရမှတ်နှင့် အပိုင်းအလိုက် အနည်းဆုံးရမှတ်များကို သုံးသည်။',
    'Practice estimate. The JLPT uses scaled scores and section minimums.',
  );
  String get weakConceptsGuidesTitle => _pick('အားနည်းချက်', 'Weak spots');
  String get missedQuestionsTitle => _pick('မှားသည်များ', 'Missed');
  String get yourAnswerLabel => _pick('သင့်အဖြေ', 'Your answer');
  String get correctAnswerLabel => _pick('အဖြေမှန်', 'Answer');
  String get whyExplanationLabel => _pick('အကြောင်း', 'Why');
  String get studyConceptLabel => _pick('လေ့လာမည်', 'Learn this');
  String get practiceMissedLabel => _pick('ပြန်ဖြေမည်', 'Retry missed');
  String get openMistakeBankCta => _pick('အမှားများ', 'Mistakes');
  String get pacingLabel => _pick('အချိန်စီမံမှု', 'Pacing');
  String get onPaceLabel => _pick('အချိန်မီ', 'On pace');
  String get pacingAvgPrefix => _pick('ပျမ်းမျှ', 'Avg');
  String get pacingAvgSuffix => _pick('စက္ကန့်', 's/Q');
  String get slowLabel => _pick('ခု နှေးသည်', 'slow');
  String get questionNavigatorLabel => _pick('မေးခွန်း', 'Questions');
  String questionPosition(int number, int total) =>
      _pick('မေးခွန်း $number / $total', 'Question $number of $total');
  String get questionsLabel => _pick('မေးခွန်း', 'questions');
  String get currentLabel => _pick('လက်ရှိ', 'Current');
  String get flagForReviewLabel => _pick('မှတ်သားရန်', 'Flag');
  String get flaggedLabel => _pick('မှတ်သားပြီး', 'Flagged');
  String get answeredLabel => _pick('ဖြေပြီး', 'Answered');
  String get unansweredLabel => _pick('မဖြေရသေး', 'Unanswered');
  String get mockHistoryTitle => _pick('မှတ်တမ်း', 'History');
  String get quickMockLabel => _pick('အမြန် · 20Q · 15m', '20Q (15 min)');
  String get fullMockLabel => _pick('အပြည့် · 91Q · 90m', '91Q (90 min)');
  String get n5SectionVocab => _pick('ဝေါဟာရ', 'Vocab');
  String get n5SectionGrammarReading =>
      _pick('သဒ္ဒါ + စာဖတ်', 'Grammar & reading');
  String get n5SectionListening => _pick('နားထောင်', 'Listen');

  // Study hub
  String get strategyGuidesTitle => _pick('လမ်းညွှန်များ', 'Guides');
  String get vocabBankTitle => _pick('ဝေါဟာရဘဏ်', 'Vocab');
  String get vocabSearchPlaceholder => _pick('ဝေါဟာရ ရှာရန်', 'Search vocab');
  String get noVocabMatches => _pick('ရှာမတွေ့ပါ', 'No matches');
  String get trapNoteLabel => _pick('ထောင်ချောက်', 'Trap');

  // Pro / paywall
  String get paywallDefaultHeadline => _pick('Pro ရယူရန်', 'Go Pro');
  String get paywallHeadlineUnlockMocks =>
      _pick('မော့ခ်အပြည့် ဖွင့်ရန်', 'Unlock full mocks');
  List<String> get paywallFeatures => [
    _pick('မော့ခ်စာမေးပွဲ အကန့်အသတ်မရှိ', 'Unlimited mock tests'),
    _pick('အားနည်းချက် လေ့ကျင့်ခန်း', 'Drills for weak spots'),
    _pick('အဖြေတိုင်း ရှင်းလင်းချက်', 'Explanation for every answer'),
  ];
  String get subscribeToPro => _pick('Pro စာရင်းသွင်းမည်', 'Subscribe to Pro');
  String get restorePurchasesLabel =>
      _pick('ဝယ်ယူမှု ပြန်ယူရန်', 'Restore purchases');
  String get notNowLabel => _pick('နောက်မှ', 'Later');
  String get upgradeToPro => _pick('Pro သို့ အဆင့်မြှင့်မည်', 'Upgrade to Pro');
  String get diagnosticCompleteTitle =>
      _pick('စစ်ဆေးပြီးပါပြီ', 'Diagnostic done');

  // Profile
  String get guestAccount => _pick('ဧည့်သည်', 'Guest');
  String get authenticatedAccount => _pick('အကောင့်ဝင်ပြီး', 'Signed in');
  String get preferencesHeader => _pick('ဆက်တင်များ', 'Settings');
  String get appearanceLabel => _pick('အသွင်အပြင်', 'Appearance');
  String get themeLabel => _pick('အပြင်အဆင်', 'Theme');
  String get systemThemeLabel => _pick('စက်အတိုင်း', 'System');
  String get lightThemeLabel => _pick('အလင်း', 'Light');
  String get darkThemeLabel => _pick('အမှောင်', 'Dark');
  String get themeSaveFailed =>
      _pick('အပြင်အဆင်ကို သိမ်း၍မရပါ။', 'Couldn’t save the theme.');
  String get languageLabel => _pick('ဘာသာစကား', 'Language');
  String get currentLanguageName => _pick('မြန်မာ', 'English');
  String get accountHeader => _pick('အကောင့်', 'Account');
  String get signOut => _pick('ထွက်မည်', 'Sign out');
  String get signOutConfirmTitle => _pick('ထွက်မည်လား', 'Sign out?');
  String get signOutConfirmBody => _pick(
    'မှတ်တမ်းကို စက်ထဲတွင် သိမ်းထားမည်။',
    'Progress stays on this device.',
  );
  String get signOutFailed =>
      _pick('အကောင့်မှ ထွက်၍မရပါ။', 'Couldn’t sign out. Try again.');
  String get deleteAccount => _pick('အကောင့် ဖျက်ရန်', 'Delete account');
  String get deleteAccountConfirmTitle =>
      _pick('အကောင့်ကို ဖျက်မည်လား။', 'Delete your account?');
  String get deleteAccountConfirmBody => _pick(
    'အကောင့်နှင့် လေ့လာမှုမှတ်တမ်းကို အပြီးတိုင် ဖျက်ပါမည်။ အက်ပ်စတိုးတွင် စာရင်းသွင်းထားပါက ထိုစတိုးတွင် သီးခြား ပယ်ဖျက်ပါ။',
    'This permanently deletes your account and study progress. Cancel any active subscription separately in the store where you subscribed.',
  );
  String get deleteStudyAccountConfirmBody => _pick(
    'အကောင့်နှင့် လေ့လာမှုမှတ်တမ်းကို အပြီးတိုင် ဖျက်ပါမည်။',
    'This permanently deletes your account and study progress.',
  );
  String get deleteAccountFailed => _pick(
    'အကောင့် ဖျက်၍မရပါ။ ထပ်စမ်းပါ။',
    'Couldn’t delete your account. Try again.',
  );
  String get subscriptionHeader => _pick('စာရင်းသွင်းမှု', 'Subscription');
  String get subscriptionStatus => _pick('အခြေအနေ', 'Status');
  String get subscriptionFree => _pick('အခမဲ့', 'Free');
  String get subscriptionChecking => _pick('စစ်ဆေးနေသည်', 'Checking…');
  String get subscriptionUnknown =>
      _pick('စစ်ဆေး၍မရပါ', 'Couldn’t check status');
  String get manageSubscription =>
      _pick('စာရင်းသွင်းမှု စီမံရန်', 'Manage subscription');
  String get supportAndLegal =>
      _pick('အကူအညီနှင့် မူဝါဒများ', 'Support & Legal');
  String get contactSupport => _pick('အကူအညီ ရယူရန်', 'Contact support');
  String get privacyPolicy =>
      _pick('ကိုယ်ရေးအချက်အလက် မူဝါဒ', 'Privacy policy');
  String get termsOfService =>
      _pick('အသုံးပြုမှု စည်းကမ်းချက်များ', 'Terms of service');
  String get settingsLinkUnavailable => _pick('မရရှိနိုင်သေးပါ', 'Unavailable');
  String get settingsLinkFailed =>
      _pick('လင့်ခ်ကို ဖွင့်၍မရပါ။', 'Couldn’t open the link.');
  String get cancelLabel => _pick('မလုပ်ပါ', 'Cancel');

  // Report
  String get reportProblemTitle => _pick('တိုင်ကြားရန်', 'Report');
  String get reportReasonWrongAnswer => _pick('အဖြေမှား', 'Wrong answer');
  String get reportReasonUnclearBurmese =>
      _pick('မြန်မာ မရှင်းပါ', 'Unclear Burmese');
  String get reportReasonAudioIssue => _pick('အသံ', 'Audio');
  String get reportReasonTypo => _pick('စာလုံးမှား', 'Typo');
  String get reportReasonOther => _pick('အခြား', 'Other');
  String get reportNoteHint =>
      _pick('အသေးစိတ် ရေးနိုင်သည်', 'Details (optional)');
  String get submitReport => _pick('ပေးပို့မည်', 'Send report');
  String get reportSubmitted =>
      _pick('ကျေးဇူးပါ။ ပြင်ပေးမည်။', "Thanks — we'll fix it.");
  String get reportFailed =>
      _pick('မပေးပို့ရပါ။ အင်တာနက်စစ်ပါ။', "Couldn't send. Check connection.");
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) =>
      locale.languageCode == 'my' || locale.languageCode == 'en';

  @override
  Future<AppLocalizations> load(Locale locale) async =>
      AppLocalizations(locale);

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) =>
      false;
}
