// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appName => 'TelsiApp';

  @override
  String get tagline => 'Walky-Talky Profesional';

  @override
  String get login => 'Iniciar sesión';

  @override
  String get register => 'Registrarse';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get email => 'Correo electrónico';

  @override
  String get password => 'Contraseña';

  @override
  String get forgotPassword => 'Olvidé mi contraseña';

  @override
  String get noAccount => '¿No tienes cuenta?';

  @override
  String get hasAccount => '¿Ya tienes cuenta?';

  @override
  String get createAccount => 'Crear cuenta';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Guardar';

  @override
  String get delete => 'Eliminar';

  @override
  String get confirm => 'Confirmar';

  @override
  String get yes => 'Sí';

  @override
  String get no => 'No';

  @override
  String get error => 'Error';

  @override
  String get success => 'Éxito';

  @override
  String get loading => 'Cargando...';

  @override
  String get channelList => 'Mis Canales';

  @override
  String get createChannel => 'Nuevo Canal';

  @override
  String get joinChannel => 'Unirse al Canal';

  @override
  String get channelName => 'Nombre del canal';

  @override
  String get create => 'Crear';

  @override
  String get join => 'Unirse';

  @override
  String get inviteCode => 'Código de invitación';

  @override
  String get enterInviteCode => 'Ingresa el código de invitación:';

  @override
  String get invalidCode => '¡Código de invitación inválido!';

  @override
  String get channelFull => '¡Canal lleno!';

  @override
  String get copyCode => 'Copiar código';

  @override
  String get codeCopied => '¡Código copiado!';

  @override
  String get channelCreated => '¡Canal creado!';

  @override
  String get shareInviteCode =>
      'Comparte el código de invitación con tus amigos:';

  @override
  String maxMembers(int count) {
    return 'Máximo $count personas';
  }

  @override
  String members(int count) {
    return '$count personas';
  }

  @override
  String get deleteChannel => 'Eliminar canal';

  @override
  String get deleteChannelConfirm =>
      '¿Estás seguro de que quieres eliminar este canal?';

  @override
  String get leaveChannel => 'Salir del canal';

  @override
  String get leaveChannelConfirm =>
      '¿Estás seguro de que quieres salir de este canal?';

  @override
  String get leave => 'Salir';

  @override
  String get changeName => 'Cambiar nombre';

  @override
  String get nameUpdated => 'Tu nombre ha sido actualizado';

  @override
  String get nameHint => 'Tu nombre o apodo';

  @override
  String get pushToTalk => 'Mantén presionado para hablar';

  @override
  String get talking => 'Estás hablando...';

  @override
  String get muted => 'Estás silenciado';

  @override
  String get emergencyActive => 'Emergencia activa — audio al canal';

  @override
  String get notificationMode => 'Modo notificación';

  @override
  String get walkyTalkyMode => 'Modo Walky-Talky';

  @override
  String get notificationModeDesc =>
      'Recibir notificaciones cuando está cerrado';

  @override
  String get walkyTalkyModeDesc => 'Funciona en segundo plano';

  @override
  String get emergency => 'EMERGENCIA';

  @override
  String get emergencyCancel => 'CANCELAR';

  @override
  String get emergencyAlarm => '¡ALARMA DE EMERGENCIA!';

  @override
  String get emergencyMode => 'ESTÁS EN MODO EMERGENCIA';

  @override
  String get silenceAlarm => 'Silenciar';

  @override
  String get map => 'Mapa';

  @override
  String get shareLocation => 'Compartiendo ubicación';

  @override
  String get goToEmergency => 'Ir a emergencia';

  @override
  String get noMembersInChannel => 'Nadie en el canal';

  @override
  String get isSpeaking => 'hablando...';

  @override
  String get searchChannel => 'Buscar canal...';

  @override
  String get deleteAccount => 'Eliminar cuenta';

  @override
  String get deleteAccountConfirm =>
      'Tu cuenta será eliminada permanentemente. ¡Esta acción no se puede deshacer!';

  @override
  String get enterPassword => 'Ingresa tu contraseña:';

  @override
  String get wrongPassword => '¡Contraseña incorrecta o error!';

  @override
  String get accountDeleted => 'Tu cuenta ha sido eliminada.';

  @override
  String get selectLanguage => 'Seleccionar idioma';

  @override
  String get language => 'Idioma';

  @override
  String get foregroundServiceTitle => 'TelsiApp — Modo Walky-Talky';

  @override
  String get foregroundServiceDesc => 'escuchando en el canal';

  @override
  String get verifyEmail => 'Verifica tu correo';

  @override
  String get verifyEmailDesc =>
      'Se ha enviado un enlace de verificación a tu correo electrónico.';

  @override
  String get resendEmail => 'Reenviar';

  @override
  String get checkEmail => 'Revisar correo';

  @override
  String get code => 'Código: ';

  @override
  String get name => 'Nombre';

  @override
  String get weakPassword => 'La contraseña debe tener al menos 6 caracteres';

  @override
  String get emailInUse => 'Este correo ya está registrado';

  @override
  String get googleLogin => 'Iniciar sesión con Google';
}
