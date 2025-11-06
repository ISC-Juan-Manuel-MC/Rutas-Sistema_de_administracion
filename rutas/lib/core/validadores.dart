import 'package:form_validator/form_validator.dart';

class Validadores {
  static final validarNombre = ValidationBuilder()
      .required('El nombre es obligatorio')
      .minLength(3, 'Debe tener al menos 3 caracteres')
      .maxLength(50, 'No puede superar los 50 caracteres')
      .build();

  static final validarCorreo = ValidationBuilder()
      .required('El correo es obligatorio')
      .email('Formato de correo inválido')
      .maxLength(100, 'Correo demasiado largo')
      .build();
}
