import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../core/config/app_config.dart';
import '../../core/db/app_database.dart';
import 'content_models.dart';

class UnitPackEntry {
  const UnitPackEntry({
    required this.unit,
    required this.status,
    required this.cachedVersion,
    required this.lessons,
  });

  final UnitSummary unit;
  final UnitDownloadStatus status;
  final int? cachedVersion;
  final List<LessonItem> lessons;
}

class ContentRepository {
  ContentRepository({
    required this.db,
    http.Client? httpClient,
    Future<Directory> Function()? documentsDirProvider,
  }) : _http = httpClient ?? http.Client(),
       _documentsDirProvider =
           documentsDirProvider ?? getApplicationDocumentsDirectory;

  final AppDatabase db;
  final http.Client _http;
  final Future<Directory> Function() _documentsDirProvider;

  Future<List<UnitSummary>> fetchRemoteUnits() async {
    final uri = Uri.parse('${AppConfig.apiBaseUrl}/content/units');
    final response = await _http.get(uri).timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) {
      throw HttpException('Failed to load units (${response.statusCode})');
    }
    final decoded = jsonDecode(response.body) as List<dynamic>;
    return decoded
        .map((e) => UnitSummary.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<UnitPack> fetchRemoteUnitPack(String unitId) async {
    final uri = Uri.parse('${AppConfig.apiBaseUrl}/content/units/$unitId/pack');
    final response = await _http.get(uri).timeout(const Duration(seconds: 20));
    if (response.statusCode != 200) {
      throw HttpException('Failed to load unit pack (${response.statusCode})');
    }
    return UnitPack.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
  }

  Future<void> downloadAndCacheUnit(String unitId) async {
    final pack = await fetchRemoteUnitPack(unitId);
    final localAudioMap = <String, String>{};
    if (!kIsWeb) {
      final docsDir = await _documentsDirProvider();
      final audioDir = Directory(p.join(docsDir.path, 'audio'));
      if (!await audioDir.exists()) {
        await audioDir.create(recursive: true);
      }

      for (final lesson in pack.lessons) {
        for (final q in lesson.questions) {
          final rawUrl = q.audioUrl;
          if (rawUrl == null || rawUrl.isEmpty) continue;
          final url = AppConfig.resolveStorageUrl(rawUrl);
          try {
            final res = await _http
                .get(Uri.parse(url))
                .timeout(const Duration(seconds: 15));
            if (res.statusCode == 200 && res.bodyBytes.isNotEmpty) {
              final filePath = p.join(audioDir.path, '${q.id}.mp3');
              await File(filePath).writeAsBytes(res.bodyBytes, flush: true);
              localAudioMap[q.id] = filePath;
            }
          } catch (_) {
            // Keep remote URL fallback if an optional placeholder audio file is not uploaded yet.
          }
        }
      }
    }

    await db.saveUnitPack(pack, localAudioByQuestionId: localAudioMap);
  }

  Future<void> removeCachedUnit(String unitId) async {
    await db.deleteCachedUnit(unitId);
  }

  /// Automatically fetches published units and updated unit packs over the
  /// network so users can start studying immediately without manual downloads.
  Future<bool> syncPublishedContentOnline() async {
    var updated = false;
    try {
      final remoteUnits = await fetchRemoteUnits();
      final cachedUnits = await db.getCachedUnits();
      final cachedById = {for (final u in cachedUnits) u.id: u};
      for (final unit in remoteUnits) {
        final cached = cachedById[unit.id];
        if (cached == null || unit.version > cached.version) {
          try {
            final pack = await fetchRemoteUnitPack(unit.id);
            await db.saveUnitPack(pack);
            updated = true;
          } catch (_) {
            // An unavailable pack should not block the other units.
          }
        }
      }
    } catch (_) {
      // Fall back to any cached content if the network or backend is unavailable.
    }
    return updated;
  }

  Future<({List<UnitPackEntry> entries, bool isOfflineFallback})>
  loadUnitsWithCacheStatus({Set<String> downloadingIds = const {}}) async {
    final cachedUnits = await db.getCachedUnits();
    final cachedById = {for (final u in cachedUnits) u.id: u};

    List<UnitSummary> remoteUnits = [];
    var isOffline = false;
    try {
      remoteUnits = await fetchRemoteUnits();
    } catch (_) {
      isOffline = true;
    }

    final merged = <String, UnitSummary>{};
    for (final u in cachedUnits) {
      merged[u.id] = u;
    }
    for (final u in remoteUnits) {
      merged[u.id] = u;
    }

    final sorted = merged.values.toList()
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));

    final entries = <UnitPackEntry>[];
    for (final unit in sorted) {
      final cached = cachedById[unit.id];
      final UnitDownloadStatus status;
      if (downloadingIds.contains(unit.id)) {
        status = UnitDownloadStatus.downloading;
      } else if (cached == null) {
        status = UnitDownloadStatus.notDownloaded;
      } else if (!isOffline && unit.version > cached.version) {
        status = UnitDownloadStatus.updateAvailable;
      } else {
        status = UnitDownloadStatus.downloaded;
      }

      final lessons = cached != null
          ? await db.getCachedLessonsForUnit(unit.id)
          : const <LessonItem>[];

      entries.add(
        UnitPackEntry(
          unit: unit,
          status: status,
          cachedVersion: cached?.version,
          lessons: lessons,
        ),
      );
    }

    return (entries: entries, isOfflineFallback: isOffline);
  }
}

final contentRepositoryProvider = Provider<ContentRepository>((ref) {
  final db = ref.watch(appDatabaseProvider);
  return ContentRepository(db: db);
});
