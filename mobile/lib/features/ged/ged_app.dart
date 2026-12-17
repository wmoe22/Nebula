import 'dart:async';
import 'dart:math' show Random, pi;

import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/foundation.dart' show listEquals, Uint8List;
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/theme_mode_controller.dart';
import '../../core/widgets/home_dock.dart';
import '../../core/widgets/ios_components.dart';
import '../profile/profile_sections.dart';
import '../profile/settings_screen.dart';
import 'catalog/ged_catalog.dart';
import 'catalog/ged_source.dart';
import 'classification/review_page.dart';
import 'catalog/ged_reference_preview.dart';
import 'presentation/ged_passage.dart';
import 'progress/ged_progress.dart';
import 'progress/ged_exposure_sync.dart';
import 'reminders/ged_reminders.dart';
import 'practice/ged_saved_run.dart';
import 'practice/ged_set_selection.dart';

part 'presentation/ged_figure.dart';
part 'practice/ged_interactive_response.dart';
part 'practice/ged_practice_page.dart';
part 'practice/ged_practice_session.dart';
part 'study/ged_study_plan.dart';
part 'presentation/ged_tab_pages.dart';
part 'study/ged_topic_feedback.dart';
part 'study/ged_unit_rates.dart';

extension on AppLocalizations {
  String _gedCopy(String english, String burmese) =>
      isBurmese ? burmese : english;
}

class GedPrepApp extends ConsumerWidget {
  const GedPrepApp({super.key, this.home});

  final Widget? home;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(gedLocaleProvider);
    final isBurmese = locale.languageCode == 'my';
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GED Prep',
      theme: AppTheme.light(isBurmese: isBurmese),
      darkTheme: AppTheme.dark(isBurmese: isBurmese),
      themeMode: ref.watch(themeModeProvider).value ?? ThemeMode.system,
      locale: locale,
      supportedLocales: const [Locale('en'), Locale('my')],
      localizationsDelegates: const [
        AppLocalizationsDelegate(),
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: home ?? const GedHomePage(),
    );
  }
}

extension on GedSubject {
  String get title => switch (this) {
    GedSubject.math => 'Mathematical Reasoning',
    GedSubject.languageArts => 'Reasoning Through Language Arts',
    GedSubject.socialStudies => 'Social Studies',
    GedSubject.science => 'Science',
  };

  String get shortTitle => switch (this) {
    GedSubject.math => 'Math',
    GedSubject.languageArts => 'Language Arts',
    GedSubject.science => 'Science',
    GedSubject.socialStudies => 'Social Studies',
  };
}

class GedHomePage extends StatefulWidget {
  const GedHomePage({super.key, this.accountId, this.email, this.displayName});

  final String? accountId;
  final String? email;
  final String? displayName;

  @override
  State<GedHomePage> createState() => _GedHomePageState();
}

enum _GedTab {
  practice(HomeDockTab.practice),
  review(HomeDockTab.review),
  study(HomeDockTab.study),
  profile(HomeDockTab.profile),
  classify(HomeDockTab.test);

  const _GedTab(this.dockTab);

  final HomeDockTab dockTab;

  String label(AppLocalizations l10n) => switch (this) {
    _GedTab.practice => l10n.tabPractice,
    _GedTab.review => l10n.tabReview,
    _GedTab.study => l10n.tabStudyHub,
    _GedTab.profile => l10n.tabProfile,
    _GedTab.classify => 'Classify',
  };
}

String _practiceKey(GedSet set, String? topic) =>
    'practice/${set.subject.name}/${topic ?? ''}';

typedef _TestOption = ({
  GedSet set,
  List<GedQuestion> questions,
  GedSavedRun? saved,
  bool review,
});

typedef _GedContent = ({List<GedSet> sets, List<GedDiagnosticItem> diagnostic});

class _GedHomePageState extends State<GedHomePage> {
  static const _tabs = [
    _GedTab.practice,
    _GedTab.review,
    _GedTab.study,
    _GedTab.profile,
    if (bool.fromEnvironment('GED_OWNER_REVIEW')) _GedTab.classify,
  ];
  _GedTab _tab = _GedTab.practice;
  GedSubject? _practiceSubject;
  bool _opening = false;
  Future<_GedContent>? _catalog;
  List<GedSet> _loadedSets = const [];
  Future<void> _pendingSave = Future.value();
  GedProgress _progress = const GedProgress();
  late final _exposureSync = GedExposureSync(widget.accountId);
  Future<void>? _refreshingExposure;

