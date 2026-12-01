import 'package:flutter/material.dart';
import 'package:gestion_taqueria_lety/utils/auth_helper.dart';

class ErrorScreen extends StatelessWidget {
  final String errorMessage;
  final bool isScreenError;
  const ErrorScreen({
    super.key,
    this.errorMessage = "Ocurrió un error",
    this.isScreenError = false,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: isScreenError
          ? null
          : AppBar(
              title: const Text('¡Ocurrió un problema!'),
              actions: [
                IconButton(
                  onPressed: () async {
                    await cerrarSesion(context);
                  },
                  icon: const Icon(Icons.logout),
                ),
              ],
            ),
      body: Center(child: Text(errorMessage)),
    );
  }
}
