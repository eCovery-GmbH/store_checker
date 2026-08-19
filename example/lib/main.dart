import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:store_checker/store_checker.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String _source = 'None';

  @override
  void initState() {
    super.initState();
    _initPlatformState();
  }

  // Platform messages are asynchronous, so we initialize in an async method.
  Future<void> _initPlatformState() async {
    Source installationSource;
    // Platform messages may fail, so we use a try/catch PlatformException.
    try {
      // Get the origin of the installed application
      installationSource = await StoreChecker.getSource;
    } on PlatformException {
      installationSource = Source.UNKNOWN;
    }

    // If the widget was removed from the tree while the asynchronous platform
    // message was in flight, we want to discard the reply rather than calling
    // setState to update our non-existent appearance.
    if (!mounted) {
      return;
    }

    setState(() {
      _source = describeSource(installationSource);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Plugin example app')),
        body: Center(child: Text('Installed from: $_source\n')),
      ),
    );
  }
}

/// Turns a [Source] into something worth showing to a user.
String describeSource(Source source) => switch (source) {
      // Installed from Play Store
      Source.IS_INSTALLED_FROM_PLAY_STORE => 'Play Store',
      // Installed from the Google package installer / Firebase App Tester
      Source.IS_INSTALLED_FROM_PLAY_PACKAGE_INSTALLER =>
        'Google Package Installer',
      // Installed from RuStore
      Source.IS_INSTALLED_FROM_RU_STORE => 'RuStore',
      // Installed using adb, side loading, or any cloud service
      Source.IS_INSTALLED_FROM_LOCAL_SOURCE => 'Local Source',
      // Installed from the Amazon Appstore
      Source.IS_INSTALLED_FROM_AMAZON_APP_STORE => 'Amazon Appstore',
      // Installed from Huawei AppGallery
      Source.IS_INSTALLED_FROM_HUAWEI_APP_GALLERY => 'Huawei App Gallery',
      // Installed from the Samsung Galaxy Store
      Source.IS_INSTALLED_FROM_SAMSUNG_GALAXY_STORE => 'Samsung Galaxy Store',
      // Installed from Samsung Smart Switch Mobile
      Source.IS_INSTALLED_FROM_SAMSUNG_SMART_SWITCH_MOBILE =>
        'Samsung Smart Switch Mobile',
      // Installed from Xiaomi GetApps
      Source.IS_INSTALLED_FROM_XIAOMI_GET_APPS => 'Xiaomi Get Apps',
      // Installed from the Oppo App Market
      Source.IS_INSTALLED_FROM_OPPO_APP_MARKET => 'Oppo App Market',
      // Installed from the Vivo App Store
      Source.IS_INSTALLED_FROM_VIVO_APP_STORE => 'Vivo App Store',
      // Installed from another market store
      Source.IS_INSTALLED_FROM_OTHER_SOURCE => 'Other Source',
      // Installed from the App Store
      Source.IS_INSTALLED_FROM_APP_STORE => 'App Store',
      // Installed from TestFlight
      Source.IS_INSTALLED_FROM_TEST_FLIGHT => 'Test Flight',
      // Installed from an unknown source
      Source.UNKNOWN => 'Unknown Source',
    };
