/// Modelo de dados que representa um cliente.
/// 
/// Contém informações básicas do cliente incluindo CPF, nome, idade,
/// data de nascimento e cidade de nascimento.
class Cliente {
  /// Código único do cliente (chave primária autoincrement).
  /// Pode ser null ao criar um novo cliente.
  int? codigo;

  /// CPF do cliente.
  String cpf;

  /// Nome completo do cliente.
  String nome;

  /// Idade do cliente em anos.
  int idade;

  /// Data de nascimento no formato String.
  String dataNascimento;

  /// Nome da cidade de nascimento.
  String cidadeNascimento;

  /// Construtor do Cliente.
  /// 
  /// O [codigo] é opcional (gerado automaticamente no banco).
  /// Todos os outros campos são obrigatórios.
  Cliente({
    this.codigo,
    required this.cpf,
    required this.nome,
    required this.idade,
    required this.dataNascimento,
    required this.cidadeNascimento,
  });

  /// Converte o objeto Cliente em Map para persistência.
  /// 
  /// Retorna um mapa com todas as propriedades do cliente.
  Map<String, dynamic> toMap() {
    return {
      'codigo': codigo,
      'cpf': cpf,
      'nome': nome,
      'idade': idade,
      'dataNascimento': dataNascimento,
      'cidadeNascimento': cidadeNascimento,
    };
  }

  /// Cria um Cliente a partir de um Map.
  /// 
  /// Usado ao recuperar dados do banco de dados.
  factory Cliente.fromMap(Map<String, dynamic> map) {
    return Cliente(
      codigo: map['codigo'],
      cpf: map['cpf'],
      nome: map['nome'],
      idade: map['idade'],
      dataNascimento: map['dataNascimento'],
      cidadeNascimento: map['cidadeNascimento'],
    );
  }
}
