import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';

/// Serviço para rastrear eventos e comportamento do usuário com Firebase Analytics.
/// 
/// Registra eventos importantes como login, cadastros, navegação e ações do usuário.
class AnalyticsService {
  static final FirebaseAnalytics _analytics = FirebaseAnalytics.instance;
  static final FirebaseAnalyticsObserver _observer = 
      FirebaseAnalyticsObserver(analytics: _analytics);

  /// Retorna o observer para ser usado no MaterialApp.
  static FirebaseAnalyticsObserver get observer => _observer;

  /// Registra login do usuário.
  /// 
  /// [method] pode ser 'email', 'google', etc.
  static Future<void> logLogin(String method) async {
    await _analytics.logLogin(loginMethod: method);
    if (kDebugMode) {
      print('Analytics: Login com método $method');
    }
  }

  /// Registra criação de nova conta.
  /// 
  /// [method] pode ser 'email', 'google', etc.
  static Future<void> logSignUp(String method) async {
    await _analytics.logSignUp(signUpMethod: method);
    if (kDebugMode) {
      print('Analytics: SignUp com método $method');
    }
  }

  /// Registra quando usuário visualiza uma tela.
  /// 
  /// [screenName] é o nome da tela (ex: 'lista_clientes', 'cadastro_cliente').
  static Future<void> logScreenView(String screenName) async {
    await _analytics.logScreenView(screenName: screenName);
    if (kDebugMode) {
      print('Analytics: Visualizou tela $screenName');
    }
  }

  /// Registra quando um cliente é adicionado.
  static Future<void> logClienteAdicionado() async {
    await _analytics.logEvent(
      name: 'cliente_adicionado',
      parameters: {'timestamp': DateTime.now().toIso8601String()},
    );
    if (kDebugMode) {
      print('Analytics: Cliente adicionado');
    }
  }

  /// Registra quando um cliente é editado.
  static Future<void> logClienteEditado() async {
    await _analytics.logEvent(
      name: 'cliente_editado',
      parameters: {'timestamp': DateTime.now().toIso8601String()},
    );
    if (kDebugMode) {
      print('Analytics: Cliente editado');
    }
  }

  /// Registra quando um cliente é removido.
  static Future<void> logClienteRemovido() async {
    await _analytics.logEvent(
      name: 'cliente_removido',
      parameters: {'timestamp': DateTime.now().toIso8601String()},
    );
    if (kDebugMode) {
      print('Analytics: Cliente removido');
    }
  }

  /// Registra quando uma cidade é adicionada.
  static Future<void> logCidadeAdicionada() async {
    await _analytics.logEvent(
      name: 'cidade_adicionada',
      parameters: {'timestamp': DateTime.now().toIso8601String()},
    );
  }

  /// Registra quando o modo de persistência é alternado.
  /// 
  /// [modo] pode ser 'firebase' ou 'hive'.
  static Future<void> logAlternaPersistencia(String modo) async {
    await _analytics.logEvent(
      name: 'alterna_persistencia',
      parameters: {
        'modo': modo,
        'timestamp': DateTime.now().toIso8601String(),
      },
    );
  }

  /// Registra uma busca realizada.
  /// 
  /// [termo] é o texto pesquisado.
  static Future<void> logBusca(String termo) async {
    await _analytics.logSearch(searchTerm: termo);
  }

  /// Registra evento personalizado.
  /// 
  /// [eventName] é o nome do evento.
  /// [parameters] são parâmetros adicionais opcionais.
  static Future<void> logCustomEvent(
    String eventName, {
    Map<String, Object>? parameters,
  }) async {
    await _analytics.logEvent(
      name: eventName,
      parameters: parameters,
    );
  }

  /// Define o ID do usuário atual para rastreamento.
  static Future<void> setUserId(String? userId) async {
    await _analytics.setUserId(id: userId);
  }

  /// Define uma propriedade do usuário.
  /// 
  /// Útil para segmentar usuários no Analytics.
  static Future<void> setUserProperty(String name, String? value) async {
    await _analytics.setUserProperty(name: name, value: value);
  }
}
