import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

const _products = <String>['Keyboard', 'Mouse', 'Monitor'];

void main() {
  runApp(const GoRouterSample());
}

/// Sample demonstrating `GoRouterSample`.
class GoRouterSample extends StatefulWidget {
  /// Creates a [GoRouterSample].
  const GoRouterSample({super.key});

  @override
  State<GoRouterSample> createState() => _GoRouterSampleState();
}

class _GoRouterSampleState extends State<GoRouterSample> {
  // Kept in the state: a router built inside build() would lose its location.
  final GoRouter _router = GoRouter(
    initialLocation: '/',
    overridePlatformDefaultLocation: true,
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (context, state) => const _ProductsScreen(),
        routes: <RouteBase>[
          GoRoute(
            path: 'product/:id',
            builder: (context, state) {
              return _ProductScreen(
                id: int.parse(state.pathParameters['id']!),
              );
            },
          ),
        ],
      ),
    ],
  );

  @override
  void dispose() {
    _router.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: Theme.of(context),
      routerConfig: _router,
    );
  }
}

class _ProductsScreen extends StatelessWidget {
  const _ProductsScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Products'),
      ),
      body: ListView.builder(
        itemCount: _products.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(_products[index]),
            subtitle: Text('/product/$index'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              context.go('/product/$index');
            },
          );
        },
      ),
    );
  }
}

class _ProductScreen extends StatelessWidget {
  const _ProductScreen({required this.id});

  final int id;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_products[id]),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text('Location: ${GoRouterState.of(context).uri}'),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                context.pop();
              },
              child: const Text('Back'),
            ),
          ],
        ),
      ),
    );
  }
}
