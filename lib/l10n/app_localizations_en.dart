// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'TelsiApp';

  @override
  String get tagline => 'Professional Walky-Talky';

  @override
  String get login => 'Login';

  @override
  String get register => 'Register';

  @override
  String get logout => 'Logout';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get forgotPassword => 'Forgot Password';

  @override
  String get noAccount => 'Don\'t have an account?';

  @override
  String get hasAccount => 'Already have an account?';

  @override
  String get createAccount => 'Create Account';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get confirm => 'Confirm';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get error => 'Error';

  @override
  String get success => 'Success';

  @override
  String get loading => 'Loading...';

  @override
  String get channelList => 'My Channels';

  @override
  String get createChannel => 'New Channel';

  @override
  String get joinChannel => 'Join Channel';

  @override
  String get channelName => 'Channel name';

  @override
  String get create => 'Create';

  @override
  String get join => 'Join';

  @override
  String get inviteCode => 'Invite Code';

  @override
  String get enterInviteCode => 'Enter invite code:';

  @override
  String get invalidCode => 'Invalid invite code!';

  @override
  String get channelFull => 'Channel is full!';

  @override
  String get copyCode => 'Copy Code';

  @override
  String get codeCopied => 'Code copied!';

  @override
  String get channelCreated => 'Channel Created!';

  @override
  String get shareInviteCode => 'Share the invite code with your friends:';

  @override
  String maxMembers(int count) {
    return 'Maximum $count people';
  }

  @override
  String members(int count) {
    return '$count people';
  }

  @override
  String get deleteChannel => 'Delete Channel';

  @override
  String get deleteChannelConfirm =>
      'Are you sure you want to delete this channel?';

  @override
  String get leaveChannel => 'Leave Channel';

  @override
  String get leaveChannelConfirm =>
      'Are you sure you want to leave this channel?';

  @override
  String get leave => 'Leave';

  @override
  String get changeName => 'Change Name';

  @override
  String get nameUpdated => 'Your name has been updated';

  @override
  String get nameHint => 'Your name or nickname';

  @override
  String get pushToTalk => 'Hold to talk';

  @override
  String get talking => 'You are talking...';

  @override
  String get muted => 'You are muted';

  @override
  String get emergencyActive => 'Emergency active — audio going to channel';

  @override
  String get notificationMode => 'Notification Mode';

  @override
  String get walkyTalkyMode => 'Walky-Talky Mode';

  @override
  String get notificationModeDesc => 'Get notifications when closed';

  @override
  String get walkyTalkyModeDesc => 'Runs in background, receive audio';

  @override
  String get emergency => 'SOS';

  @override
  String get emergencyCancel => 'CANCEL';

  @override
  String get emergencyAlarm => 'EMERGENCY ALARM!';

  @override
  String get emergencyMode => 'YOU ARE IN EMERGENCY MODE';

  @override
  String get silenceAlarm => 'Silence';

  @override
  String get map => 'Map';

  @override
  String get shareLocation => 'Sharing location';

  @override
  String get goToEmergency => 'Go to Emergency';

  @override
  String get noMembersInChannel => 'No one in channel';

  @override
  String get isSpeaking => 'speaking...';

  @override
  String get searchChannel => 'Search channel...';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get deleteAccountConfirm =>
      'Your account will be permanently deleted. This action cannot be undone!';

  @override
  String get enterPassword => 'Enter your password to continue:';

  @override
  String get wrongPassword => 'Wrong password or error occurred!';

  @override
  String get accountDeleted => 'Your account has been deleted.';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String get language => 'Language';

  @override
  String get foregroundServiceTitle => 'TelsiApp — Walky-Talky Mode';

  @override
  String get foregroundServiceDesc => 'listening on channel';

  @override
  String get verifyEmail => 'Verify Your Email';

  @override
  String get verifyEmailDesc =>
      'A verification link has been sent to your email address.';

  @override
  String get resendEmail => 'Resend';

  @override
  String get checkEmail => 'Check Email';

  @override
  String get code => 'Code: ';

  @override
  String get name => 'Name';

  @override
  String get weakPassword => 'Password must be at least 6 characters';

  @override
  String get emailInUse => 'This email is already registered';

  @override
  String get googleLogin => 'Sign in with Google';
}
