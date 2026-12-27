import 'dart:async';

import 'package:google_mobile_ads/google_mobile_ads.dart';

/// Configures and starts the ads SDK, without waiting for it.
///
/// The configuration goes first. The SDK initializes on a background thread
/// that holds a lock while it waits for the main thread, so configuring after
/// it blocks the main thread on that lock and the app never draws.
void startAds({required List<String> testDeviceIds}) {
  unawaited(
    MobileAds.instance.updateRequestConfiguration(
      RequestConfiguration(testDeviceIds: testDeviceIds),
    ),
  );
  unawaited(MobileAds.instance.initialize());
}
