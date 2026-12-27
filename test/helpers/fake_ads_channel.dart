import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:google_mobile_ads/src/ad_instance_manager.dart';

/// Answers the channel of the ads plugin until the current test ends.
///
/// Returns the calls it receives, which keeps growing as they arrive.
List<MethodCall> mockAdsChannel() {
  final calls = <MethodCall>[];
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  void handle(Future<Object?>? Function(MethodCall call)? handler) =>
      messenger.setMockMethodCallHandler(instanceManager.channel, handler);

  handle((call) async {
    calls.add(call);

    return call.method == 'MobileAds#initialize'
        ? InitializationStatus(const {})
        : null;
  });
  addTearDown(() => handle(null));

  return calls;
}

/// Delivers [event] about the ad called [adId], as the SDK does.
Future<void> sendAdEvent(
  int adId,
  String event, {
  Map<String, Object?> arguments = const {},
}) {
  final channel = instanceManager.channel;

  return TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .handlePlatformMessage(
        channel.name,
        channel.codec.encodeMethodCall(
          MethodCall('onAdEvent', {
            'adId': adId,
            'eventName': event,
            ...arguments,
          }),
        ),
        (_) {},
      );
}
