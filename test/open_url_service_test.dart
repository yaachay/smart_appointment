import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_appointment/core/services/open_url_service.dart';

const _urlLauncherChannel = MethodChannel('plugins.flutter.io/url_launcher');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final calls = <MethodCall>[];
  var launchResult = true;

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  setUp(() {
    calls.clear();
    launchResult = true;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_urlLauncherChannel, (call) async {
          calls.add(call);
          return launchResult;
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_urlLauncherChannel, null);
  });

  testWidgets('launches valid targets and reports launch failure', (
    tester,
  ) async {
    final context = await _pumpApp(tester);

    await OpenUrlService.email(
      context,
      ' support@example.com ',
      subject: 'Appointment help',
      body: 'Hello & thank you',
    );
    final emailUri = Uri.parse(_launchedUrl(calls[0]));
    expect(emailUri.scheme, 'mailto');
    expect(emailUri.path, 'support@example.com');
    expect(emailUri.queryParameters, {
      'subject': 'Appointment help',
      'body': 'Hello & thank you',
    });

    await OpenUrlService.phone(context, '+1 (555) 010-1234');
    final phoneUri = Uri.parse(_launchedUrl(calls[1]));
    expect(phoneUri.scheme, 'tel');
    expect(phoneUri.path, '+15550101234');

    await OpenUrlService.url(context, 'https://example.com/help?from=app');
    expect(_launchedUrl(calls[2]), 'https://example.com/help?from=app');

    expect(
      () => OpenUrlService.url(context, 'javascript:alert(1)'),
      throwsArgumentError,
    );

    launchResult = false;
    expect(await OpenUrlService.url(context, 'https://example.com'), isFalse);
    await tester.pump();
    expect(find.byType(SnackBar), findsOneWidget);
  });
}

Future<BuildContext> _pumpApp(WidgetTester tester) async {
  late BuildContext context;
  await tester.pumpWidget(
    EasyLocalization(
      supportedLocales: const [Locale('en', 'US')],
      fallbackLocale: const Locale('en', 'US'),
      path: 'assets/translations',
      child: Builder(
        builder: (localizationContext) => MaterialApp(
          locale: localizationContext.locale,
          supportedLocales: localizationContext.supportedLocales,
          localizationsDelegates: localizationContext.localizationDelegates,
          home: Scaffold(
            body: Builder(
              builder: (scaffoldContext) {
                context = scaffoldContext;
                return const SizedBox();
              },
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return context;
}

String _launchedUrl(MethodCall call) {
  expect(call.method, 'launch');
  return (call.arguments as Map<Object?, Object?>)['url']! as String;
}
