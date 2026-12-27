import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: InfiniteScrollPaginationSample(),
    ),
  );
}

/// Sample demonstrating `InfiniteScrollPaginationSample`.
class InfiniteScrollPaginationSample extends StatefulWidget {
  /// Creates a [InfiniteScrollPaginationSample].
  const InfiniteScrollPaginationSample({super.key});

  @override
  State<InfiniteScrollPaginationSample> createState() =>
      _InfiniteScrollPaginationSampleState();
}

class _InfiniteScrollPaginationSampleState
    extends State<InfiniteScrollPaginationSample> {
  static const _pageSize = 20;
  static const _maxPages = 5;

  late final _controller = PagingController<int, int>(
    getNextPageKey: (state) {
      final isLastPage = (state.keys?.length ?? 0) >= _maxPages;

      return isLastPage ? null : state.nextIntPageKey;
    },
    fetchPage: _fetchPage,
  );

  Future<List<int>> _fetchPage(int pageKey) async {
    await Future<void>.delayed(const Duration(seconds: 3));

    // Page keys start at 1.
    return List.generate(_pageSize, (index) {
      return (pageKey - 1) * _pageSize + index + 1;
    });
  }

  @override
  void dispose() {
    _controller.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PagingListener(
        controller: _controller,
        builder: (context, state, fetchNextPage) {
          return PagedListView<int, int>(
            state: state,
            fetchNextPage: fetchNextPage,
            builderDelegate: PagedChildBuilderDelegate(
              itemBuilder: (context, item, index) {
                return ListTile(
                  title: Text('Item $item'),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
