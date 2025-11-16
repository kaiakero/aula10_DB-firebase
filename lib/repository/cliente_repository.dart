import 'package:hive_flutter/hive_flutter.dart';
import '../model/cliente.dart';

/// Interface para operações de persistência de Cliente.
abstract class IClienteRepository {
  /// Insere um novo cliente.
  Future<void> inserir(Cliente cliente);
  
  /// Atualiza um cliente existente pelo índice.
  Future<void> atualizar(int index, Cliente cliente);
  
  /// Remove um cliente pelo índice.
  Future<void> excluir(int index);
  
  /// Busca clientes com filtro opcional por nome.
  Future<List<Cliente>> buscar({String filtro = ''});
}

/// Implementação do repositório de Cliente usando Hive.
class ClienteRepository implements IClienteRepository {
  static const String boxName = 'clientes';

  Future<Box> get _box async => await Hive.openBox(boxName);

  @override
  Future<void> inserir(Cliente cliente) async {
    final box = await _box;
    await box.add(cliente.toMap());
  }

  @override
  Future<void> atualizar(int index, Cliente cliente) async {
    final box = await _box;
    await box.putAt(index, cliente.toMap());
  }

  @override
  Future<void> excluir(int index) async {
    final box = await _box;
    await box.deleteAt(index);
  }

  @override
  Future<List<Cliente>> buscar({String filtro = ''}) async {
    final box = await _box;
    final List<Map<String, dynamic>> all = box.values
        .cast<Map<String, dynamic>>()
        .toList();

    final filtered = filtro.isEmpty
        ? all
        : all
              .where(
                (m) => (m['nome'] as String).toLowerCase().contains(
                  filtro.toLowerCase(),
                ),
              )
              .toList();

    return filtered.map((m) => Cliente.fromMap(m)).toList();
  }
}
