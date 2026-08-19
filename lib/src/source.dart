// The enum values use SCREAMING_SNAKE_CASE to keep the public API of this
// plugin backwards compatible.
// ignore_for_file: constant_identifier_names

/// Source is where apk/ipa is available to Download
enum Source {
  /// Installed apk from Google Play Store.
  IS_INSTALLED_FROM_PLAY_STORE,

  /// Installed apk from the Google package installer / Firebase App Tester.
  IS_INSTALLED_FROM_PLAY_PACKAGE_INSTALLER,

  /// Installed apk from RuStore.
  IS_INSTALLED_FROM_RU_STORE,

  /// Installed using adb, side loading, or downloaded from a cloud service.
  IS_INSTALLED_FROM_LOCAL_SOURCE,

  /// Installed apk from the Amazon Appstore.
  IS_INSTALLED_FROM_AMAZON_APP_STORE,

  /// Installed apk from Huawei AppGallery.
  IS_INSTALLED_FROM_HUAWEI_APP_GALLERY,

  /// Installed apk from the Samsung Galaxy Store.
  IS_INSTALLED_FROM_SAMSUNG_GALAXY_STORE,

  /// Installed apk from Samsung Smart Switch Mobile.
  IS_INSTALLED_FROM_SAMSUNG_SMART_SWITCH_MOBILE,

  /// Installed apk from the Oppo App Market.
  IS_INSTALLED_FROM_OPPO_APP_MARKET,

  /// Installed apk from Xiaomi GetApps.
  IS_INSTALLED_FROM_XIAOMI_GET_APPS,

  /// Installed apk from the Vivo App Store.
  IS_INSTALLED_FROM_VIVO_APP_STORE,

  /// Installed apk from a market that this plugin does not know about.
  IS_INSTALLED_FROM_OTHER_SOURCE,

  /// Installed ipa from the App Store.
  IS_INSTALLED_FROM_APP_STORE,

  /// Installed ipa from TestFlight.
  IS_INSTALLED_FROM_TEST_FLIGHT,

  /// The origin of the installation could not be determined.
  UNKNOWN,
}

/// Android installer package names mapped onto the store they belong to.
const Map<String, Source> androidInstallerPackages = <String, Source>{
  'com.android.vending': Source.IS_INSTALLED_FROM_PLAY_STORE,
  'com.google.android.packageinstaller':
      Source.IS_INSTALLED_FROM_PLAY_PACKAGE_INSTALLER,
  'com.amazon.venezia': Source.IS_INSTALLED_FROM_AMAZON_APP_STORE,
  'com.huawei.appmarket': Source.IS_INSTALLED_FROM_HUAWEI_APP_GALLERY,
  'com.sec.android.app.samsungapps':
      Source.IS_INSTALLED_FROM_SAMSUNG_GALAXY_STORE,
  'com.sec.android.easyMover':
      Source.IS_INSTALLED_FROM_SAMSUNG_SMART_SWITCH_MOBILE,
  'com.oppo.market': Source.IS_INSTALLED_FROM_OPPO_APP_MARKET,
  'com.xiaomi.mipicks': Source.IS_INSTALLED_FROM_XIAOMI_GET_APPS,
  'com.vivo.appstore': Source.IS_INSTALLED_FROM_VIVO_APP_STORE,
  'ru.vk.store': Source.IS_INSTALLED_FROM_RU_STORE,
};

/// Maps the installer package name reported by Android onto a [Source].
///
/// A `null` [installerPackageName] means Android does not know of an
/// installing package, which happens for side loaded apps.
Source sourceFromAndroidInstaller(String? installerPackageName) {
  if (installerPackageName == null) {
    return Source.IS_INSTALLED_FROM_LOCAL_SOURCE;
  }
  return androidInstallerPackages[installerPackageName] ??
      Source.IS_INSTALLED_FROM_OTHER_SOURCE;
}

/// Maps the value reported by the iOS and macOS plugins onto a [Source].
Source sourceFromDarwinEnvironment(String? environment) {
  switch (environment) {
    case null:
      return Source.UNKNOWN;
    case '':
      // Downloaded ipa using a cloud service and installed
      return Source.IS_INSTALLED_FROM_LOCAL_SOURCE;
    case 'AppStore':
      return Source.IS_INSTALLED_FROM_APP_STORE;
    default:
      return Source.IS_INSTALLED_FROM_TEST_FLIGHT;
  }
}
