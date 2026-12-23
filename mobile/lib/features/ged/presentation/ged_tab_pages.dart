part of '../ged_app.dart';

class _GedTabPage extends StatelessWidget {
  const _GedTabPage({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => SafeArea(
    child: _PageWidth(
      child: ListView(
        padding: const EdgeInsets.only(bottom: AppSpacing.lg),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.xl,
              AppSpacing.xxl,
              AppSpacing.xl,
              AppSpacing.sectionGap,
            ),
            child: Semantics(
              header: true,
              child: Text(title, style: AppTypeScale.pageTitle(context)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.screenHorizontal,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: children,
            ),
          ),
        ],
      ),
    ),
  );
}

class _GedReviewPage extends StatelessWidget {
  const _GedReviewPage({
    required this.sets,
    required this.progress,
    required this.onPractice,
    required this.onRetry,
  });

  final List<GedSet> sets;
  final GedProgress progress;
  final VoidCallback onPractice;
  final void Function(GedSet, GedQuestion) onRetry;

  Future<void> _review(
    BuildContext context,
    GedSet set,
    GedQuestion question,
  ) async {
    final loaded = await _onlineQuestions(context, [question]);
    if (!context.mounted || loaded == null) return;
    final response = progress.responses[question.id];
    final retry = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => _GedResponsePage(
          subject: set.subject,
          question: loaded.single,
          response: response,
          outcome: GedAnswerOutcome.incorrect,
        ),
      ),
    );
    if (context.mounted && retry == true) onRetry(set, question);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final mistakes = [
      for (final set in sets)
        (
          set: set,
          questions: set.questions
              .where(
                (question) =>
                    progress.outcomeFor(question) == GedAnswerOutcome.incorrect,
              )
              .toList(growable: false),
        ),
    ].where((group) => group.questions.isNotEmpty).toList(growable: false);
    final colors = AppColors.of(context);
    return _GedTabPage(
      title: l10n.tabReview,
      children: [
        if (mistakes.isEmpty)
          SurfaceCard(
            padding: EdgeInsets.zero,
            child: IosStateView.empty(
              icon: CupertinoIcons.arrow_2_circlepath,
              useOutlinedButton: false,
              title: l10n._gedCopy(
                'No mistakes to review',
                'ပြန်လေ့ကျင့်ရန် အမှားမရှိသေးပါ',
              ),
              message: l10n._gedCopy(
                'Questions you get wrong will appear here.',
                'မှားခဲ့သော မေးခွန်းများကို ဤနေရာတွင် မြင်ရပါမည်။',
              ),
              actionLabel: l10n._gedCopy('Open Practice', 'လေ့ကျင့်ရန်'),
              onAction: onPractice,
            ),
          )
        else
          for (final group in mistakes) ...[
            SurfaceCard(
              padding: EdgeInsets.zero,
              child: ExpansionTile(
                key: PageStorageKey(('review', group.set.subject)),
                leading: _SubjectBadge(group.set.subject),
                shape: const Border(),
                collapsedShape: const Border(),
                tilePadding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.md,
                ),
                title: Text(
                  group.set.subject.title,
                  style: AppTypeScale.headline(context),
                ),
                subtitle: Text(
                  l10n._gedCopy(
                    '${group.questions.length} incorrect',
                    '${group.questions.length} ခု မှားသည်',
                  ),
                ),
                children: [
                  for (final question in group.questions) ...[
                    Divider(height: 1, color: colors.border),
                    IosGroupedRow(
                      title: Text('${question.label} · ${question.topic}'),
                      subtitle: question.needsContent
                          ? null
                          : Text(
                              question.prompt,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                      onTap: () => _review(context, group.set, question),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
      ],
    );
  }
}

class _GedResponsePage extends StatelessWidget {
  const _GedResponsePage({
    required this.subject,
    required this.question,
    required this.response,
    this.title,
    this.outcome,
    this.canRetry = true,
  });

  final GedSubject? subject;
  final GedQuestion question;
  final String? response;
  final String? title;
  final GedAnswerOutcome? outcome;
  final bool canRetry;

  @override
  Widget build(BuildContext context) {
    final stimulus = question.stimulus;
    final palette = AppColors.of(context);
    final l10n = AppLocalizations.of(context);
    final subject = this.subject;
    final outcome = this.outcome;
    final solution = question.solution;
    final isEssay = question.number == null;
    final mistake = outcome == GedAnswerOutcome.incorrect;
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        titleSpacing: 0,
        title: Text(title ?? (mistake ? l10n.tabReview : question.label)),
        actions: [
          if (mistake && subject != null)
            Padding(
              padding: const EdgeInsets.only(
                right: AppSpacing.screenHorizontal,
              ),
              child: _ReviewSubject(subject),
            ),
        ],
      ),
      body: SafeArea(
        child: _PageWidth(
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
            children: [
              if (mistake)
                _MistakeDetail(question: question, response: response)
              else ...[
                Text(
                  subject == null
                      ? question.topic
                      : '${subject.shortTitle} · ${question.topic}',
                  style: AppTypeScale.footnote(
                    context,
                    color: palette.textSecondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(question.prompt, style: AppTypeScale.headline(context)),
                const SizedBox(height: AppSpacing.md),
                SurfaceCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (outcome != null) ...[
                        _AnswerStatus(outcome: outcome),
                        const SizedBox(height: AppSpacing.sm),
                      ],
                      Text(
                        l10n._gedCopy('Your answer', 'သင့်အဖြေ'),
                        style: AppTypeScale.subheadline(
                          context,
                          color: palette.textSecondary,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        response ??
                            (canRetry
                                ? l10n._gedCopy(
                                    'Response unavailable',
                                    'အဖြေ မရနိုင်ပါ',
                                  )
                                : l10n._gedCopy('Unanswered', 'မဖြေရသေးပါ')),
                      ),
                      if (outcome != null) ...[
                        Divider(height: AppSpacing.xxl, color: palette.border),
                        Text(
                          solution.isScored
                              ? l10n._gedCopy('Correct answer', 'အဖြေမှန်')
                              : isEssay
                              ? l10n._gedCopy('Model response', 'နမူနာအဖြေ')
                              : l10n._gedCopy(
                                  'Suggested answer',
                                  'အကြံပြုအဖြေ',
                                ),
                          style: AppTypeScale.subheadline(
                            context,
                            color: palette.textSecondary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          solution.answer,
                          style: AppTypeScale.headline(context),
                        ),
                      ],
                    ],
                  ),
                ),
                if (outcome != null) ...[
                  const SizedBox(height: AppSpacing.sectionGap),
                  Semantics(
                    header: true,
                    child: Text(
                      isEssay
                          ? l10n._gedCopy('Rubric guidance', 'အကဲဖြတ်လမ်းညွှန်')
                          : l10n._gedCopy(
                              'Worked explanation',
                              'အဖြေရှင်းလင်းချက်',
                            ),
                      style: AppTypeScale.headline(context),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(solution.explanation, style: AppTypeScale.body(context)),
                  const SizedBox(height: AppSpacing.md),
                  _TeachingNotes(question: question, response: response),
                ],
                if (question.figure case final figure?) ...[
                  const SizedBox(height: AppSpacing.md),
                  _GedFigure(
                    asset: figure.asset,
                    description: figure.description,
                  ),
                  const SizedBox(height: 12),
                ],
                if (stimulus != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  SurfaceCard(child: GedPassage(stimulus)),
                ],
                if (question case GedChoiceQuestion(:final choices)) ...[
                  const SizedBox(height: AppSpacing.md),
                  for (final (index, choice) in choices.indexed)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                      child: Text(gedChoiceLabel(index, choice)),
                    ),
                ],
              ],
            ],
          ),
        ),
      ),
      bottomNavigationBar: canRetry
          ? SafeArea(
              top: false,
              child: _PageWidth(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.screenHorizontal,
                    vertical: AppSpacing.md,
                  ),
                  child: FilledButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    child: Text(l10n._gedCopy('Try again', 'ထပ်ဖြေမည်')),
                  ),
                ),
              ),
            )
          : null,
    );
  }
}

