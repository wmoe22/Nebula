import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/config/app_config.dart';
import '../../core/l10n/app_localizations.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/ios_components.dart';
import '../../core/widgets/ios_feedback.dart';

enum ReportReason {
  wrongAnswer('wrong_answer'),
  unclearBurmese('unclear_burmese'),
  audioIssue('audio_issue'),
  typo('typo'),
  other('other');

  const ReportReason(this.wireValue);
  final String wireValue;
}

class QuestionReportService {
  QuestionReportService({http.Client? httpClient})
    : _http = httpClient ?? http.Client();

  final http.Client _http;

  Future<bool> submitReport({
    required String questionId,
    required ReportReason reason,
    String note = '',
  }) async {
    final headers = <String, String>{'Content-Type': 'application/json'};
    if (AppConfig.hasSupabase) {
      final token = Supabase.instance.client.auth.currentSession?.accessToken;
      if (token != null) {
        headers['Authorization'] = 'Bearer $token';
      }
    }

    try {
      final uri = Uri.parse(
        '${AppConfig.apiBaseUrl}/questions/$questionId/report',
      );
      final res = await _http
          .post(
            uri,
            headers: headers,
            body: jsonEncode({'reason': reason.wireValue, 'note': note.trim()}),
          )
          .timeout(const Duration(seconds: 10));
      return res.statusCode == 201 || res.statusCode == 200;
    } catch (_) {
      return false;
    }
  }
}

Future<void> showReportProblemSheet(
  BuildContext context, {
  required String questionId,
}) async {
  final l10n = AppLocalizations.of(context);
  var selected = ReportReason.wrongAnswer;
  final noteController = TextEditingController();
  var submitting = false;
  var failed = false;

  await showIosSheet<void>(
    context,
    title: l10n.reportProblemTitle,
    builder: (sheetCtx) {
      return StatefulBuilder(
        builder: (ctx, setSheetState) {
          String reasonLabel(ReportReason r) => switch (r) {
            ReportReason.wrongAnswer => l10n.reportReasonWrongAnswer,
            ReportReason.unclearBurmese => l10n.reportReasonUnclearBurmese,
            ReportReason.audioIssue => l10n.reportReasonAudioIssue,
            ReportReason.typo => l10n.reportReasonTypo,
            ReportReason.other => l10n.reportReasonOther,
          };

          return Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final reason in ReportReason.values)
                      ChoiceChip(
                        label: Text(reasonLabel(reason)),
                        selected: selected == reason,
                        onSelected: submitting
                            ? null
                            : (_) {
                                IosHaptics.selection();
                                setSheetState(() => selected = reason);
                              },
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                Builder(
                  builder: (fieldContext) {
                    final colors = AppColors.of(fieldContext);
                    return CupertinoTextField(
                      controller: noteController,
                      maxLines: 2,
                      maxLength: 500,
                      placeholder: l10n.reportNoteHint,
                      placeholderStyle: TextStyle(color: colors.textMuted),
                      style: TextStyle(color: colors.textPrimary),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: colors.surfaceHigh,
                        borderRadius: BorderRadius.circular(AppRadius.md),
                        border: Border.all(color: colors.border),
                      ),
                    );
                  },
                ),
                if (failed) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Semantics(
                    liveRegion: true,
                    child: Text(
                      l10n.reportFailed,
                      style: TextStyle(color: AppColors.of(ctx).error),
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                ElevatedButton(
                  onPressed: submitting
                      ? null
                      : () async {
                          setSheetState(() {
                            submitting = true;
                            failed = false;
                          });
                          final ok = await QuestionReportService().submitReport(
                            questionId: questionId,
                            reason: selected,
                            note: noteController.text,
                          );
                          if (!ctx.mounted) return;
                          if (ok) {
                            Navigator.of(ctx).pop();
                            IosHaptics.success();
                            if (context.mounted) {
                              IosFeedback.show(
                                context,
                                message: l10n.reportSubmitted,
                                tone: IosFeedbackTone.success,
                              );
                            }
                          } else {
                            IosHaptics.error();
                            setSheetState(() {
                              submitting = false;
                              failed = true;
                            });
                          }
                        },
                  child: submitting
                      ? const CupertinoActivityIndicator()
                      : Text(l10n.submitReport),
                ),
              ],
            ),
          );
        },
      );
    },
  );
  noteController.dispose();
}
