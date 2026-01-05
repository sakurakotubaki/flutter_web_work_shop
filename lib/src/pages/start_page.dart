import 'package:flutter/material.dart';
import 'package:flutter_web_work_shop/src/routes.dart';
import 'package:go_router/go_router.dart';

class StartPage extends StatelessWidget {
  const StartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Start Page')),
      body: Center(
        child: Column(
          spacing: 10.0,
          mainAxisSize: .min,
          children: [
            ElevatedButton(
              onPressed: () => context.go('/next'),
              child: const Text('Go to Next'),
            ),
            ElevatedButton(
              onPressed: () => NextRoute(from: 'go').go(context),
              child: const Text('Next Route (via go)'),
            ),
            ElevatedButton(
              onPressed: () async {
                final int? result = await const NextRoute(from: 'push').push<int>(context);
                if (result != null && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Returned: $result')),
                  );
                }
              },
              child: const Text('Push Next Route and Await Result (via push)'),
            ),
          ],
        ),
      ),
    );
  }
}
