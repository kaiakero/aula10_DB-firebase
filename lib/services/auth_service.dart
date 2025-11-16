import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'analytics_service.dart';

/// Serviço para gerenciar autenticação de usuários com Firebase.
/// 
/// Fornece métodos para login, registro, logout e verificação de estado.
class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  /// Stream que monitora mudanças no estado de autenticação.
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  /// Retorna o usuário atual autenticado, ou null se não estiver logado.
  User? get currentUser => _auth.currentUser;

  /// Realiza login com email e senha.
  /// 
  /// Retorna o usuário autenticado em caso de sucesso.
  /// Lança exceção em caso de erro (credenciais inválidas, etc).
  Future<User?> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      await AnalyticsService.logLogin('email');
      await AnalyticsService.setUserId(credential.user?.uid);
      return credential.user;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }

  /// Registra um novo usuário com email e senha.
  /// 
  /// Retorna o usuário criado em caso de sucesso.
  /// Lança exceção se o email já estiver em uso ou senha for fraca.
  Future<User?> registerWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      await AnalyticsService.logSignUp('email');
      await AnalyticsService.setUserId(credential.user?.uid);
      return credential.user;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }

  /// Realiza logout do usuário atual.
  Future<void> signOut() async {
    await Future.wait([
      _auth.signOut(),
      _googleSignIn.signOut(),
    ]);
  }

  /// Realiza login com Google Sign-In.
  /// 
  /// Abre o fluxo de autenticação do Google e retorna o usuário autenticado.
  /// Retorna null se o usuário cancelar o login.
  Future<User?> signInWithGoogle() async {
    try {
      // Inicia o fluxo de autenticação do Google
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      
      // Se o usuário cancelar, retorna null
      if (googleUser == null) return null;

      // Obtém os detalhes de autenticação
      final GoogleSignInAuthentication googleAuth = 
          await googleUser.authentication;

      // Cria uma credencial para o Firebase
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // Faz login no Firebase com a credencial do Google
      final userCredential = await _auth.signInWithCredential(credential);
      await AnalyticsService.logLogin('google');
      await AnalyticsService.setUserId(userCredential.user?.uid);
      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    } catch (e) {
      throw 'Erro ao fazer login com Google: $e';
    }
  }

  /// Envia email de redefinição de senha para o email fornecido.
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      throw _handleAuthException(e);
    }
  }

  /// Converte exceções do Firebase em mensagens amigáveis.
  String _handleAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'Nenhum usuário encontrado com este email.';
      case 'wrong-password':
        return 'Senha incorreta.';
      case 'email-already-in-use':
        return 'Este email já está sendo utilizado.';
      case 'weak-password':
        return 'A senha é muito fraca. Use pelo menos 6 caracteres.';
      case 'invalid-email':
        return 'Email inválido.';
      case 'user-disabled':
        return 'Este usuário foi desabilitado.';
      case 'too-many-requests':
        return 'Muitas tentativas. Tente novamente mais tarde.';
      case 'operation-not-allowed':
        return 'Operação não permitida. Verifique as configurações do Firebase.';
      default:
        return 'Erro de autenticação: ${e.message}';
    }
  }
}
