import 'package:flutter/material.dart';
import 'package:flutter_web_work_shop/src/pages/start_page.dart';
import 'package:go_router/go_router.dart';

part 'start_route.g.dart';

@TypedGoRoute<StartRoute>(path: '/')
class StartRoute extends GoRouteData with $StartRoute {
  const StartRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const StartPage();
}