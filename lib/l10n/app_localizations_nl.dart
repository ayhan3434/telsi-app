// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get appName => 'TelsiApp';

  @override
  String get tagline => 'Professionele Walky-Talky';

  @override
  String get login => 'Inloggen';

  @override
  String get register => 'Registreren';

  @override
  String get logout => 'Uitloggen';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Wachtwoord';

  @override
  String get forgotPassword => 'Wachtwoord vergeten';

  @override
  String get noAccount => 'Geen account?';

  @override
  String get hasAccount => 'Al een account?';

  @override
  String get createAccount => 'Account aanmaken';

  @override
  String get cancel => 'Annuleren';

  @override
  String get save => 'Opslaan';

  @override
  String get delete => 'Verwijderen';

  @override
  String get confirm => 'Bevestigen';

  @override
  String get yes => 'Ja';

  @override
  String get no => 'Nee';

  @override
  String get error => 'Fout';

  @override
  String get success => 'Succes';

  @override
  String get loading => 'Laden...';

  @override
  String get channelList => 'Mijn Kanalen';

  @override
  String get createChannel => 'Nieuw Kanaal';

  @override
  String get joinChannel => 'Kanaal Deelnemen';

  @override
  String get channelName => 'Kanaalnaam';

  @override
  String get create => 'Aanmaken';

  @override
  String get join => 'Deelnemen';

  @override
  String get inviteCode => 'Uitnodigingscode';

  @override
  String get enterInviteCode => 'Voer uitnodigingscode in:';

  @override
  String get invalidCode => 'Ongeldige uitnodigingscode!';

  @override
  String get channelFull => 'Kanaal is vol!';

  @override
  String get copyCode => 'Code kopiëren';

  @override
  String get codeCopied => 'Code gekopieerd!';

  @override
  String get channelCreated => 'Kanaal aangemaakt!';

  @override
  String get shareInviteCode => 'Deel de uitnodigingscode met je vrienden:';

  @override
  String maxMembers(int count) {
    return 'Maximaal $count personen';
  }

  @override
  String members(int count) {
    return '$count personen';
  }

  @override
  String get deleteChannel => 'Kanaal verwijderen';

  @override
  String get deleteChannelConfirm =>
      'Weet je zeker dat je dit kanaal wilt verwijderen?';

  @override
  String get leaveChannel => 'Kanaal verlaten';

  @override
  String get leaveChannelConfirm =>
      'Weet je zeker dat je dit kanaal wilt verlaten?';

  @override
  String get leave => 'Verlaten';

  @override
  String get changeName => 'Naam wijzigen';

  @override
  String get nameUpdated => 'Je naam is bijgewerkt';

  @override
  String get nameHint => 'Je naam of bijnaam';

  @override
  String get pushToTalk => 'Ingedrukt houden om te praten';

  @override
  String get talking => 'Je praat...';

  @override
  String get muted => 'Je bent gedempt';

  @override
  String get emergencyActive => 'Noodgeval actief — audio naar kanaal';

  @override
  String get notificationMode => 'Meldingsmodus';

  @override
  String get walkyTalkyMode => 'Walky-Talky Modus';

  @override
  String get notificationModeDesc => 'Meldingen ontvangen wanneer gesloten';

  @override
  String get walkyTalkyModeDesc => 'Werkt op achtergrond';

  @override
  String get emergency => 'NOODGEVAL';

  @override
  String get emergencyCancel => 'ANNULEREN';

  @override
  String get emergencyAlarm => 'NOODGEVALalarm!';

  @override
  String get emergencyMode => 'U BENT IN NOODGEVALMODUS';

  @override
  String get silenceAlarm => 'Dempen';

  @override
  String get map => 'Kaart';

  @override
  String get shareLocation => 'Locatie delen';

  @override
  String get goToEmergency => 'Naar noodgeval';

  @override
  String get noMembersInChannel => 'Niemand in kanaal';

  @override
  String get isSpeaking => 'praat...';

  @override
  String get searchChannel => 'Kanaal zoeken...';

  @override
  String get deleteAccount => 'Account verwijderen';

  @override
  String get deleteAccountConfirm =>
      'Je account wordt permanent verwijderd. Deze actie kan niet ongedaan worden gemaakt!';

  @override
  String get enterPassword => 'Voer je wachtwoord in:';

  @override
  String get wrongPassword => 'Onjuist wachtwoord of fout!';

  @override
  String get accountDeleted => 'Je account is verwijderd.';

  @override
  String get selectLanguage => 'Taal selecteren';

  @override
  String get language => 'Taal';

  @override
  String get foregroundServiceTitle => 'TelsiApp — Walky-Talky Modus';

  @override
  String get foregroundServiceDesc => 'luistert op kanaal';

  @override
  String get verifyEmail => 'Verifieer je e-mail';

  @override
  String get verifyEmailDesc =>
      'Er is een verificatielink naar je e-mailadres gestuurd.';

  @override
  String get resendEmail => 'Opnieuw verzenden';

  @override
  String get checkEmail => 'E-mail controleren';

  @override
  String get code => 'Code: ';

  @override
  String get name => 'Naam';

  @override
  String get weakPassword => 'Wachtwoord moet minimaal 6 tekens hebben';

  @override
  String get emailInUse => 'Dit e-mailadres is al geregistreerd';

  @override
  String get googleLogin => 'Inloggen met Google';
}
