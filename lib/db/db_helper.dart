import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';
import 'package:flutter/foundation.dart';

/// Helper para gerenciar o banco de dados SQLite.
/// 
/// Implementa padrão Singleton para garantir uma única instância do banco.
/// Cria as tabelas de clientes e cidades automaticamente.
class DatabaseHelper {
  /// Instância única do helper (Singleton).
  static final DatabaseHelper instance = DatabaseHelper._init();

  /// Referência ao banco de dados SQLite.
  static Database? _database;

  /// Construtor privado para Singleton.
  DatabaseHelper._init();

  /// Retorna a instância do banco, inicializando se necessário.
  Future<Database> get database async {
    // Se já inicializamos, retornamos a instância existente
    if (_database != null) return _database!;

    // Caso contrário, inicializamos o banco
    _database = await _initDB('clientes.db');
    return _database!;
  }

  Future<Database> _initDB(String fileName) async {
    String dbPath;

    if (kIsWeb) {
      dbPath = fileName;
    } else {
      Directory documentsDirectory = await getApplicationDocumentsDirectory();
      dbPath = join(documentsDirectory.path, fileName);
    }

    return await openDatabase(dbPath, version: 1, onCreate: _createDB);
  }

  // SQL de criação das tabelas
  Future _createDB(Database db, int version) async {
    // Cria a tabela 'clientes' com as colunas solicitadas
    await db.execute('''
CREATE TABLE clientes (
codigo INTEGER PRIMARY KEY AUTOINCREMENT,
cpf TEXT NOT NULL,
nome TEXT NOT NULL,
idade INTEGER NOT NULL,
dataNascimento TEXT NOT NULL,
cidadeNascimento TEXT NOT NULL
)
''');

    await db.execute('''
CREATE TABLE cidades (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  nomeCidade TEXT NOT NULL
)
''');
  }

  // Fecha o banco (quando necessário)
  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
