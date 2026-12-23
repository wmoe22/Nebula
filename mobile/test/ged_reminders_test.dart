import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:jlpt_n5_mobile/features/ged/progress/ged_progress.dart';
import 'package:jlpt_n5_mobile/features/ged/reminders/ged_reminders.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(tz_data.initializeTimeZones);

  test('exam reminders get closer together and skip past dates', () {
    final zone = tz.getLocation('Asia/Bangkok');
    final exam = DateTime(2027, 1, 20);
    final upcoming = gedExamReminders(
      examDate: exam,
      now: tz.TZDateTime(zone, 2026, 12, 1),
    );
    expect(upcoming.keys, [30, 14, 7, 3, 1]);
    expect(upcoming[30], tz.TZDateTime(zone, 2026, 12, 21, 9));
    expect(upcoming[1], tz.TZDateTime(zone, 2027, 1, 19, 9));
    expect(gedExamReminders(examDate: exam, now: upcoming[7]!).keys, [3, 1]);
    expect(gedExamReminders(examDate: exam, now: upcoming[1]!), isEmpty);
  });

  test('a daily reminder keeps its wall-clock time across DST', () {
    final zone = tz.getLocation('America/New_York');
    final now = tz.TZDateTime(zone, 2027, 3, 13, 19, 15);
    final next = nextGedStudyReminder(now, 19 * 60 + 15);
    expect(next, tz.TZDateTime(zone, 2027, 3, 14, 19, 15));
    expect(next.difference(now), const Duration(hours: 23));
  });

  test(
    'reminder preferences default off and persist for one account',
    () async {
      SharedPreferences.setMockInitialValues({});
      final original = await loadGedProgress('learner');
      expect(original.remindersEnabled, isFalse);
      await original
          .copyWith(remindersEnabled: true, reminderMinutes: 485)
          .save('learner');
      final updated = await loadGedProgress('learner');
      expect(updated.remindersEnabled, isTrue);
      expect(updated.reminderMinutes, 485);
      expect((await loadGedProgress('other')).remindersEnabled, isFalse);
    },
  );

  test('legacy minute goal is removed while study preferences survive', () async {
    SharedPreferences.setMockInitialValues({
      'ged_practice_v1.learner':
          '{"answered":["math.1"],"diagnosticOffered":true,"diagnosticCompleted":false,"diagnosticCorrect":null,"dailyGoalMinutes":15,"examDate":"2027-03-02","goalScore":600,"remindersEnabled":true,"reminderMinutes":710}',
    });
    final migrated = await loadGedProgress('learner');
    expect(migrated.answered, {'math.1'});
    expect(migrated.examDate, DateTime(2027, 3, 2));
    expect(migrated.goalScore, 600);
    expect(migrated.reminderMinutes, 710);
    expect(migrated.remindersEnabled, true);
    await migrated.save('learner');
    expect(
      (await SharedPreferences.getInstance()).getString(
        'ged_practice_v1.learner',
      ),
      isNot(contains('dailyGoalMinutes')),
    );
  });

  test(
    'permission, schedule changes, and cancellation reach Android',
    () async {
      const notifications = MethodChannel(
        'dexterous.com/flutter/local_notifications',
      );
      const timezone = MethodChannel('flutter_timezone');
      final messenger =
          TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
      final pending = <int, Map<Object?, Object?>>{};
      var allowed = false;
      var scheduledCount = 0;
      messenger.setMockMethodCallHandler(timezone, (_) async => 'Asia/Bangkok');
      messenger.setMockMethodCallHandler(notifications, (call) async {
        switch (call.method) {
          case 'getNotificationAppLaunchDetails':
            return {
              'notificationLaunchedApp': true,
              'notificationResponse': {
                'notificationResponseType': 0,
                'payload': 'ged-practice',
              },
            };
          case 'initialize':
            return true;
          case 'requestNotificationsPermission':
            return allowed;
          case 'pendingNotificationRequests':
            return pending.values.toList();
          case 'zonedSchedule':
            final arguments = call.arguments as Map<Object?, Object?>;
            pending[arguments['id'] as int] = arguments;
            scheduledCount++;
          case 'cancel':
            pending.remove(call.arguments['id']);
          default:
            fail('Unexpected notification call: ${call.method}');
        }
        return null;
      });
      addTearDown(() {
        messenger.setMockMethodCallHandler(notifications, null);
        messenger.setMockMethodCallHandler(timezone, null);
      });

      AndroidFlutterLocalNotificationsPlugin.registerWith();
      final reminders = GedReminders.instance;
      expect(await reminders.requestPermission(), isFalse);
      expect(reminders.takePracticeRequest(), isTrue);
      expect(reminders.takePracticeRequest(), isFalse);
      expect(pending, isEmpty);
      allowed = true;
      expect(await reminders.requestPermission(), isTrue);
      final now = tz.TZDateTime.now(tz.getLocation('Asia/Bangkok'));
      final original = GedProgress(
        remindersEnabled: true,
        examDate: DateTime(now.year, now.month, now.day + 45),
      );
      await reminders.synchronize(original, burmese: false);
      expect(pending, hasLength(6));
      expect(
        pending.values.where(
          (entry) => entry.containsKey('matchDateTimeComponents'),
        ),
        hasLength(1),
      );
      expect(
        pending.values.map((entry) => entry['title']),
        contains('Your GED exam is tomorrow'),
      );
      await reminders.synchronize(original, burmese: false);
      expect(scheduledCount, 6);

      final revised = original.copyWith(
        examDate: DateTime(now.year, now.month, now.day + 2),
        reminderMinutes: 480,
      );
      await reminders.synchronize(revised, burmese: false);
      expect(pending, hasLength(2));
      expect(
        pending.values.map((entry) => entry['body']),
        contains('Open your next practice activity.'),
      );
      await reminders.synchronize(
        revised.copyWith(reminderMinutes: 9 * 60),
        burmese: false,
      );
      expect(pending.values, hasLength(56));
      final dates = pending.values.map((e) => e['scheduledDateTime']).toSet();
      expect(dates, hasLength(56));
      expect(
        pending.values.where((e) => e['title'] == 'Your GED exam is tomorrow'),
        hasLength(1),
      );
      await reminders.synchronize(
        revised.copyWith(remindersEnabled: false),
        burmese: false,
      );
      expect(pending, isEmpty);
    },
  );
}
