import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/core/enums/component_type_enum.dart';
import 'package:flutter_guide/src/core/models/component_infos_model.dart';
import 'package:flutter_guide/src/core/models/component_summary_model.dart';
import 'package:flutter_guide/src/features/catalog/data/models/interface_model.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/uis/cart_screen_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/uis/chat_screen_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/uis/dashboard_screen_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/uis/emails_app_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/uis/login_screen_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/uis/login_with_background_image_screen_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/uis/music_player_screen_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/uis/onboarding_screen_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/uis/phone_verification_screen_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/uis/product_detail_screen_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/uis/profile_screen_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/uis/settings_screen_sample.dart';
import 'package:material_ui/material_ui.dart';

/// Returns the UI samples, localized via [context].
List<InterfaceModel> getUis(
  BuildContext context,
) {
  final appLocalizations = AppLocalizations.of(context);

  return <InterfaceModel>[
    InterfaceModel(
      name: appLocalizations.cartScreen,
      description: appLocalizations.cartScreenDescription,
      type: ComponentType.uis,
      fileName: 'cart_screen',
      icon: Icons.shopping_cart_rounded,
      sample: const CartScreenSample(),
    ),
    InterfaceModel(
      name: appLocalizations.chatScreen,
      description: appLocalizations.chatScreenDescription,
      type: ComponentType.uis,
      fileName: 'chat_screen',
      icon: Icons.chat_rounded,
      sample: const ChatScreenSample(),
    ),
    InterfaceModel(
      name: appLocalizations.dashboardScreen,
      description: appLocalizations.dashboardScreenDescription,
      type: ComponentType.uis,
      fileName: 'dashboard_screen',
      icon: Icons.dashboard_rounded,
      sample: const DashboardScreenSample(),
    ),
    InterfaceModel(
      name: appLocalizations.emailsApp,
      description: appLocalizations.emailsAppDescription,
      type: ComponentType.uis,
      fileName: 'emails_app',
      icon: Icons.mail_rounded,
      sample: const EmailsAppSample(),
    ),
    InterfaceModel(
      name: appLocalizations.loginScreen,
      description: appLocalizations.loginScreenDescription,
      type: ComponentType.uis,
      fileName: 'login_screen',
      icon: Icons.login_rounded,
      sample: const LoginScreenSample(),
    ),
    InterfaceModel(
      name: appLocalizations.loginScreenWithBackgroundImage,
      description: appLocalizations.loginScreenWithBackgroundImageDescription,
      type: ComponentType.uis,
      fileName: 'login_with_background_image_screen',
      icon: Icons.wallpaper_rounded,
      sample: const LoginWithBackgroundImageScreenSample(),
    ),
    InterfaceModel(
      name: appLocalizations.musicPlayerScreen,
      description: appLocalizations.musicPlayerScreenDescription,
      type: ComponentType.uis,
      fileName: 'music_player_screen',
      icon: Icons.music_note_rounded,
      sample: const MusicPlayerScreenSample(),
    ),
    InterfaceModel(
      name: appLocalizations.onboardingScreen,
      description: appLocalizations.onboardingScreenDescription,
      type: ComponentType.uis,
      fileName: 'onboarding_screen',
      icon: Icons.swipe_rounded,
      sample: const OnboardingScreenSample(),
    ),
    InterfaceModel(
      name: appLocalizations.phoneVerificationScreen,
      description: appLocalizations.phoneVerificationScreenDescription,
      type: ComponentType.uis,
      fileName: 'phone_verification_screen',
      icon: Icons.sms_rounded,
      sample: const PhoneVerificationScreenSample(),
    ),
    InterfaceModel(
      name: appLocalizations.productDetailScreen,
      description: appLocalizations.productDetailScreenDescription,
      type: ComponentType.uis,
      fileName: 'product_detail_screen',
      icon: Icons.shopping_bag_rounded,
      sample: const ProductDetailScreenSample(),
    ),
    InterfaceModel(
      name: appLocalizations.profileScreen,
      description: appLocalizations.profileScreenDescription,
      type: ComponentType.uis,
      fileName: 'profile_screen',
      icon: Icons.person_rounded,
      sample: const ProfileScreenSample(),
    ),
    InterfaceModel(
      name: appLocalizations.settingsScreen,
      description: appLocalizations.settingsScreenDescription,
      type: ComponentType.uis,
      fileName: 'settings_screen',
      icon: Icons.settings_rounded,
      sample: const SettingsScreenSample(),
    ),
  ];
}

/// Returns UI component infos, localized via [context].
ComponentInfosModel getUiInfos(BuildContext context) {
  final uis = getUis(context);

  final uiNames = <String>[];
  final samples = <String, ComponentSummaryModel>{};

  for (final ui in uis) {
    uiNames.add(ui.fileName);

    samples[ui.fileName] = ComponentSummaryModel(
      name: ui.name,
      type: ComponentType.uis,
      sample: ui.sample,
      fileName: ui.fileName,
    );
  }

  return ComponentInfosModel(
    componentNames: uiNames,
    samples: samples,
  );
}
