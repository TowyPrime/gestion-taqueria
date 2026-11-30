import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:gestion_taqueria_lety/models/user_rol.dart';

class UserService {
  //Instancia de Firebase
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  //Obtención de rol extrayendolo desde la colección
  Stream<UserRol?> streamRol(String uid) {
    return _firestore.collection('users').doc(uid).snapshots().map((snapshot) {
      final data = snapshot.data();
      if (data == null) {
        return null;
      }

      final rolCrudo = data['role'];
      final rolValue = rolCrudo is String ? rolCrudo : null;

      //Usar el fromString para convertir el string en enum
      return UserRol.fromString(rolValue);
    });
  }
}
