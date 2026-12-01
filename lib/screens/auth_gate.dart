import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gestion_taqueria_lety/screens/login_screen.dart';
import 'package:gestion_taqueria_lety/screens/role_gate.dart';
import 'package:gestion_taqueria_lety/widgets/error_screen.dart';
import 'package:gestion_taqueria_lety/widgets/loading_screen.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const LoadingScreen();
        }
        if (snapshot.hasError) {
          return const ErrorScreen(isScreenError: true);
        }

        final user = snapshot.data;

        if (user != null) {
          return RoleGate(uid: user.uid);
        }
        return const LoginScreen();
      },
    );
  }
}
