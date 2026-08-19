// This is a basic Flutter integration test.
//
// Since integration tests run in a full Flutter application, they can interact
// with the host side of a plugin implementation, unlike Dart unit tests.
//
// For more information about Flutter integration tests, please see
// https://flutter.dev/to/integration-testing

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:store_checker/store_checker.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('getSource reports an installation source', (
    WidgetTester tester,
  ) async {
    // The source depends on how the test binary reached the device, so just
    // assert that the platform answered with one of the known values.
    expect(await StoreChecker.getSource, isA<Source>());
  });
}
