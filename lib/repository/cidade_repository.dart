import 'package:hive_flutter/hive_flutter.dart';
import '../db/cidade.dart';

/// Interface para operações de persistência de Cidade.
abstract class ICidadeRepository {
  /// Insere uma nova cidade.
  Future<void> inserir(Cidade cidade);
  
  /// Atualiza uma cidade existente pelo índice.
  Future<void> atualizar(int index, Cidade cidade);
  
  /// Remove uma cidade pelo índice.
  Future<void> excluir(int index);
  
  /// Busca cidades com filtro opcional por nome ou estado.
  Future<List<Cidade>> buscar({String filtro = ''});
}

/// Implementação do repositório de Cidade usando Hive.
class CidadeRepository implements ICidadeRepository {
  static const String boxName = 'cidades';

  Future<Box> get _box async => await Hive.openBox(boxName);

  @override
  Future<void> inserir(Cidade cidade) async {
    final box = await _box;
    await box.add(cidade.toMap());
  }

  @override
  Future<void> atualizar(int index, Cidade cidade) async {
    final box = await _box;
    await box.putAt(index, cidade.toMap());
  }

  @override
  Future<void> excluir(int index) async {
    final box = await _box;
    await box.deleteAt(index);
  }

  @override
  Future<List<Cidade>> buscar({String filtro = ''}) async {
    final box = await _box;
    final all = box.values
        .map(
          (e) => Map<String, dynamic>.from(
            Map<String, dynamic>.from(e.cast<String, dynamic>()),
          ),
        )
        .toList();

    final filtered = filtro.isEmpty
        ? all
        : all
              .where(
                (m) =>
                    (m['nomeCidade'] as String).toLowerCase().contains(
                      filtro.toLowerCase(),
                    ) ||
                    (m['estado'] as String).toLowerCase().contains(
                      filtro.toLowerCase(),
                    ),
              )
              .toList();

    return filtered.map((m) => Cidade.fromMap(m)).toList();
  }
}
