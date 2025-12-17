import 'package:flutter/material.dart';
import 'package:scube/presentation/screen/authentication/login_screen.dart';
import 'package:scube/presentation/screen/scm_screen/components/dataViewdetailsScreen.dart';
import 'package:scube/presentation/screen/scm_screen/components/emptyDataWidget.dart';
import 'package:scube/presentation/screen/scm_screen/scm_screen.dart';

class RouteNames {
  static const String loginScreen = '/loginScreen';
  static const String scmScreen = '/ScmScreen';
  static const String emptyDataWidget = '/emptyDataWidget';
  static const String dataViewDetailsScreen = '/dataViewDetailsScreen';

  static Route<dynamic>? generateRoutes(RouteSettings settings) {
    switch (settings.name) {
      case loginScreen:
        return MaterialPageRoute(builder: (_) => LoginScreen());

      case scmScreen:
        return MaterialPageRoute(builder: (_) => SCMDashboardScreen());

      case emptyDataWidget:
        return MaterialPageRoute(builder: (_) => EmptyDataWidget());

      case dataViewDetailsScreen:
        return MaterialPageRoute(builder: (_) => DataViewDetailsScreen());

      default:
        return MaterialPageRoute(
          builder:
              (_) => Scaffold(
                body: Center(child: Text('No Route Found ${settings.name}')),
              ),
        );
    }
  }
}
