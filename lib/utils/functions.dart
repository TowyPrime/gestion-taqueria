import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gestion_taqueria_lety/utils/show_notification.dart';

final FirebaseAuth _auth = FirebaseAuth.instance;

Future<void> cerrarSesion(BuildContext context) async {
  await _auth.signOut();
  if (context.mounted) {
    showNotification(
      context,
      message: 'Cerraste sesión correctamente',
      type: NotificationType.success,
    );
  }
}
