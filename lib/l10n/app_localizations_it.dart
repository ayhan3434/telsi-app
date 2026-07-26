// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appName => 'TelsiApp';

  @override
  String get tagline => 'Walky-Talky Professionale';

  @override
  String get login => 'Accedi';

  @override
  String get register => 'Registrati';

  @override
  String get logout => 'Esci';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get forgotPassword => 'Password dimenticata';

  @override
  String get noAccount => 'Non hai un account?';

  @override
  String get hasAccount => 'Hai già un account?';

  @override
  String get createAccount => 'Crea account';

  @override
  String get cancel => 'Annulla';

  @override
  String get save => 'Salva';

  @override
  String get delete => 'Elimina';

  @override
  String get confirm => 'Conferma';

  @override
  String get yes => 'Sì';

  @override
  String get no => 'No';

  @override
  String get error => 'Errore';

  @override
  String get success => 'Successo';

  @override
  String get loading => 'Caricamento...';

  @override
  String get channelList => 'I miei canali';

  @override
  String get createChannel => 'Nuovo canale';

  @override
  String get joinChannel => 'Unisciti al canale';

  @override
  String get channelName => 'Nome del canale';

  @override
  String get create => 'Crea';

  @override
  String get join => 'Unisciti';

  @override
  String get inviteCode => 'Codice invito';

  @override
  String get enterInviteCode => 'Inserisci il codice invito:';

  @override
  String get invalidCode => 'Codice invito non valido!';

  @override
  String get channelFull => 'Canale pieno!';

  @override
  String get copyCode => 'Copia codice';

  @override
  String get codeCopied => 'Codice copiato!';

  @override
  String get channelCreated => 'Canale creato!';

  @override
  String get shareInviteCode => 'Condividi il codice invito con i tuoi amici:';

  @override
  String maxMembers(int count) {
    return 'Massimo $count persone';
  }

  @override
  String members(int count) {
    return '$count persone';
  }

  @override
  String get deleteChannel => 'Elimina canale';

  @override
  String get deleteChannelConfirm =>
      'Sei sicuro di voler eliminare questo canale?';

  @override
  String get leaveChannel => 'Lascia il canale';

  @override
  String get leaveChannelConfirm =>
      'Sei sicuro di voler lasciare questo canale?';

  @override
  String get leave => 'Lascia';

  @override
  String get changeName => 'Cambia nome';

  @override
  String get nameUpdated => 'Il tuo nome è stato aggiornato';

  @override
  String get nameHint => 'Il tuo nome o soprannome';

  @override
  String get pushToTalk => 'Tieni premuto per parlare';

  @override
  String get talking => 'Stai parlando...';

  @override
  String get muted => 'Sei in muto';

  @override
  String get emergencyActive => 'Emergenza attiva — audio al canale';

  @override
  String get notificationMode => 'Modalità notifica';

  @override
  String get walkyTalkyMode => 'Modalità Walky-Talky';

  @override
  String get notificationModeDesc => 'Ricevi notifiche quando chiuso';

  @override
  String get walkyTalkyModeDesc => 'Funziona in background';

  @override
  String get emergency => 'EMERGENZA';

  @override
  String get emergencyCancel => 'ANNULLA';

  @override
  String get emergencyAlarm => 'ALLARME EMERGENZA!';

  @override
  String get emergencyMode => 'SEI IN MODALITÀ EMERGENZA';

  @override
  String get silenceAlarm => 'Silenzia';

  @override
  String get map => 'Mappa';

  @override
  String get shareLocation => 'Condivisione posizione';

  @override
  String get goToEmergency => 'Vai all\'emergenza';

  @override
  String get noMembersInChannel => 'Nessuno nel canale';

  @override
  String get isSpeaking => 'sta parlando...';

  @override
  String get searchChannel => 'Cerca canale...';

  @override
  String get deleteAccount => 'Elimina account';

  @override
  String get deleteAccountConfirm =>
      'Il tuo account verrà eliminato permanentemente. Questa azione non può essere annullata!';

  @override
  String get enterPassword => 'Inserisci la tua password:';

  @override
  String get wrongPassword => 'Password errata o errore!';

  @override
  String get accountDeleted => 'Il tuo account è stato eliminato.';

  @override
  String get selectLanguage => 'Seleziona lingua';

  @override
  String get language => 'Lingua';

  @override
  String get foregroundServiceTitle => 'TelsiApp — Modalità Walky-Talky';

  @override
  String get foregroundServiceDesc => 'in ascolto sul canale';

  @override
  String get verifyEmail => 'Verifica la tua email';

  @override
  String get verifyEmailDesc =>
      'Un link di verifica è stato inviato al tuo indirizzo email.';

  @override
  String get resendEmail => 'Rinvia';

  @override
  String get checkEmail => 'Controlla email';

  @override
  String get code => 'Codice: ';

  @override
  String get name => 'Nome';

  @override
  String get weakPassword => 'La password deve avere almeno 6 caratteri';

  @override
  String get emailInUse => 'Questa email è già registrata';

  @override
  String get googleLogin => 'Accedi con Google';
}
