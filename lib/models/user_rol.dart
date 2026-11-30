enum UserRol {
  admin,
  cocina,
  caja;

  static UserRol? fromString(String? rol) {
    return switch (rol?.trim().toLowerCase()) {
      'admin' => UserRol.admin,
      'cocina' => UserRol.cocina,
      'caja' => UserRol.caja,
      _ => null,
    };
  }
}
