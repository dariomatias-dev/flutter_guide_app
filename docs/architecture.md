# Architecture

<p align="center">
<strong>English</strong> · <a href="architecture.es.md">Español</a> · <a href="architecture.pt-BR.md">Português (BR)</a>
</p>

How the code is organized and why. For what the app is, see the
[README](../README.md); for how to set up and submit a change, see
[contributing.md](contributing.md).

## Layout

```text
packages/app_ui/     Design tokens and app-agnostic widgets, own pubspec
lib/
├── main.dart                  Startup: dotenv, ads, preferences, ProviderScope
├── l10n/                      ARB files and the gen-l10n output
└── src/
    ├── flutter_guide_app.dart Root widget: theme, locale, router
    ├── core/                  Anything more than one feature depends on
    │   ├── config/            The environment contract and its dotenv reader
    │   ├── constants/         Language codes, external links
    │   ├── di/                Providers for cross-feature dependencies
    │   ├── enums/             Component, interface and theme types
    │   ├── errors/            The failure boundary and the error reporter
    │   ├── extensions/        Extensions on Dart and Flutter types
    │   ├── helpers/           Deep link parsing and handling
    │   ├── models/            Models shared across features
    │   ├── navigation/        Bottom bar index notifier, typed route classes
    │   ├── router/            The GoRouter provider, built from those routes
    │   ├── services/          Wrappers over platform SDKs
    │   ├── shell/             Root scaffold: app bar and bottom bar
    │   ├── theme/             ThemeData and the theme notifier
    │   └── widgets/           Screens shown when the app itself fails
    ├── features/              One directory per feature, three layers each
    │   ├── catalog/           The component catalog and the samples
    │   ├── code_theme_selector/
    │   ├── home/
    │   └── settings/
    └── shared/                Widgets and utilities that read app state
```

Each feature holds the same three layers, and only the ones it has content
for:

```text
features/<feature>/
├── data/          Repository implementations, data sources, models
├── domain/        Repository contracts and entities
└── presentation/  Screens, widgets, view models, providers
```

## Layering

The dependency direction is one way: `presentation` depends on `domain`,
`data` implements `domain`, and `domain` depends on neither. A screen never
reaches a data source directly; it reads a view model, which holds a
repository contract, which is implemented in `data` and reaches the outside
world through a service in [`core/services/`](../lib/src/core/services).

`core/` is for what more than one feature needs. A file used by exactly one
feature belongs to that feature, even when it looks generic. `shared/` holds
widgets and helpers with no feature of their own, such as
[`card_widget`](../lib/src/shared/widgets/card_widget) and
[`open_url`](../lib/src/shared/utils/open_url).

`Widget` never crosses into `domain` or `data`. That is why sample resolution
lives in the presentation layer, in
[`sample_registry.dart`](../lib/src/features/catalog/presentation/samples/sample_registry.dart),
even though the sample lists it reads are data.

## Startup and failures

[`main.dart`](../lib/main.dart) installs the error handlers before anything
that can fail, then runs the startup sequence inside a guard.

- [`installErrorHandlers`](../lib/src/core/errors/error_handlers.dart) wires
  both channels Flutter reports through: `FlutterError.onError` for build,
  layout and paint, and `PlatformDispatcher.instance.onError` for asynchronous
  errors that escape a future. Wiring only the first leaves the second silent.
- `ErrorWidget.builder` is replaced with
  [`AppFailureScreen`](../lib/src/core/widgets/app_failure_screen.dart), so a
  widget that throws in a release build shows something intelligible instead of
  a grey box, and never a stack trace.
- The startup sequence itself, the environment, preferences and the ad SDK,
  runs inside a `try`. Unguarded, any of the three aborts before `runApp` and
  leaves a black screen with nothing to act on. The catch reports the failure
  and runs the same screen with a retry that re-runs the whole sequence.
- Failures travel through
  [`ErrorReporter`](../lib/src/core/errors/error_reporter.dart), a contract
  with a `Logger` implementation behind `errorReporterProvider`, so where a
  report goes can change without touching a call site.

## State management

Riverpod, with hand-written providers rather than generated ones. A screen
watches a view model; a view model is a `Notifier` or `AsyncNotifier` that
reads its repository through a provider and exposes state.

Providers are grouped by what they wire, not by type:

- [`core/di/`](../lib/src/core/di) holds the cross-feature ones: preferences,
  theme, bottom bar index, and whether ads are enabled.
- `features/<feature>/presentation/providers/` holds a feature's own.

