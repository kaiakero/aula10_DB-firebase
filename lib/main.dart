/// Aplicativo de cadastro de clientes e cidades com persistência em Hive e Firebase.
/// 
/// Permite gerenciar clientes e cidades usando padrão MVVM com Provider.
/// Suporta dois modos de persistência: Hive (local) e Firebase (nuvem).
import 'package:exdb/view/lista_cliente.dart';
import 'package:exdb/view/login_page.dart';
import 'package:exdb/viewmodel/cidade_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodel/cliente_viewmodel.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'services/auth_service.dart';
import 'services/analytics_service.dart';

/// Ponto de entrada da aplicação.
/// Inicializa Hive, Firebase e os ViewModels com Provider.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  await Hive.openBox('clientes');
  await Hive.openBox('cidades');

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) {
            final vm = ClienteViewModel();
            vm.init();
            return vm;
          },
        ),
        ChangeNotifierProvider(
          create: (_) {
            final vm = CidadeViewModel();
            vm.init();
            return vm;
          },
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cadastro de Clientes (MVVM + Firebase)',
      theme: ThemeData(primarySwatch: Colors.blue),
      navigatorObservers: [AnalyticsService.observer],
      home: const AuthWrapper(),
    );
  }
}

/// Widget que verifica o estado de autenticação do usuário.
/// 
/// Exibe a tela de login se não estiver autenticado,
/// ou a lista de clientes se estiver autenticado.
class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();
    
    return StreamBuilder<User?>(
      stream: authService.authStateChanges,
      builder: (context, snapshot) {
        // Aguardando conexão
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        // Usuário autenticado
        if (snapshot.hasData) {
          return const ListaClientesPage();
        }

        // Usuário não autenticado
        return const LoginPage();
      },
    );
  }
}
