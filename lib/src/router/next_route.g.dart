// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'next_route.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$nextRoute];

RouteBase get $nextRoute =>
    GoRouteData.$route(path: '/next', factory: $NextRoute._fromState);

mixin $NextRoute on GoRouteData {
  static NextRoute _fromState(GoRouterState state) => const NextRoute();

  @override
  String get location => GoRouteData.$location('/next');

  @override
  void go(BuildContext context) => context.go(location);

  @override
  Future<T?> push<T>(BuildContext context) => context.push<T>(location);

  @override
  void pushReplacement(BuildContext context) =>
      context.pushReplacement(location);

  @override
  void replace(BuildContext context) => context.replace(location);
}
