import 'package:integration_test/integration_test.dart';

import 'scenarios/component_scenarios.dart';
import 'scenarios/deep_link_scenarios.dart';
import 'scenarios/favorites_scenarios.dart';
import 'scenarios/interface_scenarios.dart';
import 'scenarios/search_scenarios.dart';
import 'scenarios/settings_scenarios.dart';
import 'scenarios/startup_scenarios.dart';

/// Runs every scenario against the real app, on a device.
///
/// They share this one entrypoint because each file given to `flutter test`
/// is built and installed on its own, which costs more than the scenarios do.
///
/// Run with:
///   flutter test integration_test/app_test.dart -d device-id
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  startupScenarios();
  componentScenarios();
  searchScenarios();
  interfaceScenarios();
  favoritesScenarios();
  settingsScenarios();
  deepLinkScenarios();
}
