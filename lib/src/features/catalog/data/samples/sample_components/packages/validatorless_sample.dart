import 'package:material_ui/material_ui.dart';
import 'package:validatorless/validatorless.dart';

void main() {
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ValidatorlessSample(),
    ),
  );
}

/// Sample demonstrating `ValidatorlessSample`.
class ValidatorlessSample extends StatefulWidget {
  /// Creates a [ValidatorlessSample].
  const ValidatorlessSample({super.key});

  @override
  State<ValidatorlessSample> createState() => _ValidatorlessSampleState();
}

class _ValidatorlessSampleState extends State<ValidatorlessSample> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();

  void _submit() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Valid form'),
        ),
      );
    }
  }

  @override
  void dispose() {
    _passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              children: <Widget>[
                TextFormField(
                  decoration: const InputDecoration(labelText: 'Email'),
                  keyboardType: TextInputType.emailAddress,
                  validator: Validatorless.multiple([
                    Validatorless.required('Enter your email'),
                    Validatorless.email('Invalid email'),
                  ]),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _passwordController,
                  decoration: const InputDecoration(labelText: 'Password'),
                  obscureText: true,
                  validator: Validatorless.multiple([
                    Validatorless.required('Enter a password'),
                    Validatorless.min(8, 'Use at least 8 characters'),
                  ]),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Confirm password',
                  ),
                  obscureText: true,
                  validator: Validatorless.multiple([
                    Validatorless.required('Confirm the password'),
                    Validatorless.compare(
                      _passwordController,
                      'Passwords do not match',
                    ),
                  ]),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _submit,
                  child: const Text('Submit'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
