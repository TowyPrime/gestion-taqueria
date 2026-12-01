import 'package:flutter/material.dart';
import 'package:gestion_taqueria_lety/models/user_rol.dart';
import 'package:gestion_taqueria_lety/screens/caja_screen.dart';
import 'package:gestion_taqueria_lety/screens/home_screen.dart';
import 'package:gestion_taqueria_lety/screens/sin_permisos_screen.dart';
import 'package:gestion_taqueria_lety/services/user_service.dart';
import 'package:gestion_taqueria_lety/widgets/error_screen.dart';
import 'package:gestion_taqueria_lety/widgets/loading_screen.dart';

class RoleGate extends StatefulWidget {
  final String uid;

  const RoleGate({required this.uid, super.key});

  @override
  State<RoleGate> createState() => _RoleGateState();
}

class _RoleGateState extends State<RoleGate> {
  late final Stream<UserRol?> _rolStream;

  final UserService _userService = UserService();

  @override
  void initState() {
    super.initState();
    _rolStream = _userService.streamRol(widget.uid);
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<UserRol?>(
      stream: _rolStream,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const LoadingScreen();
        }
        if (snapshot.hasError) {
          return ErrorScreen(
            errorMessage: 'No se pudo obtener el rol de usuario',
            isScreenError: true,
          );
        }
        final rol = snapshot.data;

        if (rol == null) {
          return const SinPermisosScreen();
        }

        return switch (rol) {
          UserRol.admin || UserRol.cocina => const HomeScreen(),
          UserRol.caja => const CajaScreen(),
        };
      },
    );
  }
}
