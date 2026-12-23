import 'dart:async';
import 'dart:ui' show ImageFilter;
import 'dart:math' show Random, pi;

import 'package:flutter/cupertino.dart' show CupertinoIcons;
import 'package:flutter/foundation.dart' show listEquals, Uint8List;
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/config/app_config.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/theme/theme_mode_controller.dart';
import '../../core/widgets/app_logo.dart';
import '../../core/widgets/home_dock.dart';
import '../../core/widgets/ios_components.dart';
import '../entitlements/entitlement_repository.dart';
import '../entitlements/pro_benefits.dart';
import '../profile/profile_sections.dart';
import '../profile/settings_screen.dart';
import 'catalog/ged_catalog.dart';
import 'catalog/ged_source.dart';
import 'catalog/ged_strategies.dart';
import 'classification/review_page.dart';
import 'catalog/ged_reference_preview.dart';
import 'presentation/ged_passage.dart';
import 'progress/ged_progress.dart';
import 'progress/ged_progress_store.dart';
import 'progress/ged_exposure_sync.dart';
import 'reminders/ged_reminders.dart';
import 'practice/ged_saved_run.dart';
import 'practice/ged_set_selection.dart';

part 'presentation/ged_access.dart';
part 'presentation/ged_figure.dart';
part 'presentation/ged_teaching.dart';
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
  const GedPrepApp({super.key, required this.home});

  final Widget home;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(gedLocaleProvider);
    final isBurmese = locale.languageCode == 'my';
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: AppConfig.gedAppName,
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
      home: home,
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

class GedHomePage extends ConsumerStatefulWidget {
  const GedHomePage({
    super.key,
    required this.accountId,
    this.email,
    this.displayName,
  });

  final String accountId;
  final String? email;
  final String? displayName;

  @override
  ConsumerState<GedHomePage> createState() => _GedHomePageState();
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

typedef _GedContent = ({
  List<GedSet> sets,
  List<GedDiagnosticItem> diagnostic,
  Map<String, GedDiagnosticItem> scored,
});

class _GedHomePageState extends ConsumerState<GedHomePage> {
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
  late final _store = ref.read(gedProgressStoreProvider(widget.accountId));
  final _currentProgress = ValueNotifier(const GedProgress());
  GedProgress get _progress => _currentProgress.value;
  bool get _saveFailed => _store.failed.value;
  void _saveStatusChanged() => setState(() {});
  late final _exposureSync = GedExposureSync(widget.accountId);
  Future<void>? _refreshingExposure;

  // Sync the completion marker through the account's append-only exposure ledger.
  // The score and answers remain on the learner's device.
  static const _diagnosticMarker = 'nebula:ged:diagnostic-completed:v1';

  Future<void> _mergeExposure() async {
    final remote = await _exposureSync.refresh();
    if (!mounted) return;
    final complete =
        _progress.diagnosticCompleted || remote.contains(_diagnosticMarker);
    if (!_progress.exposed.containsAll(remote) ||
        (complete && !_progress.exposed.contains(_diagnosticMarker))) {
      _save(
        _progress.copyWith(
          diagnosticCompleted: complete,
          exposed: {
            ..._progress.exposed,
            ...remote,
            if (complete) _diagnosticMarker,
          },
        ),
      );
    }
    unawaited(_exposureSync.upload(_progress.exposed));
  }

  Future<void> _refreshExposure() =>
      _refreshingExposure ??= _mergeExposure().whenComplete(() {
        _refreshingExposure = null;
      });

  bool get _isPro => ref.read(_gedProProvider);

  bool _canOpen(_PracticeSession session) {
    final access = ref.read(effectiveEntitlementProvider);
    if (session.diagnostic == null) return access.isPro;
    return !access.isPro &&
        !access.isLoading &&
        access.subscriptionStatusKnown &&
        !_progress.diagnosticCompleted &&
        !access.diagnosticCompleted;
  }

  StreamSubscription<void>? _reminderTaps;
  late final AppLifecycleListener _lifecycle;
  Timer? _subscriptionTimer;
  bool _catalogUnavailable = false;

  void _watchSubscription() {
    _subscriptionTimer?.cancel();
    _subscriptionTimer = Timer.periodic(const Duration(seconds: 30), (_) {
      unawaited(ref.read(entitlementProvider.notifier).refresh());
    });
  }

