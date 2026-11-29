import 'package:clock/clock.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';
import 'package:tat_ccu/data/repositories/ecourse_auth_repository.dart';
import 'package:tat_ccu/data/repositories/ecourse_repository.dart';
import 'package:tat_ccu/data/services/demo_data.dart';
import 'package:tat_ccu/l10n/app_localizations.dart';
import 'package:tat_ccu/ui/core/theme.dart';
import 'package:tat_ccu/ui/courses/attendance_scan_screen.dart';
import 'package:tat_ccu/ui/today/today_screen.dart';

void main() {
  test('only eCourse2 attendance links are opened', () {
    bool ok(String url) => isAttendanceLink(Uri.parse(url));
    expect(
      ok(
        'https://ecourse2.ccu.edu.tw/mod/attendance/attendance.php?qrpass=abc123&sessid=42',
      ),
      isTrue,
    );
    expect(
      ok('https://ecourse2.ccu.edu.tw/mod/attendance/attendance.php?sessid=x'),
      isFalse,
    );
    expect(
      ok('http://ecourse2.ccu.edu.tw/mod/attendance/attendance.php?sessid=42'),
      isFalse,
    );
    expect(
      ok('https://evil.example/mod/attendance/attendance.php?sessid=42'),
      isFalse,
    );
    expect(ok('https://ecourse2.ccu.edu.tw/login/logout.php'), isFalse);
    expect(ok('tat-ccu-demo:attendance'), isFalse);
  });

  testWidgets('attendance is available before the next class starts', (
    tester,
  ) async {
    FlutterSecureStorage.setMockInitialValues({'ecourse2_token': 'real'});
    final auth = EcourseAuthRepository(storage: const FlutterSecureStorage());
    await auth.load();
    addTearDown(auth.dispose);
    final l10n = lookupAppLocalizations(const Locale('zh'));

    await withClock(Clock.fixed(DateTime(2026, 10, 20, 8)), () async {
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider.value(value: auth),
            Provider(create: (_) => EcourseRepository(DemoMoodleClient())),
          ],
          child: MaterialApp(
            theme: buildTheme(Brightness.light),
            locale: const Locale('zh'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const TodayScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(l10n.nextClass), findsWidgets);
      expect(find.text(l10n.inClass), findsNothing);
      expect(find.text(l10n.takeAttendance).hitTestable(), findsOneWidget);
      await tester.pumpWidget(const SizedBox.shrink());
    });
  });

  testWidgets('demo attendance can be completed on a day with no classes', (
    tester,
  ) async {
    FlutterSecureStorage.setMockInitialValues({'demo_account': '1'});
    final auth = EcourseAuthRepository(storage: const FlutterSecureStorage());
    await auth.load();
    addTearDown(auth.dispose);
    final l10n = lookupAppLocalizations(const Locale('zh'));

    await withClock(Clock.fixed(DateTime(2026, 10, 25, 12)), () async {
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider.value(value: auth),
            Provider(create: (_) => EcourseRepository(auth.client())),
          ],
          child: MaterialApp(
            theme: buildTheme(Brightness.light),
            locale: const Locale('zh'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const TodayScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text(l10n.todayNoClasses), findsOneWidget);

      Future<void> simulateScan() async {
        await tester.tap(find.text(l10n.demoAttendance));
        await tester.pumpAndSettle();
        expect(find.text(l10n.demoAttendanceScan), findsOneWidget);
        expect(find.byType(MobileScanner), findsNothing);
        final code = tester.widget<Image>(find.byType(Image));
        expect(code.semanticLabel, l10n.demoAttendanceCode);
        await tester.tap(find.text(l10n.demoAttendanceScan));
        await tester.pumpAndSettle();
        expect(find.text(l10n.demoAttendanceConfirm), findsOneWidget);
      }

      await simulateScan();
      await tester.tap(find.text(l10n.cancel));
      await tester.pumpAndSettle();
      expect(find.text(l10n.demoAttendanceSuccess), findsNothing);

      await simulateScan();
      await tester.tap(find.text(l10n.submit));
      await tester.pumpAndSettle();
      expect(find.text(l10n.demoAttendanceSuccess), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
    });
  });
}
