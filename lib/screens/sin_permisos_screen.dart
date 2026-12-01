import 'package:flutter/material.dart';
import 'package:gestion_taqueria_lety/utils/auth_helper.dart';

class SinPermisosScreen extends StatelessWidget {
  const SinPermisosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(
        title: Text('Permisos insuficientes'),
        actions: [
          IconButton(
            onPressed: () async {
              await cerrarSesion(context);
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Tu cuenta no tiene permisos para acceder a esta sección',
                textAlign: TextAlign.center,
                style: textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
