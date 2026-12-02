import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../screens/detail_screen.dart';
import '../screens/forgot_password_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/search_screen.dart';
import '../screens/sign_in_screen.dart';
import '../screens/sign_up_screen.dart';
import 'auth_providers.dart';

const _authRoutes = ['/sign-in', '/sign-up', '/forgot-password'];

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ValueNotifier<AsyncValue<User?>>(const AsyncLoading());
  ref.onDispose(authState.dispose);
  ref.listen(
    authStateProvider,
    (previous, next) => authState.value = next,
    fireImmediately: true,
  );

  return GoRouter(
    initialLocation: '/loading',
    refreshListenable: authState,
    redirect: (context, state) {
      final auth = authState.value;
      if (auth.isLoading) return null;

      final signedIn = auth.value != null;
      final location = state.matchedLocation;
      final onAuthPage = _authRoutes.contains(location);

      if (!signedIn) {
        return onAuthPage ? null : '/sign-in';
      }
      if (onAuthPage || location == '/loading') {
        return '/search';
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/loading',
        builder: (context, state) => const Scaffold(
          body: Center(child: CircularProgressIndicator()),
        ),
      ),
      GoRoute(
        path: '/sign-in',
        builder: (context, state) => const SignInScreen(),
      ),
      GoRoute(
        path: '/sign-up',
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: '/forgot-password',
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: '/search',
        builder: (context, state) => const SearchScreen(),
        routes: [
          GoRoute(
            path: 'movie/:id',
            builder: (context, state) {
              final id = int.parse(state.pathParameters['id']!);
              return DetailScreen(movieId: id);
            },
          ),
          GoRoute(
            path: 'profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),
    ],
  );
});