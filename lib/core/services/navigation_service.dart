// // created by FAMZY CodeWorks
// import 'package:flutter/material.dart';

// class NavigationService {
//   static final NavigationService _instance = NavigationService._internal();
//   factory NavigationService() => _instance;
//   NavigationService._internal();

//   GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

//   BuildContext? get context => navigatorKey.currentContext;

//   Future<void> navigateTo(String routeName, {Object? arguments}) async {
//     if (context != null) {
//       Navigator.pushNamed(context!, routeName, arguments: arguments);
//     }
//   }

//   Future<void> navigateReplacement(
//     String routeName, {
//     Object? arguments,
//   }) async {
//     if (context != null) {
//       Navigator.pushReplacementNamed(context!, routeName, arguments: arguments);
//     }
//   }

//   void pop() {
//     if (context != null) {
//       Navigator.pop(context!);
//     }
//   }

//   void showSnackBar(String message) {
//     if (context != null) {
//       ScaffoldMessenger.of(
//         context!,
//       ).showSnackBar(SnackBar(content: Text(message)));
//     }
//   }
// }

// created by FAMZY CodeWorks

import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rehan_trader_website/core/constants/app_constants.dart';

class NavigationService {
  static final NavigationService _instance = NavigationService._internal();
  factory NavigationService() => _instance;
  NavigationService._internal();

  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  BuildContext? get context => navigatorKey.currentContext;

  String? _currentRouteName;
  String? get currentRouteName => _currentRouteName;

  //method so the observer can update the name
  void updateRouteName(String? name) {
    _currentRouteName = name;
  }

  Future<void> navigateTo(String routeName, {Object? arguments}) async {
    if (context != null) {
      await Navigator.pushNamed(context!, routeName, arguments: arguments);
    }
  }

  Future<void> navigateReplacement(
    String routeName, {
    Object? arguments,
  }) async {
    if (context != null) {
      _currentRouteName = routeName;
      await Navigator.pushReplacementNamed(
        context!,
        routeName,
        arguments: arguments,
      );
    }
  }

  void pop() {
    if (context != null) {
      Navigator.pop(context!);
    }
  }

  Future<void> maybePop() async {
    if (navigatorKey.currentState != null) {
      await navigatorKey.currentState!.maybePop();
    }
  }

  //pop until specified route
  void popUntil(String routeName) {
    if (context != null) {
      _currentRouteName = routeName;
      Navigator.popUntil(context!, (route) => route.settings.name == routeName);
    }
  }

  //clear everything that's in stack
  Future<void> navigateAndClearStack(
    String routeName, {
    Object? arguments,
    bool Function(Route<dynamic>)? predicate,
  }) async {
    if (context != null) {
      _currentRouteName = routeName;
      await Navigator.pushNamedAndRemoveUntil(
        context!,
        routeName,
        predicate ?? (route) => false, //default, clear all routes
        arguments: arguments,
      );
    }
  }

  //awesome snackbar content
  void showSnackBar({
    required String title,
    required String message,
    ContentType type = ContentType.success,
    int duration = 5,
  }) {
    // if (context == null) return;
    // Guard: If the context is null or the widget is unmounted, stop.
    if (context == null || !context!.mounted) return;
    final snackBar = SnackBar(
      elevation: 2,
      behavior: SnackBarBehavior.floating,
      backgroundColor: Colors.transparent,
      dismissDirection: DismissDirection.horizontal,
      duration: Duration(seconds: duration),
      content: AwesomeSnackbarContent(
        titleTextStyle: AppConstants.snackbarTitle,
        title: title,
        message: message,
        messageTextStyle: AppConstants.snackbarMessage,
        contentType: type,
      ),
    );

    ScaffoldMessenger.of(context!)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }
}
