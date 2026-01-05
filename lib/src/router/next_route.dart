import 'package:flutter/material.dart';
import 'package:flutter_web_work_shop/src/pages/next_page.dart';
import 'package:go_router/go_router.dart';

part 'next_route.g.dart';

@TypedGoRoute<NextRoute>(path: '/next')
class NextRoute extends GoRouteData with $NextRoute {
  const NextRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) => const NextPage();
}