  void _retryLoad() {
    _catalogUnavailable = false;
    setState(() => _catalog = _load());
  }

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
    _store.failed.addListener(_saveStatusChanged);
    _watchSubscription();
    _lifecycle = AppLifecycleListener(
      onInactive: () => _subscriptionTimer?.cancel(),
      onResume: () {
        _watchSubscription();
        unawaited(ref.read(entitlementProvider.notifier).refresh());
        if (_catalogUnavailable) _retryLoad();
        if (_progressLoaded) unawaited(_syncReminders());
      },
    );
    if (!GedReminders.supported) return;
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
    if (!_isPro) return;
    final focus = _practiceFocus(content.sets, _progress);
    if (focus != null && focus.retry != null) {
      _retryQuestion(focus.set, focus.retry!);
    } else {
      await _startPractice(focus?.set ?? content.sets.first, focus?.topic);
    }
  }

  @override
  void dispose() {
    _store.failed.removeListener(_saveStatusChanged);
    _currentProgress.dispose();
    _lifecycle.dispose();
    _subscriptionTimer?.cancel();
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
                'Allow ${AppConfig.gedAppName} notifications in your device settings.',
                'စက်၏ ဆက်တင်များတွင် ${AppConfig.gedAppName} အသိပေးချက်များကို ခွင့်ပြုပါ။',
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
    final source = ref.read(gedSourceProvider);
    Future<List<GedSet>> loadSets() async {
      try {
        return await source.load();
      } on Exception {
        await Future<void>.delayed(const Duration(milliseconds: 600));
        if (!mounted) rethrow;
        return source.load();
      }
    }

    final List<GedSet> sets;
    final GedProgress loaded;
    try {
      (sets, loaded) = await (loadSets(), _store.load()).wait;
      _catalogUnavailable = sets.isEmpty;
    } catch (_) {
      _catalogUnavailable = true;
      rethrow;
    }
    final diagnostic = buildGedDiagnostic(sets);
    final scored = {
      for (final set in sets)
        for (final q in set.availableQuestions.whereType<GedChoiceQuestion>())
          if (q.solution.isScored)
            q.id: GedDiagnosticItem(question: q, subject: set.subject),
    };
    // Tags guide new diagnostics only. Resume the learner's own assignment.
    final runs = {...loaded.runs};
    final saved = runs.remove('diagnostic');
    final resumed = saved?.retainAvailable(scored.keys.toSet());
    if (resumed != null) runs['diagnostic'] = resumed;
    for (final set in sets) {
      final available = set.availableQuestions.map((q) => q.id).toSet();
      for (final key in loaded.runs.keys.where(
        (key) => key.startsWith(_practiceKey(set, null)),
      )) {
        final run = runs[key]!.retainAvailable(available);
        if (run == null) {
          runs.remove(key);
        } else {
          runs[key] = run;
        }
      }
    }
    final responses = {...loaded.responses};
    for (final set in sets) {
      for (final q in set.questions.whereType<GedChoiceQuestion>()) {
        final response = responses[q.id];
        if (response == null) continue;
        final label = q.currentLabel(response);
        if (label != null) responses[q.id] = label;
      }
    }
    final progress = loaded.copyWith(runs: runs, responses: responses);
    if (mounted) {
      _loadedSets = sets;
      _currentProgress.value = progress;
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
      scored: scored,
    );
  }

  void _save(GedProgress progress) {
    if (progress.exposed.length > _progress.exposed.length) {
      unawaited(_exposureSync.upload(progress.exposed));
    }
    setState(() => _currentProgress.value = progress);
    unawaited(
      _store.save(progress).then((_) {
        if (!mounted || _saveFailed || !identical(_progress, progress)) return;
        final reminderPlan = _reminderPlan(progress);
        if (_savedReminderPlan != reminderPlan) {
          _savedReminderPlan = reminderPlan;
          unawaited(_syncReminders());
        }
      }),
    );
  }

