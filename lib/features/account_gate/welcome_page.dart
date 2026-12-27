import 'dart:developer' as developer;

import 'package:birdbreeder/common_imports.dart';
import 'package:birdbreeder/features/account/demo/store_demo_data.dart';
import 'package:birdbreeder/features/account/online/online_sign_in_page.dart';
import 'package:birdbreeder/features/account_gate/account_gate_cubit.dart';
import 'package:birdbreeder/shared/cubits/bird_breeder_cubit/bird_breeder_cubit.dart';
import 'package:birdbreeder/shared/widgets/legal_links.dart';

/// The first screen without an account: register, sign in, or look around
/// in the example Bestand (B-96).
class WelcomePage extends StatefulWidget {
  /// Creates the page.
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  bool _loadingDemo = false;

  /// The gate notices the sign-in and moves on by itself.
  void _openSignIn({required bool register}) => Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) =>
              OnlineSignInPage(register: register, onSignedIn: () {}),
        ),
      );

  Future<void> _startDemo() async {
    setState(() => _loadingDemo = true);
    final gate = context.read<AccountGateCubit>();
    final tr = context.tr;
    try {
      await gate.demo.start(
        context.read<BirdBreederCubit>(),
        lastName: tr.gate.demo_breeder,
        texts: tr,
      );
    } on DemoDataException catch (error, stackTrace) {
      developer.log(
        'Loading the demo failed',
        name: 'birdbreeder.demo',
        level: 1000,
        error: error,
        stackTrace: stackTrace,
      );
      if (mounted) context.snackError(tr.account.demo.failed);
    }
    gate.refresh();
  }

  @override
  Widget build(BuildContext context) {
    final tr = context.tr.gate;
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.asset(
                        'assets/branding/launcher_icon_1024.png',
                        width: 88,
                        height: 88,
                        excludeFromSemantics: true,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    tr.title,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineSmall
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(tr.subtitle, textAlign: TextAlign.center),
                  const SizedBox(height: 32),
                  FilledButton(
                    onPressed:
                        _loadingDemo ? null : () => _openSignIn(register: true),
                    child: Text(tr.register),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: _loadingDemo
                        ? null
                        : () => _openSignIn(register: false),
                    child: Text(tr.sign_in),
                  ),
                  const SizedBox(height: 24),
                  TextButton(
                    onPressed: _loadingDemo ? null : _startDemo,
                    child: _loadingDemo
                        ? const SizedBox.square(
                            dimension: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : Text(tr.demo),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    tr.backup_hint,
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodySmall,
                  ),
                  const LegalLinks(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
