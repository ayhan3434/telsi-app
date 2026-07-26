// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appName => 'TelsiApp';

  @override
  String get tagline => 'Profesyonel Telsiz';

  @override
  String get login => 'Giriş Yap';

  @override
  String get register => 'Kayıt Ol';

  @override
  String get logout => 'Çıkış Yap';

  @override
  String get email => 'E-posta';

  @override
  String get password => 'Şifre';

  @override
  String get forgotPassword => 'Şifremi Unuttum';

  @override
  String get noAccount => 'Hesabın yok mu?';

  @override
  String get hasAccount => 'Zaten hesabın var mı?';

  @override
  String get createAccount => 'Hesap Oluştur';

  @override
  String get cancel => 'İptal';

  @override
  String get save => 'Kaydet';

  @override
  String get delete => 'Sil';

  @override
  String get confirm => 'Onayla';

  @override
  String get yes => 'Evet';

  @override
  String get no => 'Hayır';

  @override
  String get error => 'Hata';

  @override
  String get success => 'Başarılı';

  @override
  String get loading => 'Yükleniyor...';

  @override
  String get channelList => 'Kanallarım';

  @override
  String get createChannel => 'Yeni Kanal';

  @override
  String get joinChannel => 'Kanala Katıl';

  @override
  String get channelName => 'Kanal adı';

  @override
  String get create => 'Oluştur';

  @override
  String get join => 'Katıl';

  @override
  String get inviteCode => 'Davet Kodu';

  @override
  String get enterInviteCode => 'Davet kodunu gir:';

  @override
  String get invalidCode => 'Geçersiz davet kodu!';

  @override
  String get channelFull => 'Kanal dolu!';

  @override
  String get copyCode => 'Kodu Kopyala';

  @override
  String get codeCopied => 'Kod kopyalandı!';

  @override
  String get channelCreated => 'Kanal Oluşturuldu!';

  @override
  String get shareInviteCode => 'Davet kodunu arkadaşlarınla paylaş:';

  @override
  String maxMembers(int count) {
    return 'Maksimum $count kişi';
  }

  @override
  String members(int count) {
    return '$count kişi';
  }

  @override
  String get deleteChannel => 'Kanalı Sil';

  @override
  String get deleteChannelConfirm =>
      'Bu kanalı silmek istediğinizden emin misiniz?';

  @override
  String get leaveChannel => 'Kanaldan Ayrıl';

  @override
  String get leaveChannelConfirm =>
      'Bu kanaldan ayrılmak istediğinizden emin misiniz?';

  @override
  String get leave => 'Ayrıl';

  @override
  String get changeName => 'Adımı Değiştir';

  @override
  String get nameUpdated => 'Adınız güncellendi';

  @override
  String get nameHint => 'Adınız veya takma adınız';

  @override
  String get pushToTalk => 'Konuşmak için basılı tut';

  @override
  String get talking => 'Konuşuyorsunuz...';

  @override
  String get muted => 'Sessiz moddasınız';

  @override
  String get emergencyActive => 'Acil durum aktif — ses kanala gidiyor';

  @override
  String get notificationMode => 'Bildirim Modu';

  @override
  String get walkyTalkyMode => 'Telsiz Modu';

  @override
  String get notificationModeDesc => 'Kapalıyken bildirim alırsınız';

  @override
  String get walkyTalkyModeDesc => 'Arka planda çalışıyor, ses gelir';

  @override
  String get emergency => 'ACİL';

  @override
  String get emergencyCancel => 'İPTAL ET';

  @override
  String get emergencyAlarm => 'ACİL DURUM ALARMI!';

  @override
  String get emergencyMode => 'ACİL DURUM MODUNDASINİZ';

  @override
  String get silenceAlarm => 'Sesi Kapat';

  @override
  String get map => 'Harita';

  @override
  String get shareLocation => 'Konum paylaşılıyor';

  @override
  String get goToEmergency => 'Acil Konuma Git';

  @override
  String get noMembersInChannel => 'Kanalda kimse yok';

  @override
  String get isSpeaking => 'konuşuyor...';

  @override
  String get searchChannel => 'Kanal ara...';

  @override
  String get deleteAccount => 'Hesabı Sil';

  @override
  String get deleteAccountConfirm =>
      'Hesabınız kalıcı olarak silinecek. Bu işlem geri alınamaz!';

  @override
  String get enterPassword => 'Devam etmek için şifrenizi girin:';

  @override
  String get wrongPassword => 'Şifre yanlış veya hata oluştu!';

  @override
  String get accountDeleted => 'Hesabınız silindi.';

  @override
  String get selectLanguage => 'Dil Seç';

  @override
  String get language => 'Dil';

  @override
  String get foregroundServiceTitle => 'TelsiApp — Telsiz Modu';

  @override
  String get foregroundServiceDesc => 'kanalında dinliyorsunuz';

  @override
  String get verifyEmail => 'E-postanızı Doğrulayın';

  @override
  String get verifyEmailDesc =>
      'Kayıt olduğunuz e-posta adresine doğrulama bağlantısı gönderildi.';

  @override
  String get resendEmail => 'Tekrar Gönder';

  @override
  String get checkEmail => 'E-postayı Kontrol Et';

  @override
  String get code => 'Kod: ';

  @override
  String get name => 'İsim';

  @override
  String get weakPassword => 'Şifre en az 6 karakter olmalı';

  @override
  String get emailInUse => 'Bu e-posta zaten kayıtlı';

  @override
  String get googleLogin => 'Google ile Giriş Yap';
}
