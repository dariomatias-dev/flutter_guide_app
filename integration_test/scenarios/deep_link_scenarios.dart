import 'package:flutter_guide/src/core/services/deep_link_source.dart';
import 'package:flutter_guide/src/features/catalog/presentation/screens/component/component_screen.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../test/helpers/fake_deep_link_source.dart';
import '../support/app_driver.dart';

/// A source for an app that was opened by [link].
///
/// Like `app_links`, it reports the link and then delivers it again on the
/// stream, which is where the app handles it.
class _LaunchedByLink implements DeepLinkSource {
  _LaunchedByLink(this.link);

  final Uri link;

  @override
  Future<Uri?> getInitialLink() async => link;

  @override
  Stream<Uri> get uriLinkStream => Stream.value(link);
}

/// Links that open the app, and links that reach it while it runs.
void deepLinkScenarios() {
  group('deep link', () {
    testWidgets('opens the component of the link that started the app', (
      tester,
    ) async {
      final driver = AppDriver(tester);
      await driver.launch(
        links: _LaunchedByLink(
          Uri.parse('https://flutterguide.app/widgets/Align'),
        ),
      );
      await driver.waitFor(find.byType(ComponentScreen));

      expect(find.text('Align'), findsWidgets);
    });

    testWidgets('opens a link that arrives while the app is running', (
      tester,
    ) async {
      final links = createFakeDeepLinkSource();
      final driver = AppDriver(tester);
      await driver.launch(links: links);
      expect(find.byType(ComponentScreen), findsNothing);

      links.emit(Uri.parse('https://flutterguide.app/packages/intl'));
      await driver.waitFor(find.byType(ComponentScreen));

      expect(find.text('intl'), findsWidgets);
    });

    testWidgets('explains a link to a component that does not exist', (
      tester,
    ) async {
      final links = createFakeDeepLinkSource();
      final driver = AppDriver(tester);
      await driver.launch(links: links);

      links.emit(Uri.parse('https://flutterguide.app/widgets/NoSuchWidget'));
      await driver.waitFor(find.textContaining('NoSuchWidget'));

      expect(find.byType(ComponentScreen), findsNothing);
    });
  });
}
