import 'package:app_links_platform_interface/app_links_platform_interface.dart';
import 'package:flutter_guide/src/core/services/app_links_deep_link_source.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class _MockAppLinksPlatform extends Mock
    with MockPlatformInterfaceMixin
    implements AppLinksPlatform {}

void main() {
  test('reports the links of the app_links plugin', () async {
    final platform = _MockAppLinksPlatform();
    final initial = Uri.parse('https://flutterguide.app/widgets/Align');
    final next = Uri.parse('https://flutterguide.app/packages/intl');
    final original = AppLinksPlatform.instance;
    addTearDown(() => AppLinksPlatform.instance = original);
    AppLinksPlatform.instance = platform;

    when(platform.getInitialLink).thenAnswer((_) async => initial);
    when(() => platform.uriLinkStream).thenAnswer((_) => Stream.value(next));

    final source = AppLinksDeepLinkSource();

    expect(await source.getInitialLink(), initial);
    expect(await source.uriLinkStream.first, next);
  });
}
