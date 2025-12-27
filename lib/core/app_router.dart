import 'package:flutter/material.dart';

import '../mvc/auth/view/login_page.dart';
import '../mvc/auth/view/register_page.dart';
import '../mvc/posts/view/post_page.dart';
import '../mvc/posts/view/home.dart';
import '../mvc/posts/view/profile.dart';
import '../mvc/posts/view/setting.dart';
import '../mvc/posts/view/mainpage.dart';

const String homeRoute = '/';
const String loginRoute = '/login';
const String registerRoute = '/register';
const String postsRoute = '/posts';
const String profileRoute = '/profile';
const String settingsRoute = '/settings';

class AppRouter {
  Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case homeRoute:
        return MaterialPageRoute(builder: (_) => const HomePage());

      case loginRoute:
        return MaterialPageRoute(builder: (_) => const LoginPage());

      case MainPage.routeName:
        return MaterialPageRoute(builder: (_) => const MainPage());

      case registerRoute:
        return MaterialPageRoute(builder: (_) => const RegisterPage());

      case postsRoute:
        return MaterialPageRoute(builder: (_) => const PostPage());

      case profileRoute:
        return MaterialPageRoute(builder: (_) => const ProfilePage());

      case settingsRoute:
        return MaterialPageRoute(builder: (_) => const SettingsPageRoute());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('Route not found'))),
        );
    }
  }
}
