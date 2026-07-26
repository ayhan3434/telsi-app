import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('nl'),
    Locale('pt'),
    Locale('tr')
  ];

  /// No description provided for @appName.
  ///
  /// In tr, this message translates to:
  /// **'TelsiApp'**
  String get appName;

  /// No description provided for @tagline.
  ///
  /// In tr, this message translates to:
  /// **'Profesyonel Telsiz'**
  String get tagline;

  /// No description provided for @login.
  ///
  /// In tr, this message translates to:
  /// **'Giriş Yap'**
  String get login;

  /// No description provided for @register.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt Ol'**
  String get register;

  /// No description provided for @logout.
  ///
  /// In tr, this message translates to:
  /// **'Çıkış Yap'**
  String get logout;

  /// No description provided for @email.
  ///
  /// In tr, this message translates to:
  /// **'E-posta'**
  String get email;

  /// No description provided for @password.
  ///
  /// In tr, this message translates to:
  /// **'Şifre'**
  String get password;

  /// No description provided for @forgotPassword.
  ///
  /// In tr, this message translates to:
  /// **'Şifremi Unuttum'**
  String get forgotPassword;

  /// No description provided for @noAccount.
  ///
  /// In tr, this message translates to:
  /// **'Hesabın yok mu?'**
  String get noAccount;

  /// No description provided for @hasAccount.
  ///
  /// In tr, this message translates to:
  /// **'Zaten hesabın var mı?'**
  String get hasAccount;

  /// No description provided for @createAccount.
  ///
  /// In tr, this message translates to:
  /// **'Hesap Oluştur'**
  String get createAccount;

  /// No description provided for @cancel.
  ///
  /// In tr, this message translates to:
  /// **'İptal'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In tr, this message translates to:
  /// **'Kaydet'**
  String get save;

  /// No description provided for @delete.
  ///
  /// In tr, this message translates to:
  /// **'Sil'**
  String get delete;

  /// No description provided for @confirm.
  ///
  /// In tr, this message translates to:
  /// **'Onayla'**
  String get confirm;

  /// No description provided for @yes.
  ///
  /// In tr, this message translates to:
  /// **'Evet'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In tr, this message translates to:
  /// **'Hayır'**
  String get no;

  /// No description provided for @error.
  ///
  /// In tr, this message translates to:
  /// **'Hata'**
  String get error;

  /// No description provided for @success.
  ///
  /// In tr, this message translates to:
  /// **'Başarılı'**
  String get success;

  /// No description provided for @loading.
  ///
  /// In tr, this message translates to:
  /// **'Yükleniyor...'**
  String get loading;

  /// No description provided for @channelList.
  ///
  /// In tr, this message translates to:
  /// **'Kanallarım'**
  String get channelList;

  /// No description provided for @createChannel.
  ///
  /// In tr, this message translates to:
  /// **'Yeni Kanal'**
  String get createChannel;

  /// No description provided for @joinChannel.
  ///
  /// In tr, this message translates to:
  /// **'Kanala Katıl'**
  String get joinChannel;

  /// No description provided for @channelName.
  ///
  /// In tr, this message translates to:
  /// **'Kanal adı'**
  String get channelName;

  /// No description provided for @create.
  ///
  /// In tr, this message translates to:
  /// **'Oluştur'**
  String get create;

  /// No description provided for @join.
  ///
  /// In tr, this message translates to:
  /// **'Katıl'**
  String get join;

  /// No description provided for @inviteCode.
  ///
  /// In tr, this message translates to:
  /// **'Davet Kodu'**
  String get inviteCode;

  /// No description provided for @enterInviteCode.
  ///
  /// In tr, this message translates to:
  /// **'Davet kodunu gir:'**
  String get enterInviteCode;

  /// No description provided for @invalidCode.
  ///
  /// In tr, this message translates to:
  /// **'Geçersiz davet kodu!'**
  String get invalidCode;

  /// No description provided for @channelFull.
  ///
  /// In tr, this message translates to:
  /// **'Kanal dolu!'**
  String get channelFull;

  /// No description provided for @copyCode.
  ///
  /// In tr, this message translates to:
  /// **'Kodu Kopyala'**
  String get copyCode;

  /// No description provided for @codeCopied.
  ///
  /// In tr, this message translates to:
  /// **'Kod kopyalandı!'**
  String get codeCopied;

  /// No description provided for @channelCreated.
  ///
  /// In tr, this message translates to:
  /// **'Kanal Oluşturuldu!'**
  String get channelCreated;

  /// No description provided for @shareInviteCode.
  ///
  /// In tr, this message translates to:
  /// **'Davet kodunu arkadaşlarınla paylaş:'**
  String get shareInviteCode;

  /// No description provided for @maxMembers.
  ///
  /// In tr, this message translates to:
  /// **'Maksimum {count} kişi'**
  String maxMembers(int count);

  /// No description provided for @members.
  ///
  /// In tr, this message translates to:
  /// **'{count} kişi'**
  String members(int count);

  /// No description provided for @deleteChannel.
  ///
  /// In tr, this message translates to:
  /// **'Kanalı Sil'**
  String get deleteChannel;

  /// No description provided for @deleteChannelConfirm.
  ///
  /// In tr, this message translates to:
  /// **'Bu kanalı silmek istediğinizden emin misiniz?'**
  String get deleteChannelConfirm;

  /// No description provided for @leaveChannel.
  ///
  /// In tr, this message translates to:
  /// **'Kanaldan Ayrıl'**
  String get leaveChannel;

  /// No description provided for @leaveChannelConfirm.
  ///
  /// In tr, this message translates to:
  /// **'Bu kanaldan ayrılmak istediğinizden emin misiniz?'**
  String get leaveChannelConfirm;

  /// No description provided for @leave.
  ///
  /// In tr, this message translates to:
  /// **'Ayrıl'**
  String get leave;

  /// No description provided for @changeName.
  ///
  /// In tr, this message translates to:
  /// **'Adımı Değiştir'**
  String get changeName;

  /// No description provided for @nameUpdated.
  ///
  /// In tr, this message translates to:
  /// **'Adınız güncellendi'**
  String get nameUpdated;

  /// No description provided for @nameHint.
  ///
  /// In tr, this message translates to:
  /// **'Adınız veya takma adınız'**
  String get nameHint;

  /// No description provided for @pushToTalk.
  ///
  /// In tr, this message translates to:
  /// **'Konuşmak için basılı tut'**
  String get pushToTalk;

  /// No description provided for @talking.
  ///
  /// In tr, this message translates to:
  /// **'Konuşuyorsunuz...'**
  String get talking;

  /// No description provided for @muted.
  ///
  /// In tr, this message translates to:
  /// **'Sessiz moddasınız'**
  String get muted;

  /// No description provided for @emergencyActive.
  ///
  /// In tr, this message translates to:
  /// **'Acil durum aktif — ses kanala gidiyor'**
  String get emergencyActive;

  /// No description provided for @notificationMode.
  ///
  /// In tr, this message translates to:
  /// **'Bildirim Modu'**
  String get notificationMode;

  /// No description provided for @walkyTalkyMode.
  ///
  /// In tr, this message translates to:
  /// **'Telsiz Modu'**
  String get walkyTalkyMode;

  /// No description provided for @notificationModeDesc.
  ///
  /// In tr, this message translates to:
  /// **'Kapalıyken bildirim alırsınız'**
  String get notificationModeDesc;

  /// No description provided for @walkyTalkyModeDesc.
  ///
  /// In tr, this message translates to:
  /// **'Arka planda çalışıyor, ses gelir'**
  String get walkyTalkyModeDesc;

  /// No description provided for @emergency.
  ///
  /// In tr, this message translates to:
  /// **'ACİL'**
  String get emergency;

  /// No description provided for @emergencyCancel.
  ///
  /// In tr, this message translates to:
  /// **'İPTAL ET'**
  String get emergencyCancel;

  /// No description provided for @emergencyAlarm.
  ///
  /// In tr, this message translates to:
  /// **'ACİL DURUM ALARMI!'**
  String get emergencyAlarm;

  /// No description provided for @emergencyMode.
  ///
  /// In tr, this message translates to:
  /// **'ACİL DURUM MODUNDASINİZ'**
  String get emergencyMode;

  /// No description provided for @silenceAlarm.
  ///
  /// In tr, this message translates to:
  /// **'Sesi Kapat'**
  String get silenceAlarm;

  /// No description provided for @map.
  ///
  /// In tr, this message translates to:
  /// **'Harita'**
  String get map;

  /// No description provided for @shareLocation.
  ///
  /// In tr, this message translates to:
  /// **'Konum paylaşılıyor'**
  String get shareLocation;

  /// No description provided for @goToEmergency.
  ///
  /// In tr, this message translates to:
  /// **'Acil Konuma Git'**
  String get goToEmergency;

  /// No description provided for @noMembersInChannel.
  ///
  /// In tr, this message translates to:
  /// **'Kanalda kimse yok'**
  String get noMembersInChannel;

  /// No description provided for @isSpeaking.
  ///
  /// In tr, this message translates to:
  /// **'konuşuyor...'**
  String get isSpeaking;

  /// No description provided for @searchChannel.
  ///
  /// In tr, this message translates to:
  /// **'Kanal ara...'**
  String get searchChannel;

  /// No description provided for @deleteAccount.
  ///
  /// In tr, this message translates to:
  /// **'Hesabı Sil'**
  String get deleteAccount;

  /// No description provided for @deleteAccountConfirm.
  ///
  /// In tr, this message translates to:
  /// **'Hesabınız kalıcı olarak silinecek. Bu işlem geri alınamaz!'**
  String get deleteAccountConfirm;

  /// No description provided for @enterPassword.
  ///
  /// In tr, this message translates to:
  /// **'Devam etmek için şifrenizi girin:'**
  String get enterPassword;

  /// No description provided for @wrongPassword.
  ///
  /// In tr, this message translates to:
  /// **'Şifre yanlış veya hata oluştu!'**
  String get wrongPassword;

  /// No description provided for @accountDeleted.
  ///
  /// In tr, this message translates to:
  /// **'Hesabınız silindi.'**
  String get accountDeleted;

  /// No description provided for @selectLanguage.
  ///
  /// In tr, this message translates to:
  /// **'Dil Seç'**
  String get selectLanguage;

  /// No description provided for @language.
  ///
  /// In tr, this message translates to:
  /// **'Dil'**
  String get language;

  /// No description provided for @foregroundServiceTitle.
  ///
  /// In tr, this message translates to:
  /// **'TelsiApp — Telsiz Modu'**
  String get foregroundServiceTitle;

  /// No description provided for @foregroundServiceDesc.
  ///
  /// In tr, this message translates to:
  /// **'kanalında dinliyorsunuz'**
  String get foregroundServiceDesc;

  /// No description provided for @verifyEmail.
  ///
  /// In tr, this message translates to:
  /// **'E-postanızı Doğrulayın'**
  String get verifyEmail;

  /// No description provided for @verifyEmailDesc.
  ///
  /// In tr, this message translates to:
  /// **'Kayıt olduğunuz e-posta adresine doğrulama bağlantısı gönderildi.'**
  String get verifyEmailDesc;

  /// No description provided for @resendEmail.
  ///
  /// In tr, this message translates to:
  /// **'Tekrar Gönder'**
  String get resendEmail;

  /// No description provided for @checkEmail.
  ///
  /// In tr, this message translates to:
  /// **'E-postayı Kontrol Et'**
  String get checkEmail;

  /// No description provided for @code.
  ///
  /// In tr, this message translates to:
  /// **'Kod: '**
  String get code;

  /// No description provided for @name.
  ///
  /// In tr, this message translates to:
  /// **'İsim'**
  String get name;

  /// No description provided for @weakPassword.
  ///
  /// In tr, this message translates to:
  /// **'Şifre en az 6 karakter olmalı'**
  String get weakPassword;

  /// No description provided for @emailInUse.
  ///
  /// In tr, this message translates to:
  /// **'Bu e-posta zaten kayıtlı'**
  String get emailInUse;

  /// No description provided for @googleLogin.
  ///
  /// In tr, this message translates to:
  /// **'Google ile Giriş Yap'**
  String get googleLogin;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
        'de',
        'en',
        'es',
        'fr',
        'it',
        'nl',
        'pt',
        'tr'
      ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'nl':
      return AppLocalizationsNl();
    case 'pt':
      return AppLocalizationsPt();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
