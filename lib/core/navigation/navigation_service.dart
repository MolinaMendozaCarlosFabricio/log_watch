import 'package:flutter/cupertino.dart';

class NavigationService {
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  Future<dynamic>? pushNamed(String routeName, {Object? arguments}) {
    return navigatorKey.currentState?.pushNamed(
      routeName,
      arguments: arguments
    );
  }

  void pop() {
    navigatorKey.currentState?.pop();
  }

  Future<dynamic>? pushReplacementNamed(String routeName){
    return navigatorKey.currentState?.pushReplacementNamed(routeName);
  }
}