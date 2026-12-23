import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

class KanjiMatchResult {
  const KanjiMatchResult({
    required this.isMatch,
    required this.recall,
    required this.precision,
  });

  final bool isMatch;
  final double recall;
  final double precision;
}

class KanjiMatcher {
  static const int gridSize = 32;

  /// Pure grid comparison helper (testable without offscreen font rasterization).
  static KanjiMatchResult evaluateStrokeGrid({
    required List<bool> targetMask,
    required List<bool> userMask,
    int size = gridSize,
    int dilationRadius = 2,
    double minRecall = 0.45,
    double minPrecision = 0.50,
  }) {
    final targetDilated = _dilate(targetMask, size, dilationRadius);
    final userDilated = _dilate(userMask, size, dilationRadius);

    var targetCount = 0;
    var coveredTarget = 0;
    var userCount = 0;
    var accurateUser = 0;

    for (var i = 0; i < size * size; i++) {
      if (targetMask[i]) {
        targetCount++;
        if (userDilated[i]) coveredTarget++;
      }
      if (userMask[i]) {
        userCount++;
        if (targetDilated[i]) accurateUser++;
      }
    }

    if (targetCount == 0 || userCount == 0) {
      return const KanjiMatchResult(isMatch: false, recall: 0, precision: 0);
    }

    final recall = coveredTarget / targetCount;
    final precision = accurateUser / userCount;
    return KanjiMatchResult(
      isMatch: recall >= minRecall && precision >= minPrecision,
      recall: recall,
      precision: precision,
    );
  }

  static List<bool> _dilate(List<bool> mask, int size, int radius) {
    final out = List<bool>.filled(size * size, false);
    for (var y = 0; y < size; y++) {
      for (var x = 0; x < size; x++) {
        if (!mask[y * size + x]) continue;
        for (var dy = -radius; dy <= radius; dy++) {
          for (var dx = -radius; dx <= radius; dx++) {
            final nx = x + dx;
            final ny = y + dy;
            if (nx >= 0 && nx < size && ny >= 0 && ny < size) {
              out[ny * size + nx] = true;
            }
          }
        }
      }
    }
    return out;
  }

  /// Rasterizes both the target kanji character and the user's drawn strokes
  /// onto a 32x32 grid and verifies shape overlap.
  static Future<KanjiMatchResult> evaluate({
    required String targetKanji,
    required List<List<Offset>> strokes,
    required Size canvasSize,
  }) async {
    if (targetKanji.trim().isEmpty ||
        strokes.isEmpty ||
        canvasSize.width <= 0 ||
        canvasSize.height <= 0) {
      return const KanjiMatchResult(isMatch: false, recall: 0, precision: 0);
    }

    final targetMask = await _rasterizeKanji(targetKanji.trim());
    final userMask = _rasterizeStrokes(strokes, canvasSize);
    return evaluateStrokeGrid(targetMask: targetMask, userMask: userMask);
  }

  static Future<List<bool>> _rasterizeKanji(String kanji) async {
    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);
    final painter = TextPainter(
      text: TextSpan(
        text: kanji,
        style: const TextStyle(
          fontSize: 24,
          fontFamily: 'NotoJapanese',
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    final offset = Offset(
      (gridSize - painter.width) / 2,
      (gridSize - painter.height) / 2,
    );
    painter.paint(canvas, offset);

    final picture = recorder.endRecording();
    final image = await picture.toImage(gridSize, gridSize);
    picture.dispose();
    final byteData = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
    image.dispose();
    if (byteData == null) {
      return List<bool>.filled(gridSize * gridSize, false);
    }
    final Uint8List bytes = byteData.buffer.asUint8List();
    final mask = List<bool>.filled(gridSize * gridSize, false);
    for (var i = 0; i < gridSize * gridSize; i++) {
      final alpha = bytes[i * 4 + 3];
      if (alpha > 40) {
        mask[i] = true;
      }
    }
    return mask;
  }

  static List<bool> _rasterizeStrokes(
    List<List<Offset>> strokes,
    Size canvasSize,
  ) {
    final mask = List<bool>.filled(gridSize * gridSize, false);
    void markPoint(Offset p) {
      final gx = ((p.dx / canvasSize.width) * (gridSize - 1)).round().clamp(
        0,
        gridSize - 1,
      );
      final gy = ((p.dy / canvasSize.height) * (gridSize - 1)).round().clamp(
        0,
        gridSize - 1,
      );
      mask[gy * gridSize + gx] = true;
    }

    for (final stroke in strokes) {
      if (stroke.isEmpty) continue;
      markPoint(stroke.first);
      for (var i = 1; i < stroke.length; i++) {
        final a = stroke[i - 1];
        final b = stroke[i];
        final dist = (b - a).distance;
        final steps = (dist / 4).ceil().clamp(1, 64);
        for (var s = 1; s <= steps; s++) {
          final t = s / steps;
          markPoint(Offset(a.dx + (b.dx - a.dx) * t, a.dy + (b.dy - a.dy) * t));
        }
      }
    }
    return mask;
  }
}
