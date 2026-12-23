import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/config/app_config.dart';
import '../../../core/theme/app_theme.dart';
import '../../content/content_models.dart';
import '../kanji_matcher.dart';

class OptionCardList extends StatelessWidget {
  const OptionCardList({
    super.key,
    required this.options,
    required this.selectedOption,
    required this.correctAnswer,
    required this.hasChecked,
    required this.onSelect,
    this.eliminatedOptions = const {},
    this.onToggleEliminate,
    this.textSizeFactor = 1,
  });

  final List<String> options;
  final String selectedOption;
  final String correctAnswer;
  final bool hasChecked;
  final ValueChanged<String> onSelect;
  final Set<String> eliminatedOptions;
  final ValueChanged<String>? onToggleEliminate;
  final double textSizeFactor;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final option in options)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _OptionTile(
              label: option,
              textSizeFactor: textSizeFactor,
              isSelected: selectedOption == option,
              isCorrectOption: option == correctAnswer,
              isEliminated: !hasChecked && eliminatedOptions.contains(option),
              hasChecked: hasChecked,
              onTap: hasChecked ? null : () => onSelect(option),
              onToggleEliminate: !hasChecked && onToggleEliminate != null
                  ? () => onToggleEliminate!(option)
                  : null,
            ),
          ),
      ],
    );
  }
}

class _OptionTile extends StatelessWidget {
  const _OptionTile({
    required this.label,
    required this.textSizeFactor,
    required this.isSelected,
    required this.isCorrectOption,
    required this.isEliminated,
    required this.hasChecked,
    required this.onTap,
    this.onToggleEliminate,
  });

  final String label;
  final double textSizeFactor;
  final bool isSelected;
  final bool isCorrectOption;
  final bool isEliminated;
  final bool hasChecked;
  final VoidCallback? onTap;
  final VoidCallback? onToggleEliminate;

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    Color borderColor = colors.border;
    Color fillColor = colors.surfaceLow;

    if (hasChecked) {
      if (isCorrectOption) {
        borderColor = colors.success;
        fillColor = colors.primaryContainer;
      } else if (isSelected) {
        borderColor = colors.error;
        fillColor = colors.errorContainer;
      }
    } else if (isSelected) {
      borderColor = colors.primary;
      fillColor = colors.primaryContainer;
    }

    const radius = BorderRadius.all(Radius.circular(AppRadius.md));
    return Material(
      color: fillColor,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        onLongPress: onToggleEliminate,
        borderRadius: radius,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 60),
          padding: const EdgeInsets.fromLTRB(20, 14, 12, 14),
          decoration: BoxDecoration(
            borderRadius: radius,
            border: Border.all(
              color: borderColor,
              width: isSelected || (hasChecked && isCorrectOption) ? 2 : 1.5,
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 150),
                  opacity: isEliminated ? 0.42 : 1.0,
                  child: Text(
                    label,
                    style:
                        AppTypeScale.callout(
                          context,
                          scale: textSizeFactor,
                          fontWeight: FontWeight.w600,
                          color: colors.textPrimary,
                        ).copyWith(
                          decoration: isEliminated
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                          decorationThickness: 2,
                        ),
                  ),
                ),
              ),
              if (onToggleEliminate != null)
                IconButton(
                  constraints: const BoxConstraints(
                    minWidth: 44,
                    minHeight: 44,
                  ),
                  tooltip: isEliminated
                      ? AppLocalizations.of(context).restoreOptionLabel
                      : AppLocalizations.of(context).eliminateOptionLabel,
                  onPressed: onToggleEliminate,
                  icon: Icon(
                    isEliminated
                        ? CupertinoIcons.arrow_uturn_left
                        : CupertinoIcons.strikethrough,
                    size: 18,
                    color: isEliminated ? colors.primary : colors.textMuted,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class SentenceReorderExercise extends StatelessWidget {
  const SentenceReorderExercise({
    super.key,
    required this.wordBank,
    required this.selectedIndexes,
    required this.hasChecked,
    required this.onToggleWord,
    required this.onClear,
  });

  final List<String> wordBank;
  final List<int> selectedIndexes;
  final bool hasChecked;
  final ValueChanged<int> onToggleWord;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.tapWordsHint,
          style: AppTypeScale.footnote(
            context,
            color: AppColors.of(context).textMuted,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          constraints: const BoxConstraints(minHeight: 64),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.of(context).surfaceLow,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(color: AppColors.of(context).border, width: 1),
          ),
          child: selectedIndexes.isEmpty
              ? Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    l10n.reorderPlaceholder,
                    style: AppTypeScale.footnote(
                      context,
                      color: AppColors.of(context).textMuted,
                    ),
                  ),
                )
              : Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final index in selectedIndexes)
                      ActionChip(
                        label: Text(
                          wordBank[index],
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        onPressed: hasChecked
                            ? null
                            : () => onToggleWord(index),
                      ),
                  ],
                ),
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (var index = 0; index < wordBank.length; index++)
              ChoiceChip(
                label: Text(
                  wordBank[index],
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                selected: selectedIndexes.contains(index),
                onSelected: hasChecked ? null : (_) => onToggleWord(index),
              ),
          ],
        ),
        if (!hasChecked && selectedIndexes.isNotEmpty)
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(onPressed: onClear, child: Text(l10n.clearWords)),
          ),
      ],
    );
  }
}

