import 'dart:async';

import 'package:app_ui/app_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/core/di/floating_bar_clearance_provider.dart';
import 'package:flutter_guide/src/core/di/main_navigation_notifier_provider.dart';
import 'package:flutter_guide/src/core/enums/component_type_enum.dart';
import 'package:flutter_guide/src/core/shell/widgets/bottom_navigation_bar/bottom_navigation_bar_widget.dart';
import 'package:flutter_guide/src/core/shell/widgets/root_app_bar/root_app_bar_widget.dart';
import 'package:flutter_guide/src/features/catalog/data/providers/components_repository_provider.dart';
import 'package:flutter_guide/src/features/catalog/presentation/screens/components/components_screen.dart';
import 'package:flutter_guide/src/features/catalog/presentation/screens/elements/elements_screen.dart';
import 'package:flutter_guide/src/features/home/home_screen.dart';
import 'package:flutter_guide/src/features/settings/presentation/screens/settings/settings_screen.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Root navigation shell hosting the app's four primary tabs.
///
/// The bottom bar sits in the slot of the `Scaffold`, so floating snack bars
/// are placed above it.
class RootNavigation extends ConsumerStatefulWidget {
  /// Creates a [RootNavigation].
  const RootNavigation({super.key});

  @override
  ConsumerState<RootNavigation> createState() => _RootNavigationState();
}

class _RootNavigationState extends ConsumerState<RootNavigation> {
  late final PageController _pageController;
  final GlobalKey _bottomBarKey = GlobalKey();

  void _handleNavigationChange(int index) {
    if (_pageController.hasClients && _pageController.page?.round() != index) {
      unawaited(
        _pageController.animateToPage(
          index,
          duration: AppDurations.base,
          curve: Curves.easeInOut,
        ),
      );
    }
  }

  @override
  void initState() {
    super.initState();

    _pageController = PageController(
      initialPage: ref.read(mainNavigationNotifierProvider),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  /// Measures the bottom bar's rendered height and publishes it as the
  /// space content must keep clear.
  ///
  /// The bar pads itself above the system inset, so its height already
  /// includes it. Scheduled from every build rather than only the first,
  /// since that height depends on the text scale factor, the tab labels and
  /// the inset, all of which can change while the app is open.
  ///
  /// The bar can also resize without this shell rebuilding, so a change in its
  /// size triggers a new measure too.
  void _measureFloatingBar() {
    final box = _bottomBarKey.currentContext?.findRenderObject() as RenderBox?;
    final height = box?.size.height;
    if (height == null) {
      return;
    }

    ref.read(floatingBarClearanceProvider.notifier).update(height);
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback(
      (_) {
        if (mounted) {
          _measureFloatingBar();
        }
      },
    );

    final appLocalizations = AppLocalizations.of(context);

    final tabNames = <String>[
      appLocalizations.home,
      appLocalizations.elements,
      appLocalizations.packages,
      appLocalizations.settings,
    ];

    final selectedIndex = ref.watch(mainNavigationNotifierProvider);

    final screens = <Widget>[
      const HomeScreen(),
      const ElementsScreen(),
      ComponentsScreen(
        componentType: ComponentType.package,
        components: ref
            .watch(componentsRepositoryProvider)
            .getComponentsByType(ComponentType.package),
      ),
      const SettingsScreen(),
    ];

    ref.listen<int>(mainNavigationNotifierProvider, (prev, next) {
      _handleNavigationChange(next);
    });

    return Scaffold(
      appBar: const RootAppBarWidget(),
      extendBody: true,
      body: Builder(
        builder: (context) {
          return MediaQuery.removePadding(
            context: context,
            removeBottom: true,
            child: PageView(
              controller: _pageController,
              onPageChanged: (index) =>
                  ref.read(mainNavigationNotifierProvider.notifier).index =
                      index,
              children: screens,
            ),
          );
        },
      ),
      bottomNavigationBar: NotificationListener<SizeChangedLayoutNotification>(
        onNotification: (_) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) {
              _measureFloatingBar();
            }
          });

          return true;
        },
        child: SizeChangedLayoutNotifier(
          child: BottomNavigationBarWidget(
            key: _bottomBarKey,
            screenIndex: selectedIndex,
            updateScreenIndex: (index) =>
                ref.read(mainNavigationNotifierProvider.notifier).index = index,
            getBottomNavigationBarName: (index) => tabNames[index],
          ),
        ),
      ),
    );
  }
}