  Future<void> _mergeExposure() async {
    final remote = await _exposureSync.refresh();
    if (!mounted) return;
    if (!_progress.exposed.containsAll(remote)) {
      _save(_progress.copyWith(exposed: {..._progress.exposed, ...remote}));
    }
    unawaited(_exposureSync.upload(_progress.exposed));
  }

  Future<void> _refreshExposure() =>
      _refreshingExposure ??= _mergeExposure().whenComplete(() {
        _refreshingExposure = null;
      });

  bool _offeringDiagnostic = false;
  bool _saveFailed = false;

  StreamSubscription<void>? _reminderTaps;
  AppLifecycleListener? _reminderLifecycle;
  Locale? _reminderLocale;
  bool _progressLoaded = false;
  (bool, int, DateTime?)? _savedReminderPlan;

  (bool, int, DateTime?) _reminderPlan(GedProgress progress) =>
      (progress.remindersEnabled, progress.reminderMinutes, progress.examDate);
  bool _changingReminders = false;
  bool _remindersFailed = false;

  @override
  void initState() {
    super.initState();
    if (!GedReminders.supported) return;
    _reminderLifecycle = AppLifecycleListener(
      onResume: () {
        if (_progressLoaded) unawaited(_syncReminders());
      },
    );
    _reminderTaps = GedReminders.instance.taps.listen((_) {
      unawaited(_openReminderPractice());
    });
  }

  Future<void> _openReminderPractice() async {
    final content = await _catalog;
    if (content == null ||
        content.sets.isEmpty ||
        !mounted ||
        !GedReminders.instance.takePracticeRequest() ||
        !_progress.remindersEnabled) {
      return;
    }
    Navigator.of(context).popUntil((route) => route.isFirst);
    setState(() => _tab = _GedTab.practice);
    final focus = _practiceFocus(content.sets, _progress);
    if (focus != null && focus.retry != null) {
      _retryQuestion(focus.set, focus.retry!);
    } else {
      await _startPractice(focus?.set ?? content.sets.first, focus?.topic);
    }
  }

  @override
  void dispose() {
    _reminderLifecycle?.dispose();
    unawaited(_reminderTaps?.cancel());
    super.dispose();
  }

  Future<void> _syncReminders() async {
    if (!GedReminders.supported) return;
    var failed = false;
    try {
      await GedReminders.instance.synchronize(
        _progress,
        burmese: _reminderLocale?.languageCode == 'my',
      );
    } catch (_) {
      failed = true;
    }
    if (mounted && _remindersFailed != failed) {
      setState(() => _remindersFailed = failed);
    }
  }

