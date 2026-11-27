import 'package:flutter/material.dart';

class GlobalFloatingButtonsController {
  static final ValueNotifier<bool> isVisible = ValueNotifier<bool>(false);

  static void hide() {
    isVisible.value = false;
  }

  static void show() {
    isVisible.value = true;
  }
}

class FloatingButtonsRouteObserver extends NavigatorObserver {
  final List<Route<dynamic>> _pageStack = <Route<dynamic>>[];
  static final Set<Route<dynamic>> _explicitlyHiddenRoutes = <Route<dynamic>>{};

  static void markRouteHidden(BuildContext context) {
    final route = ModalRoute.of(context);
    if (route != null) {
      _explicitlyHiddenRoutes.add(route);
      floatingButtonsRouteObserver._update();
    }
  }

  bool _isPage(Route<dynamic> route) => route is PageRoute;

  bool _isRouteHidden(Route<dynamic>? route) {
    if (route == null) return false;
    if (_explicitlyHiddenRoutes.contains(route)) return true;
    final name = route.settings.name;
    return name == '/' ||
        name == '/splash' ||
        name == '/login' ||
        name == '/signup';
  }

  void _update() {
    if (_pageStack.isEmpty) {
      GlobalFloatingButtonsController.isVisible.value = false;
      return;
    }
    final topRoute = _pageStack.last;
    final bool hidden = _isRouteHidden(topRoute);
    GlobalFloatingButtonsController.isVisible.value = !hidden;
  }

  @override
  void didPush(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPush(route, previousRoute);
    if (_isPage(route)) {
      _pageStack.add(route);
      _update();
    }
  }

  @override
  void didPop(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didPop(route, previousRoute);
    if (_isPage(route)) {
      _pageStack.remove(route);
      _explicitlyHiddenRoutes.remove(route);
      _update();
    }
  }

  @override
  void didReplace({Route<dynamic>? newRoute, Route<dynamic>? oldRoute}) {
    super.didReplace(newRoute: newRoute, oldRoute: oldRoute);
    if (oldRoute != null && _isPage(oldRoute)) {
      _pageStack.remove(oldRoute);
      _explicitlyHiddenRoutes.remove(oldRoute);
    }
    if (newRoute != null && _isPage(newRoute)) {
      _pageStack.add(newRoute);
    }
    _update();
  }

  @override
  void didRemove(Route<dynamic> route, Route<dynamic>? previousRoute) {
    super.didRemove(route, previousRoute);
    if (_isPage(route)) {
      _pageStack.remove(route);
      _explicitlyHiddenRoutes.remove(route);
      _update();
    }
  }
}

final FloatingButtonsRouteObserver floatingButtonsRouteObserver =
    FloatingButtonsRouteObserver();
