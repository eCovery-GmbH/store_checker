import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';

import 'src/source.dart';

export 'src/source.dart' show Source;

/// Store Checker is useful to find the origin of installed apk/ipa
class StoreChecker {
  static const MethodChannel _channel = MethodChannel('store_checker');

  /// Get origin of installed apk/ipa
  static Future<Source> get getSource async {
    final String? sourceName =
        await _channel.invokeMethod<String>('getSource');
    if (Platform.isAndroid) {
      return sourceFromAndroidInstaller(sourceName);
    }
    if (Platform.isIOS || Platform.isMacOS) {
      return sourceFromDarwinEnvironment(sourceName);
    }
    // Installed from Unknown source
    return Source.UNKNOWN;
  }
}
