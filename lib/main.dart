
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:scube/routes/route_names.dart';
import 'package:scube/utils/constraints.dart';
import 'package:scube/widget/custom_theme.dart';
import 'package:scube/widget/fetch_error_text.dart';



Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
     return MaterialApp(
          debugShowCheckedModeBanner: false,
          initialRoute: RouteNames.loginScreen,
          onGenerateRoute: RouteNames.generateRoutes,
          onUnknownRoute: (RouteSettings settings) {
            return MaterialPageRoute(
              builder: (_) => Scaffold(
                body: FetchErrorText(
                    text: 'No route defined for ${settings.name}',
                    textColor: redColor),
              ),
            );
          },
          theme: MyTheme.theme,
        );
  }
}