  Future<void> _changeReminders(bool enabled) async {
    if (_changingReminders) return;
    if (!enabled) {
      _save(_progress.copyWith(remindersEnabled: false));
      return;
    }
    setState(() => _changingReminders = true);
    final l10n = AppLocalizations.of(context);
    try {
      final allowed = await GedReminders.instance.requestPermission();
      if (!mounted) return;
      if (allowed) {
        _save(_progress.copyWith(remindersEnabled: true));
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n._gedCopy(
                'Allow GED Prep notifications in your device settings.',
                'စက်၏ ဆက်တင်များတွင် GED Prep အသိပေးချက်များကို ခွင့်ပြုပါ။',
              ),
            ),
          ),
        );
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            l10n._gedCopy(
              'Could not enable reminders. Try again.',
              'သတိပေးချက်များ ဖွင့်၍မရပါ။ ထပ်စမ်းပါ။',
            ),
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => _changingReminders = false);
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final locale = Localizations.localeOf(context);
    if (_reminderLocale != locale) {
      _reminderLocale = locale;
      if (_progressLoaded) unawaited(_syncReminders());
    }
    _catalog ??= _load();
  }

  Future<_GedContent> _load() async {
    final (sets, progress) = await (
      ProviderScope.containerOf(
        context,
        listen: false,
      ).read(gedSourceProvider).load(),
      loadGedProgress(widget.accountId),
    ).wait;
    final diagnostic = buildGedDiagnostic(sets);
    if (mounted &&
        diagnostic.isNotEmpty &&
        widget.accountId != null &&
        !progress.diagnosticOffered) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !GedReminders.instance.hasPracticeRequest) {
          unawaited(_offerDiagnostic(diagnostic));
        }
      });
    }
    if (mounted) {
      _loadedSets = sets;
      _progress = progress;
      _savedReminderPlan = _reminderPlan(progress);
      _progressLoaded = true;
      unawaited(_refreshExposure());
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) unawaited(_openReminderPractice());
      });
      unawaited(_syncReminders());
    }
    const order = [
      GedSubject.math,
      GedSubject.languageArts,
      GedSubject.science,
      GedSubject.socialStudies,
    ];
    return (
      sets: [
        for (final subject in order)
          ...sets.where((set) => set.subject == subject),
      ],
      diagnostic: diagnostic,
    );
  }

  void _save(GedProgress progress) {
    final accountId = widget.accountId;
    if (progress.exposed.length > _progress.exposed.length) {
      unawaited(_exposureSync.upload(progress.exposed));
    }
    setState(() => _progress = progress);
    _pendingSave = _pendingSave.then((_) async {
      if (!identical(_progress, progress)) return;
      try {
        await progress.save(accountId);
        if (mounted && _saveFailed) setState(() => _saveFailed = false);
        final reminderPlan = _reminderPlan(progress);
        if (mounted &&
            _savedReminderPlan != reminderPlan &&
            identical(_progress, progress)) {
          _savedReminderPlan = reminderPlan;
          unawaited(_syncReminders());
        }
      } catch (_) {
        if (mounted && !_saveFailed) setState(() => _saveFailed = true);
      }
    });
  }

  Future<void> _offerDiagnostic(List<GedDiagnosticItem> diagnostic) async {
    if (_offeringDiagnostic ||
        _progress.diagnosticOffered ||
        _progress.diagnosticCompleted) {
      return;
    }
    _offeringDiagnostic = true;
    final l10n = AppLocalizations.of(context);
    final start = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          l10n._gedCopy(
            'Take a free GED diagnostic',
            'အခမဲ့ GED အရည်အချင်းစစ် ဖြေဆိုပါ',
          ),
        ),
        content: Text(
          l10n._gedCopy(
            'Try a short set from available subjects to see how you do. You can also start from Practice later.',
            'ရရှိနိုင်သော ဘာသာရပ်များမှ မေးခွန်းတိုများ ဖြေကြည့်ပါ။ လေ့ကျင့်ခန်းစာမျက်နှာမှလည်း နောက်မှ ဖြေနိုင်ပါသည်။',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n._gedCopy('Skip', 'ကျော်မည်')),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(
              l10n._gedCopy('Start diagnostic', 'အရည်အချင်းစစ် စမည်'),
            ),
          ),
        ],
      ),
    );
    _offeringDiagnostic = false;
    if (!mounted) return;
    _save(_progress.copyWith(diagnosticOffered: true));
    if (start == true) await _startDiagnostic(diagnostic);
  }

  List<GedDiagnosticItem> _diagnosticFor(_GedContent content) {
    if (content.diagnostic.isNotEmpty) return content.diagnostic;
    final saved = _progress.runs['diagnostic'];
    if (saved != null) {
      final byId = {
        for (final set in content.sets)
          for (final q in set.availableQuestions.whereType<GedChoiceQuestion>())
            if (q.solution.isScored)
              q.id: GedDiagnosticItem(question: q, subject: set.subject),
      };
      if (saved.ids.every(byId.containsKey)) {
        return [for (final id in saved.ids) byId[id]!];
      }
    }
    final items = <GedDiagnosticItem>[];
    final assigned = {for (final run in _progress.runs.values) ...run.ids};
    for (final set in content.sets) {
      for (final review in [false, true]) {
        final choices = selectGedSet(
          set,
          exposed: _progress.exposed,
          assigned: assigned,
          limit: 3,
          scoredChoicesOnly: true,
          review: review,
          random: Random(0),
        );
        if (choices.isEmpty) continue;
        for (final q in choices.whereType<GedChoiceQuestion>()) {
          items.add(GedDiagnosticItem(question: q, subject: set.subject));
        }
        break;
      }
    }
    return items;
  }

  Future<void> _startDiagnostic(List<GedDiagnosticItem> items) async {
    final questions = [for (final item in items) item.question];
    const key = 'diagnostic';
    final saved = _progress.runs[key];
    final compatible =
        saved != null &&
        listEquals(saved.ids, questions.map((q) => q.id).toList());
    await _openSession(
      _PracticeSession(
        title: 'GED diagnostic',
        questions: questions,
        diagnostic: items,
      ),
      compatible
          ? _PracticeAttempt.restore(saved, questions)
          : _PracticeAttempt(),
      runKey: key,
    );
  }

  List<GedQuestion> _select(
    GedSet set, {
    required int limit,
    String? topic,
    String? skill,
    bool review = false,
  }) => selectGedSet(
    set,
    exposed: _progress.exposed,
    assigned: {for (final run in _progress.runs.values) ...run.ids},
    topic: topic,
    skill: skill,
    limit: limit,
    review: review,
  );

  Future<void> _startPractice(GedSet set, String? topic) async {
    await _refreshExposure();
    if (!mounted) return;
    final key = _practiceKey(set, topic);
    final saved = _progress.runs[key];
    final byId = {for (final q in set.questions) q.id: q};
    final l10n = AppLocalizations.of(context);
    late final List<GedQuestion> questions;
    late final _PracticeAttempt attempt;
    if (saved != null && saved.ids.every(byId.containsKey)) {
      questions = [for (final id in saved.ids) byId[id]!];
      attempt = _PracticeAttempt.restore(saved, questions);
    } else {
      if (saved != null) {
        _save(_progress.copyWith(runs: {..._progress.runs}..remove(key)));
      }
      // Offer the actual number that fits, keeping passage groups together.
      final options = <({List<GedQuestion> questions, bool review})>[];
      for (final limit in [5, 10, 20]) {
        final fresh = _select(set, topic: topic, limit: limit);
        if (fresh.isNotEmpty &&
            !options.any((option) => option.questions.length == fresh.length)) {
          options.add((questions: fresh, review: false));
        }
      }
      final review = _select(set, topic: topic, limit: 20, review: true);
      if (review.isNotEmpty) options.add((questions: review, review: true));

      final choice = await showDialog<int>(
        context: context,
        builder: (context) => SimpleDialog(
          title: Text(
            options.isEmpty
                ? l10n._gedCopy(
                    'No sets available',
                    'လေ့ကျင့်ရန် အစု မရှိသေးပါ',
                  )
                : l10n._gedCopy(
                    'Choose a practice set',
                    'လေ့ကျင့်ရန် အစုရွေးပါ',
                  ),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                options.any((option) => !option.review)
                    ? l10n._gedCopy(
                        'New questions use your history on this device.',
                        'ဤစက်ပေါ်ရှိ မှတ်တမ်းအရ မတွေ့ရသေးသော မေးခွန်းများ။',
                      )
                    : l10n._gedCopy(
                        'No new set is available here. Finish any open sets or choose another topic.',
                        'မေးခွန်းအသစ်အစု မရှိသေးပါ။ လက်ရှိအစုကို ပြီးအောင်ဖြေပါ သို့မဟုတ် အခြားခေါင်းစဉ် ရွေးပါ။',
                      ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            if (options.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
                child: FilledButton(
                  onPressed: () {
                    Navigator.pop(context);
                    setState(() => _tab = _GedTab.study);
                  },
                  child: Text(l10n._gedCopy('Go to Study', 'လေ့လာရန် သွားမည်')),
                ),
              ),
            for (final (i, option) in options.indexed)
              ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.xxl,
                ),
                onTap: () => Navigator.pop(context, i),
                trailing: const Icon(Icons.chevron_right),
                title: Text(
                  option.review
                      ? l10n._gedCopy(
                          'Review familiar questions · ${option.questions.length}',
                          'တွေ့ဖူးသော မေးခွန်းများ · ${option.questions.length}',
                        )
                      : l10n._gedCopy(
                          'New questions · ${option.questions.length}',
                          'မေးခွန်းအသစ် · ${option.questions.length}',
                        ),
                ),
              ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
            ),
          ],
        ),
      );
      if (!mounted || choice == null) return;
      final chosen = options[choice];
      questions = chosen.questions;
      attempt = _PracticeAttempt(review: chosen.review);
    }
    final session = _PracticeSession.practice(
      title: attempt.review
          ? '${topic ?? set.subject.shortTitle} review'
          : topic ?? '${set.subject.shortTitle} practice',
      questions: questions,
      subject: set.subject,
      topic: topic,
    );
    await _openSession(session, attempt, runKey: key);
  }

  Future<bool?> _openSession(
    _PracticeSession session,
    _PracticeAttempt attempt, {
    String? runKey,
  }) async {
    if (_opening || session.questions.isEmpty) return null;
    _opening = true;
    try {
      if (!await _requireConnection(context) || !mounted) return null;
    } finally {
      _opening = false;
    }
    if (session.timeLimit case final Duration limit) {
      attempt.deadline ??= DateTime.now().toUtc().add(limit);
    }
    void checkpoint() {
      if (!mounted) return;
      final question = session.questions[attempt.position];
      final subject =
          session.subject ?? session.diagnostic![attempt.position].subject;
      _save(
        _progress.copyWith(
          exposed: {
            ..._progress.exposed,
            ...gedExposureKeys(subject, question),
          },
          runs: runKey == null
              ? null
              : {
                  ..._progress.runs,
                  runKey: attempt.snapshot(session.questions),
                },
        ),
      );
    }

    checkpoint();
    final completion = await Navigator.of(context).push<_PracticeCompletion>(
      MaterialPageRoute<_PracticeCompletion>(
        builder: (_) => _PracticeScreen(
          session: session,
          attempt: attempt,
          onCheckpoint: checkpoint,
          onSkillCheck: _startUnitRateCheck,
        ),
      ),
    );
    final finished = completion == null ? null : true;
    if (!mounted) return finished;
    if (finished != true && runKey != null) checkpoint();

    final completedDiagnostic = finished == true && session.diagnostic != null;
    final responses = <String, String>{};
    var correct = 0;
    for (final (index, question) in session.questions.indexed) {
      final response = attempt.answerFor(index, question);
      if (response == null) continue;
      if (response != _progress.responses[question.id]) {
        responses[question.id] = response;
      }
      if (completedDiagnostic &&
          question.solution.assess(response) == GedAnswerOutcome.correct) {
        correct++;
      }
    }
    final report = completion?.report;
    if (responses.isNotEmpty || finished == true) {
      _save(
        _progress.copyWith(
          runs: runKey != null && finished == true
              ? ({..._progress.runs}..remove(runKey))
              : null,
          answered: {..._progress.answered, ...responses.keys},
          responses: {..._progress.responses, ...responses},
          diagnosticOffered: completedDiagnostic ? true : null,
          diagnosticCompleted: completedDiagnostic ? true : null,
          diagnosticCorrect: completedDiagnostic ? correct : null,
          diagnosticTotal: completedDiagnostic
              ? session.questions.length
              : null,
          history: report == null ? null : [report, ..._progress.history],
        ),
      );
    }
    return finished;
  }

  void _retryQuestion(GedSet set, GedQuestion question) {
    unawaited(
      _openSession(
        _PracticeSession(
          title: '${set.subject.shortTitle} review',
          questions: [question],
          subject: set.subject,
        ),
        _PracticeAttempt(),
      ),
    );
  }

  Future<void> _startUnitRateCheck(BuildContext source) async {
    await _refreshExposure();
    if (!mounted ||
        !source.mounted ||
        ModalRoute.of(source)?.isCurrent != true) {
      return;
    }
    final math = _loadedSets
        .where((set) => set.subject == GedSubject.math)
        .firstOrNull;
    if (math == null) {
      ScaffoldMessenger.of(source).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(source)._gedCopy(
              "Math practice is unavailable.",
              "သင်္ချာလေ့ကျင့်မှု မရရှိနိုင်ပါ။",
            ),
          ),
        ),
      );
      return;
    }
    final byId = {
      for (final q in math.questions)
        if (q.skill == 'unit-rates' &&
            !q.reserveForTest &&
            !q.isDiagnostic &&
            q.solution.isScored)
          q.id: q,
    };
    final saved = _progress.runs[_unitRateRunKey];
    final resume = saved != null && saved.ids.every(byId.containsKey);
    final l10n = AppLocalizations.of(source);
    if (saved != null && !resume) {
      _save(
        _progress.copyWith(runs: {..._progress.runs}..remove(_unitRateRunKey)),
      );
    }
    final questions = resume
        ? [for (final id in saved.ids) byId[id]!]
        : _select(math, skill: 'unit-rates', limit: 2);
    if (!resume) {
      final count = questions.length;
      final start = await showDialog<bool>(
        context: source,
        builder: (context) => AlertDialog(
          title: Text(_unitRatesTitle(l10n)),
          content: Text(
            count == 0
                ? l10n._gedCopy(
                    'No unseen unit-rate questions are available on this device.',
                    'ဤစက်တွင် မတွေ့ဖူးသော တစ်ယူနစ်နှုန်း မေးခွန်း မကျန်တော့ပါ။',
                  )
                : l10n._gedCopy(
                    count == 1
                        ? 'One unseen question is available on this device. Try it without hints.'
                        : 'Two unseen questions are available on this device. Try them without hints.',
                    'ဤစက်တွင် မတွေ့ဖူးသော မေးခွန်း $count ခု ရှိသည်။ အကူအညီမပါဘဲ ဖြေကြည့်ပါ။',
                  ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(MaterialLocalizations.of(context).closeButtonLabel),
            ),
            if (count > 0)
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(l10n._gedCopy('Start check', 'စစ်ဆေးမှု စမည်')),
              ),
          ],
        ),
      );
      if (start != true || !mounted || !source.mounted) return;
    }
    await _openSession(
      _PracticeSession.practice(
        title: _unitRatesTitle(l10n),
        questions: questions,
        subject: math.subject,
        topic: _unitRatesTitle(l10n),
      ),
      resume ? _PracticeAttempt.restore(saved, questions) : _PracticeAttempt(),
      runKey: _unitRateRunKey,
    );
  }

  String _testKey(GedSet set) => 'timed/${set.subject.name}/';

  _TestOption _testOption(GedSet set) {
    final key = _testKey(set);
    final saved = _progress.runs[key];
    if (saved != null) {
      final byId = {for (final q in set.availableQuestions) q.id: q};
      if (saved.ids.every(byId.containsKey)) {
        return (
          set: set,
          questions: [for (final id in saved.ids) byId[id]!],
          saved: saved,
          review: saved.review,
        );
      }
    }
    final assigned = {
      for (final entry in _progress.runs.entries)
        if (entry.key != key) ...entry.value.ids,
    };
    List<GedQuestion> select(bool review) => selectGedSet(
      set,
      exposed: _progress.exposed,
      assigned: assigned,
      limit: set.questions.length,
      timeBudget: Duration(minutes: gedOfficialMinutes(set.subject)),
      review: review,
    );
    final fresh = select(false);
    return (
      set: set,
      questions: fresh.isEmpty ? select(true) : fresh,
      saved: null,
      review: fresh.isEmpty,
    );
  }

  Future<void> _pickFullTest(List<GedSet> sets) async {
    await _refreshExposure();
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    final options = sets.map(_testOption).toList();
    String describe(_TestOption option) {
      final count = option.questions.length;
      if (count == 0) {
        return l10n._gedCopy('No questions available', 'မေးခွန်း မရှိသေးပါ');
      }
      if (option.saved case final run?) {
        if (run.deadline?.isBefore(DateTime.now()) == true) {
          return l10n._gedCopy(
            'Time is up · See results',
            'အချိန်ပြည့်ပါပြီ · ရလဒ်ကြည့်ရန်',
          );
        }
        return l10n._gedCopy(
          'Resume · Question ${run.position + 1} of $count',
          'ဆက်ဖြေမည် · $count ခုအနက် ${run.position + 1}',
        );
      }
      final duration = gedSetDuration(option.questions);
      final minutes = (duration.inSeconds / 60).ceil();
      final shorter =
          duration < Duration(minutes: gedOfficialMinutes(option.set.subject));
      return [
        l10n._gedCopy(
          count == 1 ? '1 question' : '$count questions',
          'မေးခွန်း $count ခု',
        ),
        l10n._gedCopy('$minutes min', '$minutes မိနစ်'),
        if (option.review) l10n._gedCopy('Review', 'ပြန်လေ့ကျင့်ရန်'),
        if (shorter) l10n._gedCopy('Shorter set', 'အတိုချုံး'),
      ].join(' · ');
    }

    final option = await showDialog<_TestOption>(
      context: context,
      builder: (context) => SimpleDialog(
        title: Text(l10n._gedCopy('Choose a subject', 'ဘာသာရပ်ရွေးပါ')),
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
            child: Text(
              l10n._gedCopy(
                'Choose a subject to start the timer. It keeps running if you leave.',
                'ဘာသာရပ်ရွေးလျှင် အချိန်စတင်ပါမည်။ ထွက်သွားလျှင်လည်း အချိန် ဆက်လက်ရေတွက်ပါမည်။',
              ),
              style: AppTypeScale.footnote(
                context,
                color: AppColors.of(context).textSecondary,
              ),
            ),
          ),
          for (final item in options)
            ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.xxl,
                vertical: AppSpacing.xs,
              ),
              title: Text(
                item.set.subject.shortTitle,
                semanticsLabel: item.set.subject.title,
                style: AppTypeScale.headline(context),
              ),
              subtitle: Text(
                describe(item),
                style: AppTypeScale.footnote(
                  context,
                  color: AppColors.of(context).textSecondary,
                ),
              ),
              trailing: item.questions.isEmpty
                  ? null
                  : const Icon(Icons.chevron_right),
              enabled: item.questions.isNotEmpty,
              onTap: item.questions.isEmpty
                  ? null
                  : () => Navigator.pop(context, item),
            ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancelLabel),
          ),
        ],
      ),
    );
    if (!mounted || option == null) return;
    final (:set, :questions, :saved, :review) = option;
    await _openSession(
      _PracticeSession(
        title:
            '${set.subject.shortTitle} ${review ? l10n._gedCopy("review test", "ပြန်လေ့ကျင့်မှု") : l10n._gedCopy("practice test", "လေ့ကျင့်စာမေးပွဲ")}',
        questions: questions,
        subject: set.subject,
        timeLimit: gedSetDuration(questions),
      ),
      saved == null
          ? _PracticeAttempt(review: review)
          : _PracticeAttempt.restore(saved, questions),
      runKey: _testKey(set),
    );
  }

  void _openStudyPlan(List<GedSet> sets) {
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => _StudyPlanPage(
          progress: _progress,
          sets: sets,
          onExamDateChanged: (date) =>
              _save(_progress.copyWith(examDate: date)),
          onSkillCheck: _startUnitRateCheck,
          onFocus: (focus) {
            if (focus.retry case final question?) {
              _retryQuestion(focus.set, question);
            } else {
              _startPractice(focus.set, focus.topic);
            }
          },
          onGoalScoreChanged: (score) =>
              _save(_progress.copyWith(goalScore: score)),
          onOfficialScoresChanged: (scores) =>
              _save(_progress.copyWith(officialScores: scores)),
        ),
      ),
    );
  }

  Widget _buildPractice(_GedContent content) {
    final diagnostic = _diagnosticFor(content);
    return _GedPracticePage(
      subject: _practiceSubject,
      onSubject: (value) => setState(() => _practiceSubject = value),
      sets: content.sets,
      progress: _progress,
      onPractice: _startPractice,
      onRetryQuestion: _retryQuestion,
      onSkillCheck: _startUnitRateCheck,
      onDiagnostic: diagnostic.isEmpty
          ? null
          : () => _startDiagnostic(diagnostic),
      onFullTest: () => _pickFullTest(content.sets),
      onRetrySave: _saveFailed ? () => _save(_progress) : null,
    );
  }

  Widget _buildTab(_GedTab tab, _GedContent content) => switch (tab) {
    _GedTab.classify => const ClassificationPage(),
    _GedTab.practice => _buildPractice(content),
    _GedTab.review => _GedReviewPage(
      sets: content.sets,
      progress: _progress,
      onPractice: () => setState(() => _tab = _GedTab.practice),
      onRetry: _retryQuestion,
    ),
    _GedTab.study => _GedStudyPage(
      progress: _progress,
      onOpenStudyPlan: () => _openStudyPlan(content.sets),
      onSkillCheck: _startUnitRateCheck,
      resumeSkillCheck: _progress.runs.containsKey(_unitRateRunKey),
    ),
    _GedTab.profile => _GedProfilePage(
      progress: _progress,
      email: widget.email,
      displayName: widget.displayName,
      signedIn: widget.accountId != null,
      onExamDateChanged: (date) => _save(_progress.copyWith(examDate: date)),
      onRetrySave: _saveFailed ? () => _save(_progress) : null,
      onRemindersChanged: _changingReminders ? null : _changeReminders,
      onReminderTimeChanged: (minutes) =>
          _save(_progress.copyWith(reminderMinutes: minutes)),
      remindersFailed: _remindersFailed,
      onRetryReminders: _syncReminders,
    ),
  };

  @override
  Widget build(BuildContext context) => FutureBuilder(
    future: _catalog,
    builder: (context, snapshot) {
      if (snapshot.connectionState != ConnectionState.done) {
        return const Scaffold(body: IosStateView.loading());
      }
      final l10n = AppLocalizations.of(context);
      if (snapshot.hasError || snapshot.data!.sets.isEmpty) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('GED Prep'),
            actions: [
              IconButton(
                tooltip: l10n.preferencesHeader,
                icon: const Icon(CupertinoIcons.gear),
                onPressed: () => Navigator.of(context).push<void>(
                  MaterialPageRoute(
                    builder: (_) =>
                        const SettingsScreen(showSubscription: false),
                  ),
                ),
              ),
            ],
          ),
          body: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: SurfaceCard(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      snapshot.hasError
                          ? l10n._gedCopy(
                              'Could not load GED practice. Check your connection.',
                              'အင်တာနက်ချိတ်ဆက်မှုကို စစ်ဆေးပါ။',
                            )
                          : l10n._gedCopy(
                              'No questions are available yet.',
                              'မေးခွန်းများ မရရှိနိုင်သေးပါ။',
                            ),
                    ),
                    TextButton(
                      onPressed: () => setState(() {
                        _catalog = _load();
                      }),
                      child: Text(l10n._gedCopy('Try again', 'ထပ်စမ်းပါ')),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      }
      final content = snapshot.data!;
      return PopScope(
        canPop: _tab == _GedTab.practice && _practiceSubject == null,
        onPopInvokedWithResult: (didPop, _) {
          if (didPop) return;
          setState(() {
            if (_tab == _GedTab.practice) _practiceSubject = null;
            _tab = _GedTab.practice;
          });
        },
        child: Scaffold(
          body: IndexedStack(
            index: _tabs.indexOf(_tab),
            children: [for (final tab in _tabs) _buildTab(tab, content)],
          ),
          bottomNavigationBar: HomeDock(
            tabs: [
              for (final tab in _tabs)
                (tab: tab.dockTab, label: tab.label(l10n)),
            ],
            selectedIndex: _tabs.indexOf(_tab),
            onSelected: (index) => setState(() {
              if (_tab == _GedTab.practice && _tabs[index] == _tab) {
                _practiceSubject = null;
              }
              _tab = _tabs[index];
            }),
          ),
        ),
      );
    },
  );
}

class _PageWidth extends StatelessWidget {
  const _PageWidth({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    heightFactor: 1,
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 720),
      child: SizedBox(width: double.infinity, child: child),
    ),
  );
}

Future<bool> _requireConnection(BuildContext context) async {
  final source = ProviderScope.containerOf(
    context,
    listen: false,
  ).read(gedSourceProvider);
  final route = ModalRoute.of(context);
  while (context.mounted) {
    bool online;
    try {
      online = await source.available();
    } on Exception {
      online = false;
    }
    if (!context.mounted || route?.isActive != true) return false;
    if (online) return true;
    final l10n = AppLocalizations.of(context);
    final retry = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(
          l10n._gedCopy(
            'Connect to the internet to continue practice.',
            'ဆက်လက်လေ့ကျင့်ရန် အင်တာနက်ချိတ်ဆက်ပါ။',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(MaterialLocalizations.of(context).cancelButtonLabel),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(l10n._gedCopy('Try again', 'ထပ်စမ်းပါ')),
          ),
        ],
      ),
    );
    if (retry != true) return false;
  }
  return false;
}
