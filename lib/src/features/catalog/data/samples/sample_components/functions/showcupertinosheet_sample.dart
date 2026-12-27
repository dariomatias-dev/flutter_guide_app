import 'package:cupertino_ui/cupertino_ui.dart';

void main() {
  runApp(
    const CupertinoApp(
      debugShowCheckedModeBanner: false,
      home: ShowCupertinoSheetSample(),
    ),
  );
}

/// Sample demonstrating `ShowCupertinoSheetSample`.
class ShowCupertinoSheetSample extends StatelessWidget {
  /// Creates a [ShowCupertinoSheetSample].
  const ShowCupertinoSheetSample({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: Center(
        child: CupertinoButton.filled(
          onPressed: () async {
            await showCupertinoSheet<void>(
              context: context,
              scrollableBuilder: (context, scrollController) {
                return CupertinoPageScaffold(
                  navigationBar: CupertinoNavigationBar(
                    middle: const Text('Sheet'),
                    trailing: CupertinoButton(
                      padding: EdgeInsets.zero,
                      onPressed: () {
                        CupertinoSheetRoute.popSheet(context);
                      },
                      child: const Text('Done'),
                    ),
                  ),
                  child: ListView.builder(
                    // Lets a drag from the top of the list close the sheet.
                    controller: scrollController,
                    itemCount: 30,
                    itemBuilder: (context, index) {
                      return CupertinoListTile(
                        title: Text('Item ${index + 1}'),
                      );
                    },
                  ),
                );
              },
            );
          },
          child: const Text('Show Sheet'),
        ),
      ),
    );
  }
}