class _GedStudyPage extends StatelessWidget {
  final GedProgress progress;
  final VoidCallback onOpenStudyPlan;
  const _GedStudyPage({
    required this.progress,
    required this.onOpenStudyPlan,
    required this.onSkillCheck,
    required this.resumeSkillCheck,
  });

  final _StartSkillCheck onSkillCheck;
  final bool resumeSkillCheck;

  static const _guides = [
    (
      subject: GedSubject.math,
      title: 'Set up rates and percentages',
      body:
          'Write the unit you need before you do any arithmetic. '
          'For a unit rate, divide the amount by the number of units. '
          'For a percentage, identify the original amount before applying the percent.\n\n'
          r'If four notebooks cost $10, divide $10 by 4 to get $2.50 per notebook. '
          r'Multiply that rate by six to get $15 for six notebooks. '
          'The units tell you which operation to use at each step.',
    ),
    (
      subject: GedSubject.languageArts,
      title: 'Find evidence for a main claim',
      body:
          'Summarize what the author wants the reader to believe in one sentence. '
          'Then look for a detail that supports the whole claim. '
          'Check that your interpretation fits the beginning and end of the passage.\n\n'
          'Suppose an article argues that evening library hours help working adults. '
          'A survey of readers who visit after work supports that claim more directly '
          'than a description of the library’s new furniture.',
    ),
    (
      subject: GedSubject.science,
      title: 'Read an experiment',
      body:
          'Name what the researchers change, what they measure, and what they hold constant. '
          'Compare the results between groups before deciding which conclusion the data supports.\n\n'
          'If two groups of plants get different amounts of light, light is the factor being changed. '
          'Plant height is what the researchers measure. '
          'Giving both groups the same water and soil makes it easier to judge the effect of light.',
    ),
    (
      subject: GedSubject.socialStudies,
      title: 'Interpret a historical source',
      body:
          'Check who created the source, when they created it, and who would read it. '
          'Separate what the source directly shows from what you infer about its purpose.\n\n'
          'A city poster asking residents to conserve water shows that officials '
          'wanted people to reduce water use. To find out whether the appeal worked, '
          'look for water-use records before and after the campaign.',
    ),
  ];

