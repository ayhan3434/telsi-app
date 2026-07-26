// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appName => 'TelsiApp';

  @override
  String get tagline => 'Professionelles Walky-Talky';

  @override
  String get login => 'Anmelden';

  @override
  String get register => 'Registrieren';

  @override
  String get logout => 'Abmelden';

  @override
  String get email => 'E-Mail';

  @override
  String get password => 'Passwort';

  @override
  String get forgotPassword => 'Passwort vergessen';

  @override
  String get noAccount => 'Kein Konto?';

  @override
  String get hasAccount => 'Bereits ein Konto?';

  @override
  String get createAccount => 'Konto erstellen';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get save => 'Speichern';

  @override
  String get delete => 'Löschen';

  @override
  String get confirm => 'Bestätigen';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nein';

  @override
  String get error => 'Fehler';

  @override
  String get success => 'Erfolg';

  @override
  String get loading => 'Laden...';

  @override
  String get channelList => 'Meine Kanäle';

  @override
  String get createChannel => 'Neuer Kanal';

  @override
  String get joinChannel => 'Kanal beitreten';

  @override
  String get channelName => 'Kanalname';

  @override
  String get create => 'Erstellen';

  @override
  String get join => 'Beitreten';

  @override
  String get inviteCode => 'Einladungscode';

  @override
  String get enterInviteCode => 'Einladungscode eingeben:';

  @override
  String get invalidCode => 'Ungültiger Einladungscode!';

  @override
  String get channelFull => 'Kanal ist voll!';

  @override
  String get copyCode => 'Code kopieren';

  @override
  String get codeCopied => 'Code kopiert!';

  @override
  String get channelCreated => 'Kanal erstellt!';

  @override
  String get shareInviteCode => 'Teile den Einladungscode mit deinen Freunden:';

  @override
  String maxMembers(int count) {
    return 'Maximal $count Personen';
  }

  @override
  String members(int count) {
    return '$count Personen';
  }

  @override
  String get deleteChannel => 'Kanal löschen';

  @override
  String get deleteChannelConfirm =>
      'Möchten Sie diesen Kanal wirklich löschen?';

  @override
  String get leaveChannel => 'Kanal verlassen';

  @override
  String get leaveChannelConfirm =>
      'Möchten Sie diesen Kanal wirklich verlassen?';

  @override
  String get leave => 'Verlassen';

  @override
  String get changeName => 'Name ändern';

  @override
  String get nameUpdated => 'Ihr Name wurde aktualisiert';

  @override
  String get nameHint => 'Ihr Name oder Spitzname';

  @override
  String get pushToTalk => 'Zum Sprechen halten';

  @override
  String get talking => 'Sie sprechen...';

  @override
  String get muted => 'Sie sind stummgeschaltet';

  @override
  String get emergencyActive => 'Notfall aktiv — Audio geht zum Kanal';

  @override
  String get notificationMode => 'Benachrichtigungsmodus';

  @override
  String get walkyTalkyMode => 'Walky-Talky-Modus';

  @override
  String get notificationModeDesc =>
      'Benachrichtigungen erhalten wenn geschlossen';

  @override
  String get walkyTalkyModeDesc => 'Läuft im Hintergrund, Audio empfangen';

  @override
  String get emergency => 'NOTFALL';

  @override
  String get emergencyCancel => 'ABBRECHEN';

  @override
  String get emergencyAlarm => 'NOTFALLALARM!';

  @override
  String get emergencyMode => 'SIE SIND IM NOTFALLMODUS';

  @override
  String get silenceAlarm => 'Stummschalten';

  @override
  String get map => 'Karte';

  @override
  String get shareLocation => 'Standort wird geteilt';

  @override
  String get goToEmergency => 'Zum Notfall';

  @override
  String get noMembersInChannel => 'Niemand im Kanal';

  @override
  String get isSpeaking => 'spricht...';

  @override
  String get searchChannel => 'Kanal suchen...';

  @override
  String get deleteAccount => 'Konto löschen';

  @override
  String get deleteAccountConfirm =>
      'Ihr Konto wird dauerhaft gelöscht. Diese Aktion kann nicht rückgängig gemacht werden!';

  @override
  String get enterPassword => 'Geben Sie Ihr Passwort ein:';

  @override
  String get wrongPassword => 'Falsches Passwort oder Fehler!';

  @override
  String get accountDeleted => 'Ihr Konto wurde gelöscht.';

  @override
  String get selectLanguage => 'Sprache wählen';

  @override
  String get language => 'Sprache';

  @override
  String get foregroundServiceTitle => 'TelsiApp — Walky-Talky-Modus';

  @override
  String get foregroundServiceDesc => 'hört auf Kanal';

  @override
  String get verifyEmail => 'E-Mail bestätigen';

  @override
  String get verifyEmailDesc =>
      'Ein Bestätigungslink wurde an Ihre E-Mail-Adresse gesendet.';

  @override
  String get resendEmail => 'Erneut senden';

  @override
  String get checkEmail => 'E-Mail prüfen';

  @override
  String get code => 'Code: ';

  @override
  String get name => 'Name';

  @override
  String get weakPassword => 'Passwort muss mindestens 6 Zeichen haben';

  @override
  String get emailInUse => 'Diese E-Mail ist bereits registriert';

  @override
  String get googleLogin => 'Mit Google anmelden';
}
