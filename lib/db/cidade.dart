/// Modelo de dados que representa uma cidade.
class Cidade {
  /// Identificador único da cidade.
  int? id;
  
  /// Nome da cidade.
  String nomeCidade;
  
  /// Estado/UF da cidade.
  String estado;

  /// Construtor da Cidade.
  Cidade({this.id, required this.nomeCidade, required this.estado});

  /// Converte a Cidade em Map para persistência.
  Map<String, dynamic> toMap() {
    return {'id': id, 'nomeCidade': nomeCidade, 'estado': estado};
  }

  /// Cria uma Cidade a partir de um Map.
  factory Cidade.fromMap(Map<String, dynamic> map) {
    return Cidade(
      id: map['id'],
      nomeCidade: map['nomeCidade'],
      estado: map['estado'],
    );
  }
}
