import 'package:flutter/cupertino.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/ios_components.dart';
import '../../core/widgets/ios_feedback.dart';

class ProfileIdentityCard extends StatelessWidget {
  const ProfileIdentityCard({
    super.key,
    required this.displayName,
    required this.accountStatus,
    this.email,
  });

  final String displayName;
  final String accountStatus;
  final String? email;

  @override
  Widget build(BuildContext context) {
    final address = email?.trim() ?? '';
    final initial = address.isEmpty ? null : address[0].toUpperCase();

    return SurfaceCard(
      featured: true,
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: NebulaTheme.mint.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: initial != null
                ? Text(
                    initial,
                    style: AppTypeScale.headline(
                      context,
                      fontWeight: FontWeight.w700,
                      color: NebulaTheme.mint,
                    ),
                  )
                : Icon(
                    CupertinoIcons.person_fill,
                    color: NebulaTheme.mint,
                    size: 20,
                  ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  displayName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypeScale.headline(
                    context,
                    color: NebulaTheme.onBanner,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (address.isNotEmpty && displayName != address) ...[
                  const SizedBox(height: 2),
                  Text(
                    address,
                    style: AppTypeScale.footnote(
                      context,
                      color: NebulaTheme.onBanner,
                    ),
                  ),
                ],
                if (accountStatus != displayName) ...[
                  const SizedBox(height: 2),
                  Text(
                    accountStatus,
                    style: AppTypeScale.caption1(
                      context,
                      color: NebulaTheme.mint,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileStudyPlanSection extends StatelessWidget {
  const ProfileStudyPlanSection({
    super.key,
    required this.examDate,
    this.dailyGoalMinutes,
    required this.onExamDateChanged,
    this.onDailyGoalChanged,
  });

  final DateTime? examDate;
  final int? dailyGoalMinutes;
  final ValueChanged<DateTime> onExamDateChanged;
  final ValueChanged<int>? onDailyGoalChanged;

  String _formatDate(DateTime date) {
    final y = date.year.toString().padLeft(4, '0');
    final m = date.month.toString().padLeft(2, '0');
    final d = date.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  Future<void> _pickExamDate(BuildContext context, DateTime? current) async {
    final now = DateTime.now();
    final initial = current != null && current.isAfter(now)
        ? current
        : now.add(const Duration(days: 60));
    final picked = await showIosDatePicker(
      context,
      initialDate: initial,
      minimumDate: now,
      maximumDate: now.add(const Duration(days: 730)),
    );
    if (context.mounted && picked != null) onExamDateChanged(picked);
  }

  Future<void> _pickDailyGoal(BuildContext context, int currentMinutes) async {
    final l10n = AppLocalizations.of(context);
    const options = [5, 10, 15, 20, 30];
    final selected = await showIosSheet<int>(
      context,
      title: l10n.dailyGoalLabel,
      builder: (sheetContext) {
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: IosGroupedSection(
            children: [
              for (final mins in options)
                IosGroupedRow(
                  title: Text('$mins ${l10n.minutesUnit}'),
                  trailing: mins == currentMinutes
                      ? Icon(
                          CupertinoIcons.checkmark,
                          size: 18,
                          color: AppColors.of(sheetContext).primary,
                        )
                      : null,
                  onTap: () {
                    IosHaptics.selection();
                    Navigator.of(sheetContext).pop(mins);
                  },
                ),
            ],
          ),
        );
      },
    );
    if (context.mounted && selected != null) onDailyGoalChanged?.call(selected);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = AppColors.of(context);
    final currentDate = examDate;

    return IosGroupedSection(
      header: l10n.studyPlanHeader,
      children: [
        IosGroupedRow(
          leading: AccentIcon(
            CupertinoIcons.calendar,
            color: NebulaTheme.accents(context).coral,
          ),
          title: Text(
            l10n.examDateLabel,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          trailing: Text(
            currentDate != null ? _formatDate(currentDate) : l10n.notSetLabel,
            style: TextStyle(color: colors.textMuted),
          ),
          onTap: () => _pickExamDate(context, examDate),
        ),
        if (dailyGoalMinutes case final int minutes)
          IosGroupedRow(
            leading: AccentIcon(
              CupertinoIcons.clock,
              color: NebulaTheme.accents(context).teal,
            ),
            title: Text(
              l10n.dailyGoalLabel,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
            trailing: Text(
              '$minutes ${l10n.minutesUnit}',
              style: TextStyle(color: colors.textMuted),
            ),
            onTap: () => _pickDailyGoal(context, minutes),
          ),
      ],
    );
  }
}
