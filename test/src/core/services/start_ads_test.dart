import 'package:flutter_guide/src/core/services/start_ads.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/fake_ads_channel.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('configures the SDK before initializing it', () async {
    final calls = mockAdsChannel();

    startAds(testDeviceIds: ['device']);
    await pumpEventQueue();

    final names = calls.map((call) => call.method).toList();
    final configured = names.indexOf('MobileAds#updateRequestConfiguration');
    final initialized = names.indexOf('MobileAds#initialize');

    expect(configured, isNonNegative);
    expect(initialized, greaterThan(configured));
    expect(
      calls[configured].arguments,
      containsPair('testDeviceIds', ['device']),
    );
  });
}
