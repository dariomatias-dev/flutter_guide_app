import 'package:material_ui/material_ui.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CartScreenSample(),
    ),
  );
}

/// A product and how many of it are in the cart.
class CartItem {
  /// Creates a [CartItem].
  CartItem({
    required this.name,
    required this.price,
    required this.icon,
    required this.color,
    this.quantity = 1,
  });

  /// Name of the product.
  final String name;

  /// Price of one unit.
  final double price;

  /// Picture of the product.
  final IconData icon;

  /// Background of the picture.
  final Color color;

  /// Units in the cart.
  int quantity;
}

String _money(double value) => '\$${value.toStringAsFixed(2)}';

/// Sample demonstrating `CartScreenSample`.
class CartScreenSample extends StatefulWidget {
  /// Creates a [CartScreenSample].
  const CartScreenSample({super.key});

  @override
  State<CartScreenSample> createState() => _CartScreenSampleState();
}

class _CartScreenSampleState extends State<CartScreenSample> {
  final _items = <CartItem>[
    CartItem(
      name: 'Wireless headphones',
      price: 89.9,
      icon: Icons.headphones,
      color: const Color(0xFFD1C4E9),
    ),
    CartItem(
      name: 'Desk lamp',
      price: 34.5,
      icon: Icons.light,
      color: const Color(0xFFFFE0B2),
      quantity: 2,
    ),
    CartItem(
      name: 'Travel mug',
      price: 18,
      icon: Icons.coffee,
      color: const Color(0xFFB2DFDB),
    ),
  ];

  void _checkOut() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Order placed')),
    );
    setState(_items.clear);
  }

  @override
  Widget build(BuildContext context) {
    final subtotal = _items.fold<double>(
      0,
      (total, item) => total + item.price * item.quantity,
    );
    final delivery = subtotal >= 150 || _items.isEmpty ? 0.0 : 9.9;

    return Scaffold(
      body: _items.isEmpty
          ? const Center(child: Text('Your cart is empty'))
          : ListView(
              padding: const EdgeInsets.symmetric(vertical: 8),
              children: <Widget>[
                for (final item in _items)
                  Dismissible(
                    key: ObjectKey(item),
                    direction: DismissDirection.endToStart,
                    onDismissed: (_) => setState(() => _items.remove(item)),
                    background: Container(
                      color: Colors.red,
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.only(right: 24),
                      child: const Icon(Icons.delete, color: Colors.white),
                    ),
                    child: CartItemTile(
                      item: item,
                      onQuantityChanged: (quantity) =>
                          setState(() => item.quantity = quantity),
                    ),
                  ),
              ],
            ),
      bottomNavigationBar: Material(
        elevation: 8,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                SummaryLine(label: 'Subtotal', value: _money(subtotal)),
                SummaryLine(
                  label: 'Delivery',
                  value: delivery == 0 ? 'Free' : _money(delivery),
                ),
                const Divider(height: 20),
                SummaryLine(
                  label: 'Total',
                  value: _money(subtotal + delivery),
                  isTotal: true,
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: FilledButton(
                    onPressed: _items.isEmpty ? null : _checkOut,
                    child: const Text('Check out'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Row with a product and the buttons that change its quantity.
class CartItemTile extends StatelessWidget {
  /// Creates a [CartItemTile].
  const CartItemTile({
    required this.item,
    required this.onQuantityChanged,
    super.key,
  });

  /// The product on display.
  final CartItem item;

  /// Called with the new quantity.
  final ValueChanged<int> onQuantityChanged;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: <Widget>[
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: item.color,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(item.icon, size: 36, color: Colors.black87),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(item.name, style: textTheme.titleSmall),
                const SizedBox(height: 4),
                Text(_money(item.price), style: textTheme.bodyMedium),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Remove one',
            onPressed: item.quantity > 1
                ? () => onQuantityChanged(item.quantity - 1)
                : null,
            icon: const Icon(Icons.remove_circle_outline),
          ),
          Text('${item.quantity}', style: textTheme.titleMedium),
          IconButton(
            tooltip: 'Add one',
            onPressed: () => onQuantityChanged(item.quantity + 1),
            icon: const Icon(Icons.add_circle_outline),
          ),
        ],
      ),
    );
  }
}

/// Label on the left, amount on the right.
class SummaryLine extends StatelessWidget {
  /// Creates a [SummaryLine].
  const SummaryLine({
    required this.label,
    required this.value,
    this.isTotal = false,
    super.key,
  });

  /// What the amount is.
  final String label;

  /// The amount.
  final String value;

  /// Whether this is the line that stands out.
  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final style = isTotal ? textTheme.titleLarge : textTheme.bodyMedium;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(label, style: style),
          Text(value, style: style),
        ],
      ),
    );
  }
}
