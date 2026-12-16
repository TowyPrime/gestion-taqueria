import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gestion_taqueria_lety/firebase_options.dart';
import 'package:gestion_taqueria_lety/screens/auth_gate.dart';
import 'package:gestion_taqueria_lety/utils/constants.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestión de taqueria Lety',
      debugShowCheckedModeBanner: false,
      // Letra más grande solo en tablet (cocina). En el móvil no se toca,
      // así se respeta el tamaño de letra del sistema. Al ir aquí, también
      // afecta a diálogos y notificaciones.
      builder: (context, child) {
        final esTablet =
            MediaQuery.sizeOf(context).shortestSide >= ladoCortoMinimo;
        if (!esTablet || child == null) return child ?? const SizedBox.shrink();

        return MediaQuery(
          data: MediaQuery.of(
            context,
          ).copyWith(textScaler: TextScaler.linear(factorLetraTablet)),
          child: child,
        );
      },
      home: const AuthGate(),
    );
  }
}
