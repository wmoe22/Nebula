import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

import '../progress/ged_progress.dart';

const _dailyId = 100;
const _examOffsets = [30, 14, 7, 3, 1];
const _practicePayload = 'ged-practice';

/// Exam reminders use the device's calendar and fire at 9 AM local time.
Map<int, tz.TZDateTime> gedExamReminders({
  required DateTime examDate,
  required tz.TZDateTime now,
}) => {
  for (final days in _examOffsets)
    if (tz.TZDateTime(
          now.location,
          examDate.year,
          examDate.month,
          examDate.day - days,
          9,
        )
        case final date when date.isAfter(now))
      days: date,
};

tz.TZDateTime nextGedStudyReminder(tz.TZDateTime now, int minutes) {
  final today = tz.TZDateTime(
    now.location,
    now.year,
    now.month,
    now.day,
    minutes ~/ 60,
    minutes % 60,
  );
  return today.isAfter(now)
      ? today
      : tz.TZDateTime(
          now.location,
          now.year,
          now.month,
          now.day + 1,
          minutes ~/ 60,
          minutes % 60,
        );
}

class GedReminders {
  GedReminders._();

  static final instance = GedReminders._();

  static bool get supported =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  final _plugin = FlutterLocalNotificationsPlugin();
  final _taps = StreamController<void>.broadcast();
  Future<void>? _initializing;
  Future<void> _pending = Future.value();
  ({int minutes, int? day, DateTime? examDate, bool burmese, String zone})?
  _scheduled;

  Stream<void> get taps => _taps.stream;
  bool _pendingTap = false;

  bool get hasPracticeRequest => _pendingTap;

  bool takePracticeRequest() {
    final requested = _pendingTap;
    _pendingTap = false;
    return requested;
  }

  void _requestPractice() {
    _pendingTap = true;
    _taps.add(null);
  }

  Future<void> _initialize() async {
    try {
      await (_initializing ??= _initializePlugin());
    } catch (_) {
      _initializing = null;
      rethrow;
    }
  }

  Future<void> _initializePlugin() async {
    tz_data.initializeTimeZones();
    final initialized = await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('ic_study_reminder'),
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
      onDidReceiveNotificationResponse: (response) {
        if (response.payload == _practicePayload) _requestPractice();
      },
    );
    if (initialized != true) {
      throw StateError('Could not initialize reminders.');
    }
    final launch = await _plugin.getNotificationAppLaunchDetails();
    if (launch?.didNotificationLaunchApp == true &&
        launch?.notificationResponse?.payload == _practicePayload) {
      _requestPractice();
    }
  }

  Future<bool> requestPermission() async {
    if (!supported) return false;
    await _initialize();
    return switch (defaultTargetPlatform) {
      TargetPlatform.android =>
        await _plugin
                .resolvePlatformSpecificImplementation<
                  AndroidFlutterLocalNotificationsPlugin
                >()!
                .requestNotificationsPermission() ??
            false,
      TargetPlatform.iOS =>
        await _plugin
                .resolvePlatformSpecificImplementation<
                  IOSFlutterLocalNotificationsPlugin
                >()!
                .requestPermissions(alert: true, sound: true) ??
            false,
      _ => false,
    };
  }

  Future<void> synchronize(GedProgress? progress, {required bool burmese}) {
    if (!supported) return Future.value();
    final run = _pending.then((_) => _synchronize(progress, burmese: burmese));
    _pending = run.then<void>((_) {}, onError: (Object _, StackTrace _) {});
    return run;
  }

  Future<void> _synchronize(
    GedProgress? progress, {
    required bool burmese,
  }) async {
    await _initialize();
    if (progress == null || !progress.remindersEnabled) {
      _scheduled = null;
      final requests = await _plugin.pendingNotificationRequests();
      for (final request in requests) {
        if (request.payload == _practicePayload) {
          await _plugin.cancel(id: request.id);
        }
      }
      return;
    }

    final zone = (await FlutterTimezone.getLocalTimezone()).identifier;
    final now = tz.TZDateTime.now(tz.getLocation(zone));
    final examDate = progress.examDate;
    final exams = examDate == null
        ? <int, tz.TZDateTime>{}
        : gedExamReminders(examDate: examDate, now: now);
    final combine = exams.isNotEmpty && progress.reminderMinutes == 9 * 60;
    final plan = (
      minutes: progress.reminderMinutes,
      day: combine ? now.year * 10000 + now.month * 100 + now.day : null,
      examDate: progress.examDate,
      burmese: burmese,
      zone: zone,
    );
    if (plan == _scheduled) return;
    _scheduled = null;
    // Use the payload to remove older schedules, including reminders with
    // the former minutes goal and individual days from a previous exam plan.
    for (final request in await _plugin.pendingNotificationRequests()) {
      if (request.payload == _practicePayload) {
        await _plugin.cancel(id: request.id);
      }
    }
    final first = nextGedStudyReminder(now, plan.minutes);
    final dailyTitle = burmese
        ? 'GED လေ့ကျင့်ချိန်'
        : 'Time to study for the GED';
    final dailyBody = burmese
        ? 'သင်၏ နောက်ထပ် လေ့ကျင့်ခန်းကို စတင်ပါ။'
        : 'Open your next practice activity.';
    if (combine) {
      // iOS allows 64 pending requests. Refresh on foreground each calendar
      // day and keep all exam milestones, including ones beyond this window.
      for (var i = 0; i < 56; i++) {
        final date = tz.TZDateTime(
          now.location,
          first.year,
          first.month,
          first.day + i,
          9,
        );
        if (exams.containsValue(date)) continue;
        await _schedule(
          id: 500 + i,
          date: date,
          title: dailyTitle,
          body: dailyBody,
        );
      }
    } else {
      await _schedule(
        id: _dailyId,
        date: first,
        title: dailyTitle,
        body: dailyBody,
        daily: true,
      );
    }
    for (final MapEntry(key: days, value: date) in exams.entries) {
      await _schedule(
        id: _dailyId + days,
        date: date,
        title: burmese
            ? 'GED စာမေးပွဲဖြေရန် $days ရက် လိုပါသေးသည်'
            : days == 1
            ? 'Your GED exam is tomorrow'
            : 'Your GED exam is in $days days',
        body: burmese
            ? 'အချိန်တို လေ့ကျင့်ခန်းတစ်ခု ဖြေကြည့်ပါ။'
            : 'Open Practice for a quick review.',
      );
    }
    _scheduled = plan;
  }

  Future<void> _schedule({
    required int id,
    required tz.TZDateTime date,
    required String title,
    required String body,
    bool daily = false,
  }) => _plugin.zonedSchedule(
    id: id,
    scheduledDate: date,
    title: title,
    body: body,
    payload: _practicePayload,
    notificationDetails: const NotificationDetails(
      android: AndroidNotificationDetails('ged_reminders', 'GED reminders'),
      iOS: DarwinNotificationDetails(threadIdentifier: 'ged_reminders'),
    ),
    androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
    matchDateTimeComponents: daily ? DateTimeComponents.time : null,
  );
}