[`sharedPreferencesProvider`](../lib/src/core/di/shared_preferences_provider.dart)
is declared without a value and overridden in `main.dart` with the instance
that startup already awaited. That keeps the rest of the graph synchronous:
nothing downstream has to be a `FutureProvider` just because storage was
opened asynchronously, and a test overrides the same provider with a mock
instance.

[`adsEnabledProvider`](../lib/src/core/di/ads_enabled_provider.dart) exists so
the screenshot run can override it to `false`. Marketing images should not
carry an ad banner, and an override is cheaper than a build flag.

## Navigation

[`go_router`](../lib/src/core/router/app_router.dart), configured from typed
routes generated by `go_router_builder`. Each route is a `GoRouteData`
subclass under
[`core/navigation/navigators/`](../lib/src/core/navigation/navigators), one
file per feature, with a `part 'x.g.dart';` directive; `dart run build_runner
build` writes the companion file, which is committed like the l10n output and
checked the same way in `verify.sh` and CI.

`appRouterProvider` is a plain (non-autodisposed) `Provider<GoRouter>`, read
once by the root widget and by the deep link wiring. Being a provider rather
than a static field is what lets a test override it, or build one from a
fresh `ProviderContainer` per test, the way
[`pump_router_app.dart`](../test/helpers/pump_router_app.dart) does.

`onException` sends an unresolvable location back to the root instead of
showing an error page: every route here is reachable from a deep link, and an
unknown one is a stale link, not a failure the user can act on.

The sample route carries its arguments through go_router's `extra`, declared
as a nullable `$extra` field on `ComponentSampleRoute`. `extra` is only ever
populated by an in-app `push`, never by a deep link or a restored navigation
stack, both of which leave it `null`; the route's `redirect` sends that case
back to the root instead of the generated code force-casting a null `extra`,
which is what a non-nullable field would still do.

## Deep links

[`DeepLinkService`](../lib/src/core/services/deep_link_service.dart) listens on
`app_links` and forwards each URI to
[`DeepLinkHandler`](../lib/src/core/helpers/deep_link_handler.dart), which
resolves it into a
[`DeepLinkTarget`](../lib/src/core/helpers/deep_link_target.dart) and navigates.

`DeepLinkTarget` is a sealed class of plain data with no side effects. The
parsing is the part with edge cases, so it is separated from navigation and
localization and unit tested on its own; the handler is left with the part that
needs a `BuildContext`.

The plugin itself sits behind
[`DeepLinkSource`](../lib/src/core/services/deep_link_source.dart), resolved
through `deepLinkSourceProvider`. Two reasons: the widget layer has no business
knowing which plugin delivers a link, and `AppLinks` is a process-wide singleton
that stops relaying once its last listener cancels, which leaves it impossible
to drive from more than one test. The root widget cancels the subscription in
`dispose`, since the handler holds the router and the provider container of the
tree that created it.

## Persistence

Only user preferences: the theme, the language and the code theme. There is no
database.

[`SharedPreferencesService`](../lib/src/core/services/shared_preferences_service.dart)
wraps the plugin, and the keys live in one place, in
[`shared_preferences_keys.dart`](../lib/src/core/constants/shared_preferences_keys.dart).
A repository talks to the service, never to `SharedPreferences` directly, which
is what lets a test swap the storage without touching the plugin.

The language repository maps a stored `pt_BR` to `pt` on read. Versions before
the region-qualified ARB file was dropped wrote that value, and it no longer
matches any entry of `Language.all`, so without the mapping an upgrade would
silently reset a user's language to English.

## Theming

[`theme.dart`](../lib/src/core/theme/theme.dart) holds the light and dark
`ThemeData`, and
[`ThemeNotifier`](../lib/src/core/theme/theme_notifier.dart) holds the selected
mode and persists it. The code theme is a separate feature, because it is a
different choice with a different set of options: it selects the palette used
by `flutter_syntax_highlighter` when rendering a sample.

## Design system (`packages/app_ui`)

A standalone Flutter package, added as a `path` dependency in `pubspec.yaml`,
holding what has zero coupling to this app: the design tokens
(`AppSpacing`, `AppRadius`, `AppDurations`, the color palette) and the
widgets built only from them and from Flutter itself, exported through
[`app_ui.dart`](../packages/app_ui/lib/app_ui.dart) and imported as
`package:app_ui/app_ui.dart`.