class ListeningAudioButton extends StatefulWidget {
  const ListeningAudioButton({super.key, required this.question});

  final QuestionItem question;

  @override
  State<ListeningAudioButton> createState() => _ListeningAudioButtonState();
}

class _ListeningAudioButtonState extends State<ListeningAudioButton> {
  AudioPlayer? _player;
  bool _loading = false;
  bool _failed = false;

  bool get _hasAudio {
    final question = widget.question;
    return (question.audioUrl?.trim().isNotEmpty ?? false) ||
        (!kIsWeb && question.localAudioPath != null);
  }

  @override
  void didUpdateWidget(covariant ListeningAudioButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.question.id != widget.question.id ||
        oldWidget.question.audioUrl != widget.question.audioUrl ||
        oldWidget.question.localAudioPath != widget.question.localAudioPath) {
      _resetPlayer();
    }
  }

  @override
  void dispose() {
    _resetPlayer();
    super.dispose();
  }

  void _resetPlayer({bool failed = false}) {
    final player = _player;
    _player = null;
    _loading = false;
    _failed = failed;
    player?.dispose().ignore();
  }

  Future<void> _togglePlayback() async {
    if (_loading) {
      setState(_resetPlayer);
      return;
    }

    final player = _player ?? AudioPlayer();
    try {
      if (_player == null) {
        setState(() {
          _player = player;
          _loading = true;
          _failed = false;
        });
        final localPath = widget.question.localAudioPath;
        final remoteUrl = widget.question.audioUrl;
        if (!kIsWeb && localPath != null && await File(localPath).exists()) {
          if (_player != player) return;
          await player
              .setFilePath(localPath)
              .timeout(const Duration(seconds: 12));
        } else if (remoteUrl != null && remoteUrl.trim().isNotEmpty) {
          if (_player != player) return;
          await player
              .setUrl(AppConfig.resolveStorageUrl(remoteUrl))
              .timeout(const Duration(seconds: 12));
        } else {
          throw StateError('Audio is unavailable.');
        }
        if (!mounted || _player != player) return;
        setState(() => _loading = false);
      }

      if (player.processingState == ProcessingState.completed) {
        await player.seek(Duration.zero);
        if (_player == player) await player.play();
      } else if (player.playing) {
        await player.pause();
      } else {
        await player.play();
      }
    } catch (_) {
      if (mounted && _player == player) {
        setState(() => _resetPlayer(failed: true));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return StreamBuilder<PlayerState>(
      stream: _player?.playerStateStream,
      builder: (context, snapshot) {
        final playing =
            _player?.playing == true &&
            _player?.processingState != ProcessingState.completed;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            OutlinedButton.icon(
              onPressed: _hasAudio ? _togglePlayback : null,
              icon: _loading
                  ? const CupertinoActivityIndicator()
                  : Icon(
                      playing
                          ? CupertinoIcons.pause_fill
                          : CupertinoIcons.play_fill,
                    ),
              label: Text(
                _loading
                    ? l10n.cancelAudioLoading
                    : playing
                    ? l10n.pauseAudio
                    : l10n.playAudio,
              ),
            ),
            if (!_hasAudio || _failed)
              Semantics(
                liveRegion: true,
                child: Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.xs),
                  child: Text(
                    _failed ? l10n.audioLoadFailed : l10n.noAudioAvailable,
                    textAlign: TextAlign.center,
                    style: AppTypeScale.footnote(
                      context,
                      color: AppColors.of(context).textSecondary,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class KanjiDrawExercise extends StatefulWidget {
  const KanjiDrawExercise({
    super.key,
    required this.targetKanji,
    required this.hasChecked,
    required this.onResultChanged,
  });

  final String targetKanji;
  final bool hasChecked;
  final ValueChanged<String> onResultChanged;

  @override
  State<KanjiDrawExercise> createState() => _KanjiDrawExerciseState();
}

class _KanjiDrawExerciseState extends State<KanjiDrawExercise> {
  static const double _canvasDimension = 240;
  final List<List<Offset>> _strokes = [];
  List<Offset> _activeStroke = [];
  bool _showHint = false;
  int _drawingRevision = 0;
  bool _typing = false;

  @override
  void didUpdateWidget(covariant KanjiDrawExercise oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.targetKanji != widget.targetKanji) {
      _drawingRevision++;
      _typing = false;
      _strokes.clear();
      _activeStroke = [];
      _showHint = false;
    }
  }

  Future<void> _evaluate() async {
    final revision = ++_drawingRevision;
    widget.onResultChanged('');
    if (_strokes.isEmpty) return;
    final result = await KanjiMatcher.evaluate(
      targetKanji: widget.targetKanji,
      strokes: List.of(_strokes),
      canvasSize: const Size(_canvasDimension, _canvasDimension),
    );
    if (!mounted || revision != _drawingRevision || widget.hasChecked) return;
    widget.onResultChanged(
      result.isMatch ? widget.targetKanji : '__kanji_mismatch__',
    );
  }

  void _undo() {
    if (widget.hasChecked || _strokes.isEmpty) return;
    setState(() => _strokes.removeLast());
    _evaluate();
  }

  void _clear() {
    if (widget.hasChecked || _strokes.isEmpty) return;
    _drawingRevision++;
    setState(() {
      _strokes.clear();
      _activeStroke = [];
    });
    widget.onResultChanged('');
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final l10n = AppLocalizations.of(context);
    return Column(
      children: [
        if (_typing)
          TextFormField(
            enabled: !widget.hasChecked,
            decoration: InputDecoration(labelText: l10n.kanjiTypeLabel),
            onChanged: widget.onResultChanged,
          )
        else
          Center(
            child: Container(
              width: _canvasDimension,
              height: _canvasDimension,
              decoration: BoxDecoration(
                color: colors.surfaceLow,
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(color: colors.border, width: 1),
              ),
              clipBehavior: Clip.antiAlias,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  if (_showHint)
                    IgnorePointer(
                      child: Text(
                        widget.targetKanji,
                        style: TextStyle(
                          fontSize: 168,
                          fontFamily: 'NotoJapanese',
                          fontWeight: FontWeight.w500,
                          color: colors.textMuted.withValues(alpha: 0.22),
                        ),
                      ),
                    ),
                  Listener(
                    behavior: HitTestBehavior.opaque,
                    onPointerDown: widget.hasChecked
                        ? null
                        : (event) {
                            _drawingRevision++;
                            widget.onResultChanged('');
                            setState(() {
                              _showHint = false;
                              _activeStroke = [event.localPosition];
                            });
                          },
                    onPointerMove: widget.hasChecked
                        ? null
                        : (event) {
                            setState(() {
                              _activeStroke.add(event.localPosition);
                            });
                          },
                    onPointerCancel: (_) {
                      setState(() => _activeStroke = []);
                      _evaluate();
                    },
                    onPointerUp: widget.hasChecked
                        ? null
                        : (_) {
                            if (_activeStroke.isNotEmpty) {
                              setState(() {
                                _strokes.add(_activeStroke);
                                _activeStroke = [];
                              });
                              _evaluate();
                            }
                          },
                    child: CustomPaint(
                      size: const Size(_canvasDimension, _canvasDimension),
                      painter: _KanjiCanvasPainter(
                        strokes: _strokes,
                        activeStroke: _activeStroke,
                        strokeColor: colors.textPrimary,
                        gridColor: colors.border,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 12),
        Wrap(
          alignment: WrapAlignment.center,
          children: [
            TextButton(
              onPressed: widget.hasChecked
                  ? null
                  : () {
                      _drawingRevision++;
                      widget.onResultChanged('');
                      setState(() => _typing = !_typing);
                      if (!_typing) _evaluate();
                    },
              child: Text(_typing ? l10n.kanjiDrawLabel : l10n.kanjiTypeLabel),
            ),
            if (!_typing)
              TextButton.icon(
                onPressed: widget.hasChecked || _activeStroke.isNotEmpty
                    ? null
                    : () => setState(() => _showHint = !_showHint),
                icon: Icon(
                  _showHint ? CupertinoIcons.eye_slash : CupertinoIcons.eye,
                  size: 16,
                ),
                label: Text(_showHint ? l10n.hideHintLabel : l10n.hintLabel),
              ),
            if (!_typing)
              TextButton.icon(
                onPressed: widget.hasChecked || _strokes.isEmpty ? null : _undo,
                icon: const Icon(CupertinoIcons.arrow_uturn_left, size: 16),
                label: Text(l10n.undoLabel),
              ),
            if (!_typing)
              TextButton.icon(
                onPressed: widget.hasChecked || _strokes.isEmpty
                    ? null
                    : _clear,
                icon: const Icon(CupertinoIcons.trash, size: 16),
                label: Text(l10n.clearWords),
              ),
          ],
        ),
      ],
    );
  }
}

class _KanjiCanvasPainter extends CustomPainter {
  const _KanjiCanvasPainter({
    required this.strokes,
    required this.activeStroke,
    required this.strokeColor,
    required this.gridColor,
  });

  final List<List<Offset>> strokes;
  final List<Offset> activeStroke;
  final Color strokeColor;
  final Color gridColor;

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = gridColor.withValues(alpha: 0.65)
      ..strokeWidth = 1;
    final midX = size.width / 2;
    final midY = size.height / 2;
    const dash = 6.0;
    const gap = 5.0;
    for (var x = 0.0; x < size.width; x += dash + gap) {
      canvas.drawLine(
        Offset(x, midY),
        Offset((x + dash).clamp(0, size.width), midY),
        gridPaint,
      );
    }
    for (var y = 0.0; y < size.height; y += dash + gap) {
      canvas.drawLine(
        Offset(midX, y),
        Offset(midX, (y + dash).clamp(0, size.height)),
        gridPaint,
      );
    }

    final paint = Paint()
      ..color = strokeColor
      ..strokeWidth = 10
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    for (final stroke in [
      ...strokes,
      if (activeStroke.isNotEmpty) activeStroke,
    ]) {
      if (stroke.length == 1) {
        canvas.drawCircle(stroke.first, 5, paint..style = PaintingStyle.fill);
        paint.style = PaintingStyle.stroke;
        continue;
      }
      final path = Path()..moveTo(stroke.first.dx, stroke.first.dy);
      for (var i = 1; i < stroke.length; i++) {
        path.lineTo(stroke[i].dx, stroke[i].dy);
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _KanjiCanvasPainter oldDelegate) => true;
}
