import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SearchSuggestionsSample(),
    ),
  );
}

const _countries = <String>[
  'Argentina',
  'Australia',
  'Brazil',
  'Canada',
  'Chile',
  'Germany',
  'India',
  'Italy',
  'Japan',
  'Mexico',
  'Portugal',
  'South Africa',
  'Spain',
  'Uruguay',
];

/// Sample demonstrating `SearchSuggestionsSample`.
class SearchSuggestionsSample extends StatefulWidget {
  /// Creates a [SearchSuggestionsSample].
  const SearchSuggestionsSample({super.key});

  @override
  State<SearchSuggestionsSample> createState() =>
      _SearchSuggestionsSampleState();
}

class _SearchSuggestionsSampleState extends State<SearchSuggestionsSample> {
  String? _selected;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Autocomplete<String>(
              optionsBuilder: (field) {
                final query = field.text.trim().toLowerCase();

                return query.isEmpty
                    ? const <String>[]
                    : _countries.where(
                        (country) => country.toLowerCase().contains(query),
                      );
              },
              onSelected: (country) => setState(() => _selected = country),
              fieldViewBuilder:
                  (context, controller, focusNode, onFieldSubmitted) {
                    return TextField(
                      controller: controller,
                      focusNode: focusNode,
                      onSubmitted: (_) => onFieldSubmitted(),
                      decoration: const InputDecoration(
                        labelText: 'Country',
                        hintText: 'Try "a"',
                        prefixIcon: Icon(Icons.search),
                        border: OutlineInputBorder(),
                      ),
                    );
                  },
            ),
            const SizedBox(height: 24),
            Text(
              _selected == null
                  ? 'Nothing selected yet'
                  : 'Selected: $_selected',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
