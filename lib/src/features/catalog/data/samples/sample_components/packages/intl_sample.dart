import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

const _locales = <(String, String)>[
  ('en_US', 'USD'),
  ('pt_BR', 'BRL'),
  ('de_DE', 'EUR'),
  ('ja_JP', 'JPY'),
];

Future<void> main() async {
  // Loads the names of months and weekdays for every locale.
  await initializeDateFormatting();

  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: IntlSample(),
    ),
  );
}

/// Sample demonstrating `IntlSample`.
class IntlSample extends StatelessWidget {
  /// Creates a [IntlSample].
  const IntlSample({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: <Widget>[
            for (final (locale, currency) in _locales)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        locale,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(DateFormat.yMMMMEEEEd(locale).format(now)),
                      Text(
                        NumberFormat.simpleCurrency(
                          locale: locale,
                          name: currency,
                        ).format(1234567.89),
                      ),
                      Text(
                        NumberFormat.compact(locale: locale).format(1234567),
                      ),
                      Text(
                        NumberFormat.percentPattern(locale).format(0.42),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
