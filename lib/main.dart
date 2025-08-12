import 'package:agent_flutter/auth/io/registration/viewModel/registration_view_model.dart';
import 'package:agent_flutter/utils/language/demo_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
import 'auth/io/password/viewModel/password_view_model.dart';
import 'auth/io/phone/viewModel/phone_view_model.dart';
import 'auth/io/pin/viewModel/pin_view_model.dart';
import 'auth/route/routes.dart';
import 'auth/route/routes_names.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => PhoneViewModel()),
        // ChangeNotifierProvider(create: (_) => UserViewModel()),
        ChangeNotifierProvider(create: (_) => PasswordViewModel()),
        ChangeNotifierProvider(create: (_) => PinViewModel()),
        ChangeNotifierProvider(create: (_) => RegistrationViewModel())
      ],
      child: MaterialApp(
        localizationsDelegates: const [
          DemoLocalizationsDelegate(),
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: const [
          Locale('en'),
          Locale('ru'),
        ],
        locale: const Locale('ru'),
        title: 'Flutter Demo',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        initialRoute: RouteNames.registrationScreen,
        onGenerateRoute: Routes.generateRoutes,
      ),
    );
  }
}
