import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'pages/start_page.dart';
import 'pages/next_page.dart';

part 'routes.g.dart';

@TypedGoRoute<StartRoute>(path: '/')
class StartRoute extends GoRouteData with $StartRoute {
  const StartRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const StartPage();
}

@TypedGoRoute<NextRoute>(path: '/next')
class NextRoute extends GoRouteData with $NextRoute {
  const NextRoute({this.from});

  final String? from;

  @override
  Widget build(BuildContext context, GoRouterState state) => NextPage(from: from);
}