The boundary is enforced by what a file is allowed to import, not by a lint:
nothing under `packages/app_ui/lib/` may import `flutter_guide/`, read a
Riverpod provider, or read `AppLocalizations`. A widget that needs any of
those is application code, not design system, and stays in `lib/src/shared/`
regardless of how generic it looks. `ChangeThemeButtonWidget` is the concrete
example: it reads `themeNotifierProvider` and `AppLocalizations` directly, so
it stays in the app rather than being forced into `app_ui` with an awkward
parameter for every value it used to read for itself.
`StandardAppBarWidget` embeds it, and stays alongside it for the same reason.

`packages/app_ui` has its own `pubspec.yaml`, `analysis_options.yaml` and
`test/`, gated independently at a 98% coverage threshold in
[`scripts/verify.sh`](../scripts/verify.sh), which runs it in scope whenever a
change touches `packages/app_ui/*`, and in CI as its own job, reporting under
the `app_ui` Codecov flag.

## Localization

Three languages: English, Spanish and Portuguese. The ARB files are language
only, with no region, so a pt-PT device gets Portuguese rather than falling
back to English.

`app_en.arb` is the template and carries a description for every key, which is
the only context a translator gets.
[`check_l10n.sh`](../scripts/check_l10n.sh) enforces both the descriptions and
key parity, because `gen-l10n` falls back to the template in silence when a key
is missing from a language.

The generated output is committed, and CI regenerates it to prove the commit
matches its source.

## The catalog samples

[`features/catalog/data/samples/`](../lib/src/features/catalog/data/samples)
holds 262 files, and they are the product: the code the app shows the user as
teaching material. They are data, not app code, and follow different rules on
purpose.

- **Literals stay inline.** A sample that reads a spacing token teaches a token
  the reader cannot see the value of.
- **They are excluded from the coverage gate.** Their 7733 coverable lines drag
  the reported figure from 95% to 26% while saying nothing about the app. The
  exclusion lives in [`check_coverage.sh`](../scripts/check_coverage.sh) and is
  repeated in `codecov.yml`.
- **Registration, not wiring.** A sample is a `ComponentModel` in
  `sample_definitions/`, named by a constant in `sample_names/`, and resolved
  by `SampleRegistry`. Adding one means adding a list entry.

`sample_registry_test.dart` resolves every registered component, so a sample
missing from a definition list fails there rather than at runtime.

## Configuration

Ad unit ids and test device ids come from a `.env` asset, read through
[`AppEnv`](../lib/src/core/config/app_env.dart) instead of by calling
`flutter_dotenv` where the value is needed.

A missing key is an absent value, never an exception. A fresh clone and CI
carry no `.env` and the app still has to run there, so `BannerAdWidget` renders
nothing when the id is absent, which is the same thing a scope with ads
disabled produces.

## Ads

`google_mobile_ads`, initialized in `main.dart` and read from `.env` through
`flutter_dotenv`. The unit ids are not in the repository; the keys have to
exist for the app to run, which is why `contributing.md` carries a `.env`
block with empty values.

The initialization is deliberately not awaited: an ad SDK that is slow to
answer should not hold up the first frame.

`BannerAdWidget` is the one widget that imports a platform SDK directly, rather
than reaching it through a contract in `core/services/` the way links and
preferences do. `google_mobile_ads` renders through a platform view the widget
layer has to hold, so the wrapper would be a pass-through around a `Widget`. It
is fenced instead: `adsEnabledProvider` turns it off, and with ads off nothing
in the tree touches the SDK, which is what lets every widget test and the
screenshot run render without it.

## Testing

`test/` mirrors `lib/src/` file for file. Doubles are `mocktail` mocks, and a
dependency is replaced through a `ProviderContainer` override rather than by
reaching into the widget tree. `test/helpers/` carries the harness:
`pumpApp` for a widget under a localized `MaterialApp`, `pumpScopedApp` for one
that opens overlay content, and `pump_router_app.dart` for anything routed.

The coverage gate is 95%, measured over `lib/` minus the generated sources and
the catalog samples.

[`integration_test/app_test.dart`](../integration_test/app_test.dart) runs on a
real Android emulator in CI, in its own job: `dotenv`, `SharedPreferences` and
the whole Riverpod graph run for real there. It is the single entrypoint of the
files in `integration_test/scenarios/`, because each file given to
`flutter test` is built and installed separately. The scenarios, and the
screenshot run that produces the marketing images, drive the app through the
`AppDriver` in `integration_test/support/`.

Those tests run a debug build, which skips R8, so the same job also opens the
release APK with `scripts/smoke_release.sh`.
