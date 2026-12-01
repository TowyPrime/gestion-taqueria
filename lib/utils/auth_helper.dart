import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gestion_taqueria_lety/utils/show_notification.dart';

Future<void> cerrarSesion(BuildContext context) async {
  await FirebaseAuth.instance.signOut();
  if (context.mounted) {
    showNotification(
      context,
      message: 'Cerraste sesión correctamente',
      type: NotificationType.success,
    );
  }
}
