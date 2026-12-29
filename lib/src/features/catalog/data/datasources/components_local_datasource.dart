import 'dart:ui';

import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/core/enums/component_type_enum.dart';
import 'package:flutter_guide/src/features/catalog/data/models/component_model.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_definitions/functions.dart'
    as functions_source;
import 'package:flutter_guide/src/features/catalog/data/samples/sample_definitions/packages.dart'
    as packages_source;
import 'package:flutter_guide/src/features/catalog/data/samples/sample_definitions/widgets.dart'
    as widgets_source;
import 'package:flutter_guide/src/features/catalog/domain/entities/component.dart';

/// Builds catalog components from the bundled sample definitions.
class ComponentsLocalDatasource {
  /// Returns all components of [type], localized with [locale].
  List<Component> getByType(
    ComponentType type, {
    required Locale locale,
  }) {
    switch (type) {
      case ComponentType.function:
        return functions_source.functions.map(_fromComponentModel).toList();
      case ComponentType.package:
        return packages_source.packages.map(_fromComponentModel).toList();
      case ComponentType.elements:
        return _getElements(locale);
      case ComponentType.uis:
        return _getUis(locale);
      case ComponentType.widget:
      case ComponentType.material:
      case ComponentType.cupertino:
        return widgets_source.widgets.map(_fromComponentModel).toList();
    }
  }

  /// Returns the component named [name] of [type], localized with [locale].
  Component getByName({
    required ComponentType type,
    required String name,
    required Locale locale,
  }) {
    return getByType(type, locale: locale).firstWhere(
      (component) => component.name == name,
    );
  }

  Component _fromComponentModel(ComponentModel model) {
    return Component(
      name: model.name,
      type: model.type,
      icon: model.icon,
      videoId: model.videoId,
    );
  }

  List<Component> _getElements(Locale locale) {
    final l10n = lookupAppLocalizations(locale);

    return <Component>[
      Component(
        name: l10n.customDropdown,
        type: ComponentType.elements,
        fileName: 'custom_dropdown',
      ),
      Component(
        name: l10n.customPopupMenu,
        type: ComponentType.elements,
        fileName: 'custom_popup_menu',
      ),
      Component(
        name: l10n.emptyState,
        type: ComponentType.elements,
        fileName: 'empty_state',
      ),
      Component(
        name: l10n.errorState,
        type: ComponentType.elements,
        fileName: 'error_state',
      ),
      Component(
        name: l10n.filterBottomSheet,
        type: ComponentType.elements,
        fileName: 'filter_bottom_sheet',
      ),
      Component(
        name: l10n.gaps,
        type: ComponentType.elements,
        fileName: 'gaps',
      ),
      Component(
        name: l10n.imageLoader,
        type: ComponentType.elements,
        fileName: 'image_loader',
      ),
      Component(
        name: l10n.infiniteGridView,
        type: ComponentType.elements,
        fileName: 'infinite_grid_view',
      ),
      Component(
        name: l10n.loadingButton,
        type: ComponentType.elements,
        fileName: 'loading_button',
      ),
      Component(
        name: l10n.loadingDialog,
        type: ComponentType.elements,
        fileName: 'loading_dialog',
      ),
      Component(
        name: l10n.loadingScreen,
        type: ComponentType.elements,
        fileName: 'loading_screen',
      ),
      Component(
        name: l10n.pagination,
        type: ComponentType.elements,
        fileName: 'pagination',
      ),
      Component(
        name: l10n.passwordField,
        type: ComponentType.elements,
        fileName: 'password_field',
      ),
      Component(
        name: l10n.quantityStepper,
        type: ComponentType.elements,
        fileName: 'quantity_stepper',
      ),
      Component(
        name: l10n.searchSuggestions,
        type: ComponentType.elements,
        fileName: 'search_suggestions',
      ),
      Component(
        name: l10n.barChart,
        type: ComponentType.elements,
        fileName: 'bar_chart',
      ),
      Component(
        name: l10n.skeletonLoader,
        type: ComponentType.elements,
        fileName: 'skeleton_loader',
      ),
      Component(
        name: l10n.starRating,
        type: ComponentType.elements,
        fileName: 'star_rating',
      ),
    ];
  }

  List<Component> _getUis(Locale locale) {
    final l10n = lookupAppLocalizations(locale);

    return <Component>[
      Component(
        name: l10n.cartScreen,
        type: ComponentType.uis,
        fileName: 'cart_screen',
      ),
      Component(
        name: l10n.chatScreen,
        type: ComponentType.uis,
        fileName: 'chat_screen',
      ),
      Component(
        name: l10n.dashboardScreen,
        type: ComponentType.uis,
        fileName: 'dashboard_screen',
      ),
      Component(
        name: l10n.emailsApp,
        type: ComponentType.uis,
        fileName: 'emails_app',
      ),
      Component(
        name: l10n.loginScreen,
        type: ComponentType.uis,
        fileName: 'login_screen',
      ),
      Component(
        name: l10n.loginScreenWithBackgroundImage,
        type: ComponentType.uis,
        fileName: 'login_with_background_image_screen',
      ),
      Component(
        name: l10n.musicPlayerScreen,
        type: ComponentType.uis,
        fileName: 'music_player_screen',
      ),
      Component(
        name: l10n.onboardingScreen,
        type: ComponentType.uis,
        fileName: 'onboarding_screen',
      ),
      Component(
        name: l10n.phoneVerificationScreen,
        type: ComponentType.uis,
        fileName: 'phone_verification_screen',
      ),
      Component(
        name: l10n.productDetailScreen,
        type: ComponentType.uis,
        fileName: 'product_detail_screen',
      ),
      Component(
        name: l10n.profileScreen,
        type: ComponentType.uis,
        fileName: 'profile_screen',
      ),
      Component(
        name: l10n.settingsScreen,
        type: ComponentType.uis,
        fileName: 'settings_screen',
      ),
    ];
  }
}