  @override
  Widget build(BuildContext context) => _GedTabPage(
    title: AppLocalizations.of(context).tabStudyHub,
    children: [
      _StudyPlanCard(progress: progress, onTap: onOpenStudyPlan),
      const SizedBox(height: AppSpacing.md),
      _StudyTile(
        badge: AccentIcon(
          Icons.functions_rounded,
          color: NebulaTheme.accents(context).violet,
        ),
        label: GedSubject.math.title,
        value: _unitRatesTitle(AppLocalizations.of(context)),
        onTap: () => _openUnitRates(context, onSkillCheck),
      ),
      if (resumeSkillCheck)
        TextButton(
          onPressed: () => onSkillCheck(context),
          child: Text(
            AppLocalizations.of(context)._gedCopy(
              'Resume unit-rate check',
              'တစ်ယူနစ်နှုန်း စစ်ဆေးမှု ဆက်လုပ်ပါ',
            ),
          ),
        ),
      const SizedBox(height: AppSpacing.sectionGap),
      Text(
        AppLocalizations.of(
          context,
        )._gedCopy('Strategy guides', 'လေ့လာနည်း လမ်းညွှန်များ'),
        style: AppTypeScale.headline(context),
      ),
      const SizedBox(height: AppSpacing.md),
      _StudyGrid(
        tiles: [
          for (final guide in _guides)
            _StudyTile(
              badge: _SubjectBadge(guide.subject),
              label: guide.subject.shortTitle,
              value: guide.title,
              onTap: () => showIosSheet<void>(
                context,
                title: guide.title,
                builder: (sheetContext) => SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                  child: _PageWidth(
                    child: Text(
                      guide.body,
                      style: AppTypeScale.body(sheetContext),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    ],
  );
}

class _GedProfilePage extends ConsumerWidget {
  const _GedProfilePage({
    required this.progress,
    required this.onExamDateChanged,
    this.email,
    this.displayName,
    this.onRetrySave,
    required this.onRemindersChanged,
    required this.onReminderTimeChanged,
    required this.remindersFailed,
    required this.onRetryReminders,
  });

  final GedProgress progress;
  final String? email;
  final String? displayName;
  final ValueChanged<DateTime> onExamDateChanged;
  final VoidCallback? onRetrySave;
  final ValueChanged<bool>? onRemindersChanged;
  final ValueChanged<int> onReminderTimeChanged;
  final bool remindersFailed;
  final VoidCallback onRetryReminders;

  Future<void> _pickLanguage(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final selected = await showIosSheet<Locale>(
      context,
      title: l10n.languageLabel,
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: IosGroupedSection(
          children: [
            for (final locale in [const Locale('en'), const Locale('my')])
              IosGroupedRow(
                title: Text(AppLocalizations(locale).currentLanguageName),
                trailing: l10n.locale == locale
                    ? const Icon(CupertinoIcons.checkmark, size: 18)
                    : null,
                onTap: () => Navigator.of(sheetContext).pop(locale),
              ),
          ],
        ),
      ),
    );
    if (context.mounted && selected != null && selected != l10n.locale) {
      await ref.read(gedLocaleProvider.notifier).setLocale(selected);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final colors = AppColors.of(context);
    return _GedTabPage(
      title: l10n.profileTitle,
      children: [
        ProfileIdentityCard(
          displayName: displayName ?? email ?? l10n.accountHeader,
          accountStatus: l10n.authenticatedAccount,
          email: email,
        ),
        const SizedBox(height: AppSpacing.sectionGap),
        ProfileStudyPlanSection(
          examDate: progress.examDate,
          onExamDateChanged: onExamDateChanged,
        ),
        if (GedReminders.supported) ...[
          const SizedBox(height: AppSpacing.sm),
          _GedReminderSettings(
            enabled: progress.remindersEnabled,
            time: TimeOfDay(
              hour: progress.reminderMinutes ~/ 60,
              minute: progress.reminderMinutes % 60,
            ),
            onChanged: onRemindersChanged,
            onTimeChanged: onReminderTimeChanged,
            onRetry: remindersFailed ? onRetryReminders : null,
          ),
        ],
        if (onRetrySave != null)
          TextButton(
            onPressed: onRetrySave,
            child: Text(
              l10n._gedCopy(
                'Retry saving changes',
                'ပြောင်းလဲမှုများ ပြန်သိမ်းမည်',
              ),
            ),
          ),
        const SizedBox(height: AppSpacing.sectionGap),
        IosGroupedSection(
          header: l10n.languageLabel,
          children: [
            IosGroupedRow(
              leading: AccentIcon(
                CupertinoIcons.globe,
                color: NebulaTheme.accents(context).teal,
              ),
              title: Text(
                l10n.languageLabel,
                style: const TextStyle(fontWeight: FontWeight.w500),
              ),
              trailing: Text(
                l10n.currentLanguageName,
                style: TextStyle(color: colors.textMuted),
              ),
              onTap: () => _pickLanguage(context, ref),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sectionGap),
        IosGroupedSection(
          header: l10n.accountHeader,
          children: [
            IosGroupedRow(
              leading: AccentIcon(
                CupertinoIcons.gear,
                color: NebulaTheme.accents(context).violet,
              ),
              title: Text(l10n.preferencesHeader),
              onTap: () => Navigator.of(context).push<void>(SettingsRoute()),
            ),
          ],
        ),
      ],
    );
  }
}

class _GedReminderSettings extends StatelessWidget {
  const _GedReminderSettings({
    required this.enabled,
    required this.time,
    required this.onChanged,
    required this.onTimeChanged,
    required this.onRetry,
  });

  final bool enabled;
  final TimeOfDay time;
  final ValueChanged<bool>? onChanged;
  final ValueChanged<int> onTimeChanged;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final title = l10n._gedCopy('Study reminders', 'စာလေ့လာရန် သတိပေးချက်များ');
    final muted = AppColors.of(context).textMuted;
    return IosGroupedSection(
      children: [
        IosGroupedRow(
          leading: AccentIcon(
            Icons.notifications_none,
            color: NebulaTheme.accents(context).amber,
          ),
          title: Text(title),
          subtitle: Text(
            l10n._gedCopy(
              'Daily practice and reminders before your exam',
              'နေ့စဉ် လေ့ကျင့်ရန်နှင့် စာမေးပွဲမတိုင်မီ သတိပေးပါမည်',
            ),
          ),
          trailing: Semantics(
            label: title,
            child: Switch.adaptive(value: enabled, onChanged: onChanged),
          ),
        ),
        if (enabled)
          IosGroupedRow(
            title: Text(
              l10n._gedCopy('Daily reminder time', 'နေ့စဉ် သတိပေးမည့်အချိန်'),
            ),
            subtitle: Text(
              l10n._gedCopy(
                'Exam reminders arrive around 9 AM local time.',
                'စာမေးပွဲအတွက် ဒေသစံတော်ချိန် နံနက် ၉ နာရီခန့်တွင် သတိပေးပါမည်။',
              ),
            ),
            trailing: Text(
              time.format(context),
              style: TextStyle(color: muted),
            ),
            onTap: () async {
              final picked = await showTimePicker(
                context: context,
                initialTime: time,
              );
              if (context.mounted && picked != null) {
                onTimeChanged(picked.hour * 60 + picked.minute);
              }
            },
          ),
        if (onRetry != null)
          IosGroupedRow(
            title: Text(
              l10n._gedCopy(
                'Could not update reminders',
                'သတိပေးချက်များ မွမ်းမံ၍မရပါ',
              ),
            ),
            subtitle: Text(l10n._gedCopy('Tap to retry', 'ထပ်စမ်းရန် နှိပ်ပါ')),
            onTap: onRetry,
          ),
      ],
    );
  }
}
