class ItemCompra {
  final String id;
  final String nome;
  final String categoria;
  final String observacao;
  final double preco;
  final bool autoQuantidade;
  final int? qtdFixa;
  bool foiComprado;

  ItemCompra({
    required this.id,
    required this.nome,
    required this.categoria,
    this.observacao = '',
    this.preco = 0.0,
    this.autoQuantidade = false,
    this.qtdFixa,
    this.foiComprado = false,
  });

  int calcularQtd(int convidados) {
    if (!autoQuantidade || qtdFixa != null) return qtdFixa ?? 1;
    switch (categoria) {
      case 'Carnes':         return (convidados * 0.4).ceil();
      case 'Bebidas':        return (convidados * 1.5).ceil();
      case 'Acompanhamentos': return (convidados * 0.5).ceil();
      default:               return qtdFixa ?? 1;
    }
  }
}