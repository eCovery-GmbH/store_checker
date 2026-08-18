import 'package:flutter_test/flutter_test.dart';
import 'package:store_checker/src/source.dart';

void main() {
  group('sourceFromAndroidInstaller', () {
    test('reports a local install when there is no installing package', () {
      expect(
        sourceFromAndroidInstaller(null),
        Source.IS_INSTALLED_FROM_LOCAL_SOURCE,
      );
    });

    test('maps every known installer package', () {
      expect(
        sourceFromAndroidInstaller('com.android.vending'),
        Source.IS_INSTALLED_FROM_PLAY_STORE,
      );
      expect(
        sourceFromAndroidInstaller('com.google.android.packageinstaller'),
        Source.IS_INSTALLED_FROM_PLAY_PACKAGE_INSTALLER,
      );
      expect(
        sourceFromAndroidInstaller('com.amazon.venezia'),
        Source.IS_INSTALLED_FROM_AMAZON_APP_STORE,
      );
      expect(
        sourceFromAndroidInstaller('com.huawei.appmarket'),
        Source.IS_INSTALLED_FROM_HUAWEI_APP_GALLERY,
      );
      expect(
        sourceFromAndroidInstaller('com.sec.android.app.samsungapps'),
        Source.IS_INSTALLED_FROM_SAMSUNG_GALAXY_STORE,
      );
      expect(
        sourceFromAndroidInstaller('com.sec.android.easyMover'),
        Source.IS_INSTALLED_FROM_SAMSUNG_SMART_SWITCH_MOBILE,
      );
      expect(
        sourceFromAndroidInstaller('com.oppo.market'),
        Source.IS_INSTALLED_FROM_OPPO_APP_MARKET,
      );
      expect(
        sourceFromAndroidInstaller('com.xiaomi.mipicks'),
        Source.IS_INSTALLED_FROM_XIAOMI_GET_APPS,
      );
      expect(
        sourceFromAndroidInstaller('com.vivo.appstore'),
        Source.IS_INSTALLED_FROM_VIVO_APP_STORE,
      );
      expect(
        sourceFromAndroidInstaller('ru.vk.store'),
        Source.IS_INSTALLED_FROM_RU_STORE,
      );
    });

    test('falls back to other source for unknown installers', () {
      expect(
        sourceFromAndroidInstaller('com.example.unknown.market'),
        Source.IS_INSTALLED_FROM_OTHER_SOURCE,
      );
    });
  });

  group('sourceFromDarwinEnvironment', () {
    test('reports unknown when the platform returns nothing', () {
      expect(sourceFromDarwinEnvironment(null), Source.UNKNOWN);
    });

    test('reports a local install for an empty response', () {
      expect(
        sourceFromDarwinEnvironment(''),
        Source.IS_INSTALLED_FROM_LOCAL_SOURCE,
      );
    });

    test('maps the App Store and TestFlight responses', () {
      expect(
        sourceFromDarwinEnvironment('AppStore'),
        Source.IS_INSTALLED_FROM_APP_STORE,
      );
      expect(
        sourceFromDarwinEnvironment('TestFlight'),
        Source.IS_INSTALLED_FROM_TEST_FLIGHT,
      );
    });
  });
}
