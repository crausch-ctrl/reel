import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../services/auth_service.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(
    auth: FirebaseAuth.instance,
    googleSignIn: GoogleSignIn.instance,
  );
});

final authStateProvider = StreamProvider<User?>((ref) {
  return ref.watch(authServiceProvider).authStateChanges();
});

class AuthController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<void> _run(Future<void> Function() action) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(action);
  }

  Future<void> signIn(String email, String password) => _run(
        () => ref.read(authServiceProvider).signIn(email: email, password: password),
      );

  Future<void> signUp(String name, String email, String password) => _run(
        () => ref.read(authServiceProvider).signUp(name: name, email: email, password: password),
      );

  Future<void> signInWithGoogle() => _run(
        () => ref.read(authServiceProvider).signInWithGoogle(),
      );

  Future<void> sendPasswordReset(String email) => _run(
        () => ref.read(authServiceProvider).sendPasswordReset(email),
      );

  Future<void> signOut() => _run(
        () => ref.read(authServiceProvider).signOut(),
      );
}

final authControllerProvider =
    AsyncNotifierProvider<AuthController, void>(AuthController.new);