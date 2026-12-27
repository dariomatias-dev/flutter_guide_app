import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

final _fonts = <TextStyle Function({double? fontSize, FontWeight? fontWeight})>[
  GoogleFonts.roboto,
  GoogleFonts.lato,
  GoogleFonts.montserrat,
  GoogleFonts.ubuntu,
  GoogleFonts.poppins,
];

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GoogleFontsSample(),
    ),
  );
}

/// Sample demonstrating `GoogleFontsSample`.
class GoogleFontsSample extends StatelessWidget {
  /// Creates a [GoogleFontsSample].
  const GoogleFontsSample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _fonts.length,
          separatorBuilder: (context, index) {
            return const SizedBox(height: 8);
          },
          itemBuilder: (context, index) {
            return Align(
              child: Text(
                'Google Fonts',
                style: _fonts[index](
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
