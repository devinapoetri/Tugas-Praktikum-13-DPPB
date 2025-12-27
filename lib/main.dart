import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/app_router.dart';
import 'core/dio_client.dart';

import 'mvc/auth/bloc/auth_bloc.dart';
import 'mvc/auth/data/auth_repository.dart';
import 'mvc/auth/data/auth_storage.dart';

import 'mvc/posts/bloc/post_bloc.dart';
import 'mvc/posts/data/post_repository.dart';
import 'package:api/mvc/posts/view/mainpage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = CustomHttpOverrides();

  const baseUrl = 'http://10.0.2.2:8000/api';

  final authStorage = AuthStorage();
  final token = await authStorage.getToken();

  final dioClient = DioClient(baseUrl: baseUrl, token: token);
  final authRepository = AuthRepository(dioClient);
  final postRepository = PostRepository(dioClient);

  runApp(
    MyApp(
      appRouter: AppRouter(),
      authRepository: authRepository,
      authStorage: authStorage,
      postRepository: postRepository,
      dioClient: dioClient,
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.appRouter,
    required this.authRepository,
    required this.authStorage,
    required this.postRepository,
    required this.dioClient,
  });

  final AppRouter appRouter;
  final AuthRepository authRepository;
  final AuthStorage authStorage;
  final PostRepository postRepository;
  final DioClient dioClient;

  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static final GlobalKey<ScaffoldMessengerState> scaffoldMessengerKey =
      GlobalKey<ScaffoldMessengerState>();

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider.value(value: authRepository),
        RepositoryProvider.value(value: authStorage),
        RepositoryProvider.value(value: postRepository),
        RepositoryProvider.value(value: dioClient),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => AuthBloc(
              authRepository: authRepository,
              authStorage: authStorage,
            )..add(const AuthCheckRequested()),
          ),
          BlocProvider(create: (_) => PostBloc(postRepository)),
        ],
        child: BlocListener<AuthBloc, AuthState>(
          listener: (context, state) async {
            if (state.status == AuthStatus.authenticated) {
              final token = await authStorage.getToken();
              if (token != null) {
                dioClient.updateToken(token);
              }

              scaffoldMessengerKey.currentState?.showSnackBar(
                SnackBar(
                  content: Text(state.message ?? 'Login berhasil'),
                  backgroundColor: Colors.green,
                ),
              );

              navigatorKey.currentState?.pushNamedAndRemoveUntil(
                '/main',
                (_) => false,
              );
            }
            if (state.status == AuthStatus.unauthenticated) {
              dioClient.clearToken();

              if (state.message != null) {
                scaffoldMessengerKey.currentState?.showSnackBar(
                  SnackBar(
                    content: Text(state.message!),
                    backgroundColor: Colors.red,
                  ),
                );
              }

              navigatorKey.currentState?.pushNamedAndRemoveUntil(
                '/login',
                (_) => false,
              );
            }
          },
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Flutter Laravel API',
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
              useMaterial3: true,
            ),
            navigatorKey: navigatorKey,
            scaffoldMessengerKey: scaffoldMessengerKey,
            initialRoute: loginRoute,
            onGenerateRoute: appRouter.onGenerateRoute,
          ),
        ),
      ),
    );
  }
}

class CustomHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..connectionTimeout = const Duration(seconds: 30);
  }
}
