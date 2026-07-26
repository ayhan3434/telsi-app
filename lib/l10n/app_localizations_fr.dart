// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appName => 'TelsiApp';

  @override
  String get tagline => 'Talkie-Walkie Professionnel';

  @override
  String get login => 'Connexion';

  @override
  String get register => 'S\'inscrire';

  @override
  String get logout => 'Déconnexion';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Mot de passe';

  @override
  String get forgotPassword => 'Mot de passe oublié';

  @override
  String get noAccount => 'Pas de compte?';

  @override
  String get hasAccount => 'Déjà un compte?';

  @override
  String get createAccount => 'Créer un compte';

  @override
  String get cancel => 'Annuler';

  @override
  String get save => 'Enregistrer';

  @override
  String get delete => 'Supprimer';

  @override
  String get confirm => 'Confirmer';

  @override
  String get yes => 'Oui';

  @override
  String get no => 'Non';

  @override
  String get error => 'Erreur';

  @override
  String get success => 'Succès';

  @override
  String get loading => 'Chargement...';

  @override
  String get channelList => 'Mes Canaux';

  @override
  String get createChannel => 'Nouveau Canal';

  @override
  String get joinChannel => 'Rejoindre Canal';

  @override
  String get channelName => 'Nom du canal';

  @override
  String get create => 'Créer';

  @override
  String get join => 'Rejoindre';

  @override
  String get inviteCode => 'Code d\'invitation';

  @override
  String get enterInviteCode => 'Entrez le code d\'invitation:';

  @override
  String get invalidCode => 'Code d\'invitation invalide!';

  @override
  String get channelFull => 'Canal plein!';

  @override
  String get copyCode => 'Copier le code';

  @override
  String get codeCopied => 'Code copié!';

  @override
  String get channelCreated => 'Canal créé!';

  @override
  String get shareInviteCode => 'Partagez le code d\'invitation avec vos amis:';

  @override
  String maxMembers(int count) {
    return 'Maximum $count personnes';
  }

  @override
  String members(int count) {
    return '$count personnes';
  }

  @override
  String get deleteChannel => 'Supprimer le canal';

  @override
  String get deleteChannelConfirm =>
      'Êtes-vous sûr de vouloir supprimer ce canal?';

  @override
  String get leaveChannel => 'Quitter le canal';

  @override
  String get leaveChannelConfirm =>
      'Êtes-vous sûr de vouloir quitter ce canal?';

  @override
  String get leave => 'Quitter';

  @override
  String get changeName => 'Changer le nom';

  @override
  String get nameUpdated => 'Votre nom a été mis à jour';

  @override
  String get nameHint => 'Votre nom ou surnom';

  @override
  String get pushToTalk => 'Maintenir pour parler';

  @override
  String get talking => 'Vous parlez...';

  @override
  String get muted => 'Vous êtes en sourdine';

  @override
  String get emergencyActive => 'Urgence active — audio vers le canal';

  @override
  String get notificationMode => 'Mode notification';

  @override
  String get walkyTalkyMode => 'Mode Talkie-Walkie';

  @override
  String get notificationModeDesc => 'Recevoir des notifications quand fermé';

  @override
  String get walkyTalkyModeDesc => 'Fonctionne en arrière-plan';

  @override
  String get emergency => 'URGENCE';

  @override
  String get emergencyCancel => 'ANNULER';

  @override
  String get emergencyAlarm => 'ALARME D\'URGENCE!';

  @override
  String get emergencyMode => 'VOUS ÊTES EN MODE URGENCE';

  @override
  String get silenceAlarm => 'Couper le son';

  @override
  String get map => 'Carte';

  @override
  String get shareLocation => 'Partage de localisation';

  @override
  String get goToEmergency => 'Aller à l\'urgence';

  @override
  String get noMembersInChannel => 'Personne dans le canal';

  @override
  String get isSpeaking => 'parle...';

  @override
  String get searchChannel => 'Rechercher un canal...';

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String get deleteAccountConfirm =>
      'Votre compte sera définitivement supprimé. Cette action est irréversible!';

  @override
  String get enterPassword => 'Entrez votre mot de passe:';

  @override
  String get wrongPassword => 'Mot de passe incorrect ou erreur!';

  @override
  String get accountDeleted => 'Votre compte a été supprimé.';

  @override
  String get selectLanguage => 'Choisir la langue';

  @override
  String get language => 'Langue';

  @override
  String get foregroundServiceTitle => 'TelsiApp — Mode Talkie-Walkie';

  @override
  String get foregroundServiceDesc => 'écoute sur le canal';

  @override
  String get verifyEmail => 'Vérifiez votre e-mail';

  @override
  String get verifyEmailDesc =>
      'Un lien de vérification a été envoyé à votre adresse e-mail.';

  @override
  String get resendEmail => 'Renvoyer';

  @override
  String get checkEmail => 'Vérifier l\'e-mail';

  @override
  String get code => 'Code: ';

  @override
  String get name => 'Nom';

  @override
  String get weakPassword =>
      'Le mot de passe doit contenir au moins 6 caractères';

  @override
  String get emailInUse => 'Cet e-mail est déjà enregistré';

  @override
  String get googleLogin => 'Se connecter avec Google';
}
