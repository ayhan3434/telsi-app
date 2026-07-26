// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appName => 'TelsiApp';

  @override
  String get tagline => 'Walky-Talky Profissional';

  @override
  String get login => 'Entrar';

  @override
  String get register => 'Registrar';

  @override
  String get logout => 'Sair';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Senha';

  @override
  String get forgotPassword => 'Esqueci minha senha';

  @override
  String get noAccount => 'Não tem conta?';

  @override
  String get hasAccount => 'Já tem conta?';

  @override
  String get createAccount => 'Criar conta';

  @override
  String get cancel => 'Cancelar';

  @override
  String get save => 'Salvar';

  @override
  String get delete => 'Excluir';

  @override
  String get confirm => 'Confirmar';

  @override
  String get yes => 'Sim';

  @override
  String get no => 'Não';

  @override
  String get error => 'Erro';

  @override
  String get success => 'Sucesso';

  @override
  String get loading => 'Carregando...';

  @override
  String get channelList => 'Meus Canais';

  @override
  String get createChannel => 'Novo Canal';

  @override
  String get joinChannel => 'Entrar no Canal';

  @override
  String get channelName => 'Nome do canal';

  @override
  String get create => 'Criar';

  @override
  String get join => 'Entrar';

  @override
  String get inviteCode => 'Código de convite';

  @override
  String get enterInviteCode => 'Digite o código de convite:';

  @override
  String get invalidCode => 'Código de convite inválido!';

  @override
  String get channelFull => 'Canal cheio!';

  @override
  String get copyCode => 'Copiar código';

  @override
  String get codeCopied => 'Código copiado!';

  @override
  String get channelCreated => 'Canal criado!';

  @override
  String get shareInviteCode =>
      'Compartilhe o código de convite com seus amigos:';

  @override
  String maxMembers(int count) {
    return 'Máximo $count pessoas';
  }

  @override
  String members(int count) {
    return '$count pessoas';
  }

  @override
  String get deleteChannel => 'Excluir canal';

  @override
  String get deleteChannelConfirm =>
      'Tem certeza de que deseja excluir este canal?';

  @override
  String get leaveChannel => 'Sair do canal';

  @override
  String get leaveChannelConfirm =>
      'Tem certeza de que deseja sair deste canal?';

  @override
  String get leave => 'Sair';

  @override
  String get changeName => 'Alterar nome';

  @override
  String get nameUpdated => 'Seu nome foi atualizado';

  @override
  String get nameHint => 'Seu nome ou apelido';

  @override
  String get pushToTalk => 'Segure para falar';

  @override
  String get talking => 'Você está falando...';

  @override
  String get muted => 'Você está mudo';

  @override
  String get emergencyActive => 'Emergência ativa — áudio para o canal';

  @override
  String get notificationMode => 'Modo notificação';

  @override
  String get walkyTalkyMode => 'Modo Walky-Talky';

  @override
  String get notificationModeDesc => 'Receber notificações quando fechado';

  @override
  String get walkyTalkyModeDesc => 'Funciona em segundo plano';

  @override
  String get emergency => 'EMERGÊNCIA';

  @override
  String get emergencyCancel => 'CANCELAR';

  @override
  String get emergencyAlarm => 'ALARME DE EMERGÊNCIA!';

  @override
  String get emergencyMode => 'VOCÊ ESTÁ NO MODO EMERGÊNCIA';

  @override
  String get silenceAlarm => 'Silenciar';

  @override
  String get map => 'Mapa';

  @override
  String get shareLocation => 'Compartilhando localização';

  @override
  String get goToEmergency => 'Ir para emergência';

  @override
  String get noMembersInChannel => 'Ninguém no canal';

  @override
  String get isSpeaking => 'falando...';

  @override
  String get searchChannel => 'Pesquisar canal...';

  @override
  String get deleteAccount => 'Excluir conta';

  @override
  String get deleteAccountConfirm =>
      'Sua conta será excluída permanentemente. Esta ação não pode ser desfeita!';

  @override
  String get enterPassword => 'Digite sua senha:';

  @override
  String get wrongPassword => 'Senha incorreta ou erro!';

  @override
  String get accountDeleted => 'Sua conta foi excluída.';

  @override
  String get selectLanguage => 'Selecionar idioma';

  @override
  String get language => 'Idioma';

  @override
  String get foregroundServiceTitle => 'TelsiApp — Modo Walky-Talky';

  @override
  String get foregroundServiceDesc => 'ouvindo no canal';

  @override
  String get verifyEmail => 'Verifique seu e-mail';

  @override
  String get verifyEmailDesc =>
      'Um link de verificação foi enviado para o seu endereço de e-mail.';

  @override
  String get resendEmail => 'Reenviar';

  @override
  String get checkEmail => 'Verificar e-mail';

  @override
  String get code => 'Código: ';

  @override
  String get name => 'Nome';

  @override
  String get weakPassword => 'A senha deve ter pelo menos 6 caracteres';

  @override
  String get emailInUse => 'Este e-mail já está cadastrado';

  @override
  String get googleLogin => 'Entrar com Google';
}
