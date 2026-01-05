// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'routes.dart';

// **************************************************************************
// GoRouterGenerator
// **************************************************************************

List<RouteBase> get $appRoutes => [$startRoute, $nextRoute];

RouteBase get $startRoute =>
    GoRouteData.$route(path: '/', factory: $StartRoute._fromState);

mixin $StartRoute on GoRouteData {
  static StartRoute _fromState(GoRouterState state) => const StartRoute();

  @override
  String get location => GoRouteData.$location('/');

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

RouteBase get $nextRoute =>
    GoRouteData.$route(path: '/next', factory: $NextRoute._fromState);

mixin $NextRoute on GoRouteData {
  static NextRoute _fromState(GoRouterState state) =>
      NextRoute(from: state.uri.queryParameters['from']);

  NextRoute get _self => this as NextRoute;

  @override
  String get location => GoRouteData.$location(
    '/next',
    queryParams: {if (_self.from != null) 'from': _self.from},
  );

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