  List<GedDiagnosticItem> _diagnosticFor(_GedContent content) {
    final saved = _progress.runs['diagnostic'];
    if (saved != null) {
      return [for (final id in saved.ids) content.scored[id]!];
    }
    if (content.diagnostic.isNotEmpty) return content.diagnostic;
    final items = <GedDiagnosticItem>[];
    final assigned = {
      for (final run in _progress.runs.values) ...run.assignedIds,
    };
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
    final questions = <GedQuestion>[for (final item in items) item.question];
    const key = 'diagnostic';
    final saved = _progress.runs[key];
    final compatible =
        saved != null &&
        listEquals(saved.ids, questions.map((q) => q.id).toList());
    if (_isPro) return;
    await _refreshExposure();
    if (!mounted ||
        _isPro ||
        _progress.diagnosticCompleted ||
        ref.read(entitlementProvider).diagnosticCompleted) {
      return;
    }
    final finished = await _openSession(
      _PracticeSession(
        title: 'GED diagnostic',
        questions: questions,
        diagnostic: [...items],
      ),
      _PracticeAttempt(),
      saved: compatible ? saved : null,
      runKey: key,
    );
    if (finished == true && mounted && !_isPro) {
      // The results route has replaced the question route. Keep it below the offer.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && !_isPro) _showGedPaywall(context, showBaseline: true);
      });
    }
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
    assigned: {for (final run in _progress.runs.values) ...run.assignedIds},
    topic: topic,
    skill: skill,
    limit: limit,
    review: review,
  );

  Future<void> _startPractice(
    GedSet set,
    String? topic, {
    BuildContext? fromTopic,
    BuildContext? fromPlan,
  }) async {
    final source = fromTopic ?? fromPlan ?? context;
    if (_opening) return;
    // The home page starts this sync when it loads the catalog.
    await _refreshingExposure;
    if (!mounted ||
        !source.mounted ||
        (fromTopic != null && ModalRoute.of(source)?.isCurrent != true)) {
      return;
    }
    final key = _practiceKey(set, topic);
    final saved = _progress.runs[key];
    final byId = {for (final q in set.availableQuestions) q.id: q};
    final resume = saved != null && saved.ids.every(byId.containsKey);
    if (saved != null && !resume) {
      _save(_progress.copyWith(runs: {..._progress.runs}..remove(key)));
    }
    final questions = <GedQuestion>[
      if (resume)
        for (final id in saved.ids) byId[id]!,
    ];
    final attempt = _PracticeAttempt();

    List<GedQuestion> nextGroup() => nextPracticeGroup(
      set,
      topic: topic,
      exposed: _progress.exposed,
      assigned: {
        for (final entry in _progress.runs.entries)
          if (entry.key != key) ...entry.value.assignedIds,
      },
      responses: {
        ..._progress.responses,
        for (final (i, q) in questions.indexed)
          if (attempt.answerFor(i, q) case final String response)
            q.id: response,
      },
      outcomes: {
        ..._progress.outcomes,
        for (final (i, q) in questions.indexed)
          if (attempt.answerFor(i, q) != null) q.id: attempt.outcomeFor(i, q),
      },
      previous: questions,
    );
    if (questions.isEmpty) questions.addAll(nextGroup());
    if (questions.isEmpty) {
      final l10n = AppLocalizations.of(source);
      final study = await showDialog<bool>(
        context: source,
        builder: (dialog) => AlertDialog(
          title: Text(
            l10n._gedCopy('No questions available', 'မေးခွန်း မရှိသေးပါ'),
          ),
          content: Text(
            l10n._gedCopy(
              'Finish an open session or try another topic.',
              'လက်ရှိအစုကို ပြီးအောင်ဖြေပါ သို့မဟုတ် အခြားခေါင်းစဉ် ရွေးပါ။',
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialog),
              child: Text(MaterialLocalizations.of(dialog).cancelButtonLabel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialog, true),
              child: Text(l10n._gedCopy('Go to Study', 'လေ့လာရန် သွားမည်')),
            ),
          ],
        ),
      );
      if (study == true && mounted && source.mounted) {
        if (fromTopic != null) Navigator.pop(fromTopic);
        setState(() => _tab = _GedTab.study);
      }
      return;
    }
    await _openSession(
      _PracticeSession.practice(
        title: topic ?? '${set.subject.shortTitle} practice',
        questions: questions,
        subject: set.subject,
        topic: topic,
        nextGroup: nextGroup,
        trackTime:
            topic == null &&
            set.availableQuestions.map((q) => q.topic).toSet().length > 1,
      ),
      attempt,
      saved: resume ? saved : null,
      runKey: key,
      fromTopic: fromTopic,
      origin: source,
    );
  }

  Future<bool?> _openSession(
    _PracticeSession session,
    _PracticeAttempt attempt, {
    GedSavedRun? saved,
    BuildContext? origin,
    String? runKey,
    BuildContext? fromTopic,
  }) async {
    if (_opening || session.questions.isEmpty) return null;
    if (!_canOpen(session)) return null;
    _opening = true;
    try {
      final source = origin ?? fromTopic ?? context;
      if (!await _requireConnection(source) ||
          !mounted ||
          !source.mounted ||
          !_canOpen(session) ||
          (fromTopic != null && ModalRoute.of(source)?.isCurrent != true)) {
        return null;
      }
      final loaded = await _onlineQuestions(source, session.questions);
      if (!mounted || !source.mounted || loaded == null || !_canOpen(session)) {
        return null;
      }
      if (!identical(loaded, session.questions)) {
        session.questions.setAll(0, loaded);
        if (session.diagnostic case final items?) {
          for (final (i, item) in items.indexed) {
            items[i] = GedDiagnosticItem(
              subject: item.subject,
              question: loaded[i] as GedChoiceQuestion,
            );
          }
        }
      }
      if (saved != null) attempt.restore(saved, session.questions);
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
                  runKey: attempt.snapshot(
                    session.questions,
                    indexed: session.continuous,
                  ),
                },
        ),
      );
    }

    checkpoint();
    final route = MaterialPageRoute<_PracticeCompletion>(
      builder: (_) => _PracticeScreen(
        session: session,
        attempt: attempt,
        onCheckpoint: checkpoint,
        onSkillCheck: _startUnitRateCheck,
      ),
    );
    final navigator = Navigator.of(context);
    final completion = await (fromTopic == null
        ? navigator.push(route)
        : navigator.pushReplacement<_PracticeCompletion, void>(route));
    final finished = completion == null ? null : true;
    if (!mounted) return finished;
    if (finished != true) {
      if (runKey != null) checkpoint();
      if (!session.continuous) return null;
    }

    final completedDiagnostic = finished == true && session.diagnostic != null;
    final responses = <String, String>{};
    final outcomes = {..._progress.outcomes};
    final correctIds = <String>{};
    for (final (index, question) in session.questions.indexed) {
      if (session.continuous && index == attempt.position && !attempt.checked) {
        continue;
      }
      final response = attempt.answerFor(index, question);
      if (response == null) continue;
      if (response !=
          (responses[question.id] ?? _progress.responses[question.id])) {
        responses[question.id] = response;
      }
      outcomes[question.id] = question.solution.assess(response);
      if (completedDiagnostic &&
          outcomes[question.id] == GedAnswerOutcome.correct) {
        correctIds.add(question.id);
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
          outcomes: outcomes,
          exposed: completedDiagnostic
              ? {..._progress.exposed, _diagnosticMarker}
              : null,
          diagnosticResult: completedDiagnostic
              ? attempt.snapshot(
                  session.questions,
                  indexed: false,
                  correctIds: correctIds,
                )
              : null,
          diagnosticOffered: completedDiagnostic ? true : null,
          diagnosticCompleted: completedDiagnostic ? true : null,
          diagnosticCorrect: completedDiagnostic ? correctIds.length : null,
          diagnosticTotal: completedDiagnostic
              ? session.questions.length
              : null,
          history: report == null ? null : [report, ..._progress.history],
        ),
      );
    }
    return finished;
  }

  void _retryQuestion(
    GedSet set,
    GedQuestion question, {
    BuildContext? origin,
  }) {
    unawaited(
      _openSession(
        _PracticeSession(
          title: '${set.subject.shortTitle} review',
          questions: [question],
          subject: set.subject,
        ),
        _PracticeAttempt(),
        origin: origin,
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
      _PracticeAttempt(),
      saved: resume ? saved : null,
      origin: source,
      runKey: _unitRateRunKey,
    );
  }

  String _testKey(GedSet set) => 'timed/${set.subject.name}/';

  _TestOption _testOption(GedSet set) {
    final key = _testKey(set);
    final byId = {for (final q in set.availableQuestions) q.id: q};
    final saved = _progress.runs[key]?.retainAvailable(byId.keys.toSet());
    if (saved != null) {
      return (
        set: set,
        questions: [for (final id in saved.ids) byId[id]!],
        saved: saved,
        review: saved.review,
      );
    }
    final assigned = {
      for (final entry in _progress.runs.entries)
        if (entry.key != key) ...entry.value.assignedIds,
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
      _PracticeAttempt(review: review),
      saved: saved,
      runKey: _testKey(set),
    );
  }

  void _openStudyPlan(List<GedSet> sets) {
    Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => ValueListenableBuilder(
          valueListenable: _currentProgress,
          builder: (plan, progress, _) => _StudyPlanPage(
            progress: progress,
            sets: sets,
            onExamDateChanged: (date) =>
                _save(_progress.copyWith(examDate: date)),
            onSkillCheck: _startUnitRateCheck,
            onFocus: (focus) {
              if (focus.retry case final question?) {
                _retryQuestion(focus.set, question, origin: plan);
              } else {
                _startPractice(focus.set, focus.topic, fromPlan: plan);
              }
            },
            onGoalScoreChanged: (score) =>
                _save(_progress.copyWith(goalScore: score)),
            onOfficialScoresChanged: (scores) =>
                _save(_progress.copyWith(officialScores: scores)),
          ),
        ),
      ),
    );
  }

  Widget _buildPractice(_GedContent content) {
    final result = _progress.diagnosticResult;
    return _GedPracticePage(
      subject: _practiceSubject,
      onSubject: (value) => setState(() => _practiceSubject = value),
      sets: content.sets,
      progress: _progress,
      onPractice: _startPractice,
      onRetryQuestion: _retryQuestion,
      onSkillCheck: _startUnitRateCheck,
      onReviewDiagnostic:
          result == null || !result.ids.every(content.scored.containsKey)
          ? null
          : () async {
              if (!_isPro) return;
              final refs = [for (final id in result.ids) content.scored[id]!];
              final questions = await _onlineQuestions(context, [
                for (final item in refs) item.question,
              ]);
              if (!mounted || !_isPro || questions == null) return;
              final items = [
                for (final (i, item) in refs.indexed)
                  GedDiagnosticItem(
                    subject: item.subject,
                    question: questions[i] as GedChoiceQuestion,
                  ),
              ];
              Navigator.of(context).push<void>(
                MaterialPageRoute(
                  builder: (_) => _SessionSummary(
                    session: _PracticeSession(
                      title: 'GED diagnostic',
                      questions: questions,
                      diagnostic: items,
                    ),
                    attempt: _PracticeAttempt()..restore(result, questions),
                    originalCorrect: _progress.diagnosticCorrect,
                  ),
                ),
              );
            },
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
  Widget build(BuildContext context) {
    final access = ref.watch(effectiveEntitlementProvider);
    final isPro = access.isPro;
    ref.listen(_gedProProvider, (old, pro) {
      if (old == true && !pro) {
        Navigator.of(
          context,
        ).popUntil((route) => route.isFirst || route is SettingsRoute);
      }
      if (old == false && pro && _catalogUnavailable) {
        _retryLoad();
      }
    });
    return FutureBuilder(
      future: _catalog,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(body: IosStateView.loading());
        }
        final l10n = AppLocalizations.of(context);
        final catalogFailed = snapshot.hasError || snapshot.data!.sets.isEmpty;
        if (!catalogFailed && access.isLoading) {
          return const Scaffold(body: IosStateView.loading());
        }
        if (catalogFailed || !access.subscriptionStatusKnown) {
          return Scaffold(
            appBar: AppBar(
              title: const Text(AppConfig.gedAppName),
              actions: [
                IconButton(
                  tooltip: l10n.preferencesHeader,
                  icon: const Icon(CupertinoIcons.gear),
                  onPressed: () =>
                      Navigator.of(context).push<void>(SettingsRoute()),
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
                        !catalogFailed
                            ? l10n.subscriptionUnknown
                            : snapshot.hasError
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
                        onPressed: () {
                          if (catalogFailed) _retryLoad();
                          if (!access.subscriptionStatusKnown &&
                              !access.isLoading) {
                            ref.invalidate(entitlementProvider);
                          }
                        },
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
        if (!isPro) {
          return _GedAccessPage(
            progress: _progress,
            items: _diagnosticFor(content),
            onStart: _startDiagnostic,
            onRetrySave: _saveFailed ? () => _save(_progress) : null,
          );
        }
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

Future<List<GedQuestion>?> _onlineQuestions(
  BuildContext context,
  List<GedQuestion> selected,
) async {
  if (!selected.any((q) => q.needsContent)) return selected;
  final source = ProviderScope.containerOf(
    context,
    listen: false,
  ).read(gedSourceProvider);
  final route = ModalRoute.of(context);
  try {
    final loaded = await source.resolve(selected);
    return context.mounted && route?.isCurrent == true ? loaded : null;
  } on Exception {
    if (context.mounted && route?.isCurrent == true) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            AppLocalizations.of(context)._gedCopy(
              'Could not open these questions. Please try again.',
              'မေးခွန်းများ ဖွင့်၍မရပါ။ ထပ်စမ်းပါ။',
            ),
          ),
        ),
      );
    }
    return null;
  }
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
