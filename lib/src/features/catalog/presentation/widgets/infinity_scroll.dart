import 'package:flutter_guide/src/shared/widgets/banner_ad_widget.dart';
import 'package:material_ui/material_ui.dart';

const _adInterval = 12;

/// A list view that interleaves banner ads between items at a fixed interval.
class InfinityScroll<T> extends StatefulWidget {
  /// Creates an [InfinityScroll].
  const InfinityScroll({
    required this.padding,
    required this.items,
    required this.itemBuilder,
    super.key,
    this.header,
  });

  /// Padding around the list.
  final EdgeInsetsGeometry? padding;

  /// Optional header shown as the first item.
  final Widget? header;

  /// Items to display.
  final List<T> items;

  /// Builds a widget for a given item.
  final Widget Function(T value) itemBuilder;

  @override
  State<InfinityScroll<T>> createState() => _InfinityScrollState<T>();
}

class _InfinityScrollState<T> extends State<InfinityScroll<T>> {
  final _adWidgets = <int, BannerAdWidget>{};

  bool get hasHeader => widget.header != null;

  int _getTotalItemCount() {
    if (_adInterval <= 0) {
      return widget.items.length + (hasHeader ? 1 : 0);
    }

    final adCount = (widget.items.length / _adInterval).floor();

    return widget.items.length + adCount + (hasHeader ? 1 : 0);
  }

  bool _isAdIndex(int index) {
    if (_adInterval <= 0) return false;

    final actualIndex = index - (hasHeader ? 1 : 0);

    return actualIndex >= 0 && (actualIndex + 1) % (_adInterval + 1) == 0;
  }

  int _getItemIndex(int index) {
    final offset = hasHeader ? 1 : 0;
    final adsBefore = _adInterval > 0
        ? ((index - offset) / (_adInterval + 1)).floor()
        : 0;

    return index - offset - adsBefore;
  }

  Widget _getAdWidget(int index) {
    return _adWidgets.putIfAbsent(
      index,
      () => const BannerAdWidget(),
    );
  }

  @override
  void dispose() {
    _adWidgets.clear();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: widget.padding,
      itemCount: _getTotalItemCount(),
      itemBuilder: (context, index) {
        if (hasHeader && index == 0) {
          return widget.header!;
        }

        if (_isAdIndex(index)) {
          return _getAdWidget(index);
        }

        final itemIndex = _getItemIndex(index);
        if (itemIndex >= widget.items.length || itemIndex < 0) {
          return const SizedBox.shrink();
        }

        final item = widget.items[itemIndex];

        return widget.itemBuilder(item);
      },
    );
  }
}
