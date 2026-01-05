import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NextPage extends StatelessWidget {
  const NextPage({super.key, this.from});

  final String? from;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Next Page')),
      body: Center(
        child: Column(
          spacing: 10.0,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SelectableText('Navigated via: ${from ?? 'unknown'}'),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () => context.pop(42),
              child: const Text('Return 42 and close (context.pop(42))'),
            ),
            ElevatedButton(
              onPressed: () => context.pop(),
              child: const Text('Back (context.pop())'),
            ),
            const SizedBox(height: 8),
            const SelectableText(
              'Note: If this page was reached via `push`, the caller can await a returned value. If reached via `go`, there is no awaiting caller to receive a return value.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
