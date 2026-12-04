
class HistoriaAnimal {
  int id;
  String nome;
  String adotado;
  String historia;
  String urlImage;
  String cidade;

  HistoriaAnimal({
    required this.id,
    required this.nome,
    required this.adotado,
    required this.historia,
    required this.urlImage,
    required this.cidade,
  });

  HistoriaAnimal.fromJson(Map<String, dynamic> json)
      : id = json['id'],
        nome = json['nome'],
        adotado = json['adotado'].toString(),
        historia = json['historia'],
        urlImage = json['urlImage'],
        cidade = json['cidade'] ?? '';
}
