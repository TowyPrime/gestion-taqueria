import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gestion_taqueria_lety/utils/show_notification.dart';

Future<bool> _confirmarCierreSesion(BuildContext context) async {
  final confirmado = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('¿Cerrar sesión?'),
      content: const Text('Dejarás de recibir los pedidos en este dispositivo.'),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: const Text('Cancelar'),
        ),
        FilledButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          child: const Text('Cerrar sesión'),
        ),
      ],
    ),
  );

  // Tocar fuera del diálogo devuelve null: se trata como "no salir".
  return confirmado == true;
}

Future<void> cerrarSesion(BuildContext context) async {
  final confirmado = await _confirmarCierreSesion(context);
  if (!confirmado) return;

  await FirebaseAuth.instance.signOut();
  if (context.mounted) {
    showNotification(
      context,
      message: 'Cerraste sesión correctamente',
      type: NotificationType.success,
    );
  }
}
