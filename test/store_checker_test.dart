import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:store_checker/store_checker.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const MethodChannel channel = MethodChannel('store_checker');
  final List<MethodCall> log = <MethodCall>[];
  String? platformResponse;

  setUp(() {
    log.clear();
    platformResponse = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
      log.add(methodCall);
      return platformResponse;
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  test('getSource queries the platform channel', () async {
    await StoreChecker.getSource;

    expect(log, <Matcher>[isMethodCall('getSource', arguments: null)]);
  });

  test('getSource maps the platform response for the host platform', () async {
    if (Platform.isMacOS) {
      platformResponse = 'AppStore';
      expect(await StoreChecker.getSource, Source.IS_INSTALLED_FROM_APP_STORE);
    } else if (Platform.isLinux || Platform.isWindows) {
      platformResponse = 'AppStore';
      expect(await StoreChecker.getSource, Source.UNKNOWN);
    }
  });
}
