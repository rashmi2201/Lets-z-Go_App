import 'package:flutter/material.dart';
import 'package:letz_go/app/app_view_model.dart';
import 'package:letz_go/onboarding/splash_screen.dart';
import 'package:letz_go/screens/location/location_view_model.dart';
import 'package:letz_go/screens/login/login_view_model.dart';
import 'package:letz_go/screens/signup/signup_view_model.dart';
import 'package:provider/provider.dart';

import '../screens/choose_categories/choose_categories_view_model.dart';
import '../screens/home_screen/home_screen_mixz_view_model.dart';

class AppView extends StatefulWidget {
  const AppView({super.key});

  @override
  State<AppView> createState() => _AppViewState();
}

final routeObserver = RouteObserver<PageRoute>();

class _AppViewState extends State<AppView> with WidgetsBindingObserver {
  static BuildContext? appContext;
  final _app = AppModel();

  @override
  void initState() {
    super.initState();
    appContext = context;
  }

  Color statusBarColor = Colors.transparent;

  @override
  Widget build(BuildContext context) {
    appContext = context;
    return ChangeNotifierProvider<AppModel>.value(
      value: _app,
      child: Consumer<AppModel>(
        builder: (context, value, child) {
          value.isLoading = false;
          if (value.isLoading) {
            return Container(
              color: Theme.of(context).colorScheme.background,
            );
          }
          return MultiProvider(
            providers: [
              ChangeNotifierProvider<SignupViewModel>(
                  create: (_) => SignupViewModel()),
              ChangeNotifierProvider<LoginViewModel>(
                  create: (_) => LoginViewModel()),
              ChangeNotifierProvider<ChooseCategoriesViewModel>(
                  create: (_) => ChooseCategoriesViewModel()),
              ChangeNotifierProvider<HomeScreenMixzViewModel>(
                  create: (_) => HomeScreenMixzViewModel()),
              ChangeNotifierProvider<LocationViewModel>(
                  create: (_) => LocationViewModel()),
            ],
            child: MaterialApp(
              scrollBehavior:
                  const ScrollBehavior().copyWith(overscroll: false),
              debugShowCheckedModeBanner: false,
              builder: (BuildContext context, Widget? child) {
                final MediaQueryData data = MediaQuery.of(context);
                return MediaQuery(
                    data: data.copyWith(textScaler: const TextScaler.linear(1)),
                    child: child!);
              },
              home: NotificationListener<ScrollNotification>(
                onNotification: (notification) {
                  return false;
                },
                child: SplashScreen(),
              ),
              routes: const <String, WidgetBuilder>{},
              title: "Letz Go",
              navigatorObservers: [routeObserver],
            ),
          );
        },
      ),
    );
  }
}
