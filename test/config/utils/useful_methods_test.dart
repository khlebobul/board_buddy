import 'package:board_buddy/config/utils/useful_methods.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:package_info_plus/package_info_plus.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('board_buddy/device_info');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  setUp(() {
    PackageInfo.setMockInitialValues(
      appName: 'Board Buddy',
      packageName: 'com.khlebobul.board_buddy',
      version: '3.1.2',
      buildNumber: '20',
      buildSignature: '',
    );
    messenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'getInfo');
      return {
        'osName': 'iOS',
        'osVersion': '27.2',
        'model': 'iPhone18,4',
      };
    });
  });

  tearDown(() => messenger.setMockMethodCallHandler(channel, null));

  test('emailUri includes diagnostics and encodes subject without plus signs',
      () async {
    final uri = await emailUri('hello@example.com', 'feature request');

    expect(uri.scheme, 'mailto');
    expect(uri.path, 'hello@example.com');
    expect(uri.queryParameters['subject'], 'feature request Board Buddy');
    expect(uri.toString(), isNot(contains('+')));
    expect(
        uri.queryParameters['body'],
        '\n\n--------------------------------------\n'
        'Application Name: Board Buddy\n'
        'iOS: 27.2\n'
        'Device Model: iPhone18,4\n'
        'App Version: 3.1.2\n'
        'App Build: 20');
  });

  test('emailUri includes Android diagnostics', () async {
    messenger.setMockMethodCallHandler(
        channel,
        (_) async => {
              'osName': 'Android',
              'osVersion': '16',
              'model': 'Pixel 9',
            });
    final uri = await emailUri('hello@example.com', 'bug & feedback');
    expect(uri.queryParameters['subject'], 'bug & feedback Board Buddy');
    expect(uri.queryParameters['body'],
        contains('Android: 16\nDevice Model: Pixel 9'));
  });

  test('emailUri still works when device diagnostics are unavailable',
      () async {
    messenger.setMockMethodCallHandler(channel, (_) async {
      throw PlatformException(code: 'unavailable');
    });
    final uri = await emailUri('hello@example.com', 'feedback');
    expect(uri.queryParameters['body'], contains('Device Model: unknown'));
    expect(uri.queryParameters['body'], contains('App Build: 20'));

    messenger.setMockMethodCallHandler(channel, null);
    final withoutPlugin = await emailUri('hello@example.com', 'feedback');
    expect(withoutPlugin.queryParameters['body'],
        contains('Device Model: unknown'));
  });
}
