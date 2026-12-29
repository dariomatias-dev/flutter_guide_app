import 'package:flutter_guide/l10n/app_localizations.dart';
import 'package:flutter_guide/src/core/enums/component_type_enum.dart';
import 'package:flutter_guide/src/core/models/component_infos_model.dart';
import 'package:flutter_guide/src/core/models/component_summary_model.dart';
import 'package:flutter_guide/src/features/catalog/data/models/interface_model.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/uis/chat_screen_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/uis/emails_app_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/uis/login_screen_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/uis/login_with_background_image_screen_sample.dart';
import 'package:flutter_guide/src/features/catalog/data/samples/sample_components/uis/phone_verification_screen_sample.dart';
import 'package:material_ui/material_ui.dart';

/// Returns the UI samples, localized via [context].
List<InterfaceModel> getUis(
  BuildContext context,
) {
  final appLocalizations = AppLocalizations.of(context);

  return <InterfaceModel>[
    InterfaceModel(
      name: appLocalizations.chatScreen,
      description: appLocalizations.chatScreenDescription,
      type: ComponentType.uis,
      fileName: 'chat_screen',
      icon: Icons.chat_rounded,
      sample: const ChatScreenSample(),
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
      name: appLocalizations.phoneVerificationScreen,
      description: appLocalizations.phoneVerificationScreenDescription,
      type: ComponentType.uis,
      fileName: 'phone_verification_screen',
      icon: Icons.sms_rounded,
      sample: const PhoneVerificationScreenSample(),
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
