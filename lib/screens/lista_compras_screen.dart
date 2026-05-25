import 'package:flutter/material.dart';
import '../models/item_compra.dart';
import '../widgets/item_widget.dart';
import '../widgets/churrasco_na_conta.dart';

class ListaComprasScreen extends StatefulWidget {
  const ListaComprasScreen({super.key});

  @override
  State<ListaComprasScreen> createState() => _ListaComprasScreenState();
}

class _ListaComprasScreenState extends State<ListaComprasScreen> {
  int _convidados = 5;

  final List<String> _categorias = [
    'Carnes',
    'Bebidas',
    'Acompanhamentos',
    'Outros',
  ];

  String _categoriaSelecionada = 'Carnes';

  final List<ItemCompra> _meusItens = [
    ItemCompra(id: '1', nome: 'Picanha',     categoria: 'Carnes',          preco: 89.90, autoQuantidade: true),
    ItemCompra(id: '2', nome: 'Linguiça',    categoria: 'Carnes',          preco: 24.90, autoQuantidade: true),
    ItemCompra(id: '3', nome: 'Pão de Alho', categoria: 'Acompanhamentos', preco: 12.00, autoQuantidade: true),
    ItemCompra(id: '4', nome: 'Cerveja',     categoria: 'Bebidas',         preco: 39.90, autoQuantidade: true, observacao: 'bem gelada'),
    ItemCompra(id: '5', nome: 'Saco de Carvão', categoria: 'Outros',       preco: 28.00, qtdFixa: 1),
  ];

  final _nomeController  = TextEditingController();
  final _qtdController   = TextEditingController();
  final _obsController   = TextEditingController();
  final _precoController = TextEditingController();

  List<ItemCompra> _itensDaCategoria(String categoria) {
    final lista = _meusItens.where((i) => i.categoria == categoria).toList();
    lista.sort((a, b) => a.foiComprado == b.foiComprado ? 0 : (a.foiComprado ? 1 : -1));
    return lista;
  }

  double get _totalLista => _meusItens.fold(
      0.0, (s, i) => s + i.preco * i.calcularQtd(_convidados));

  double get _totalCarrinho => _meusItens
      .where((i) => i.foiComprado)
      .fold(0.0, (s, i) => s + i.preco * i.calcularQtd(_convidados));

  void _removerItem(String id) {
    setState(() => _meusItens.removeWhere((i) => i.id == id));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Item removido do churrasco!'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _adicionarNovoItem() {
    final nome  = _nomeController.text.trim();
    final qtd   = int.tryParse(_qtdController.text) ?? 1;
    final obs   = _obsController.text.trim();
    final preco = double.tryParse(_precoController.text.replaceAll(',', '.')) ?? 0.0;
    final auto  = _categoriaSelecionada != 'Outros';

    if (nome.isEmpty) return;

    setState(() {
      _meusItens.add(ItemCompra(
        id: DateTime.now().toString(),
        nome: nome,
        categoria: _categoriaSelecionada,
        observacao: obs,
        preco: preco,
        autoQuantidade: auto,
        qtdFixa: auto ? null : qtd,
      ));
    });

    _nomeController.clear();
    _qtdController.clear();
    _obsController.clear();
    _precoController.clear();
    Navigator.of(context).pop();
  }

  void _abrirFormulario() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(
          left: 20, right: 20, top: 20,
          bottom: MediaQuery.of(ctx).viewInsets.bottom + 20,
        ),
        child: StatefulBuilder(
          builder: (context, setModal) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Novo Item',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 14),
              TextField(
                  controller: _nomeController,
                  decoration: const InputDecoration(labelText: 'Nome do item')),
              TextField(
                  controller: _qtdController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                      labelText: 'Quantidade (fixo, se categoria "Outros")')),
              TextField(
                  controller: _precoController,
                  keyboardType:
                      const TextInputType.numberWithOptions(decimal: true),
                  decoration:
                      const InputDecoration(labelText: 'Preço unitário (R\$)')),
              TextField(
                  controller: _obsController,
                  decoration: const InputDecoration(
                      labelText: 'Observação (opcional)')),
              const SizedBox(height: 12),
              const Text('Categoria:',
                  style: TextStyle(fontSize: 13, color: Colors.grey)),
              const SizedBox(height: 6),
              Wrap(
                spacing: 8,
                children: _categorias.map((cat) {
                  final sel = cat == _categoriaSelecionada;
                  return ChoiceChip(
                    label: Text(cat),
                    selected: sel,
                    selectedColor: Colors.redAccent,
                    labelStyle:
                        TextStyle(color: sel ? Colors.white : Colors.black),
                    onSelected: (_) => setModal(
                        () => setState(() => _categoriaSelecionada = cat)),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _adicionarNovoItem,
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent),
                  child: const Text('Adicionar ao Churrasco',
                      style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final comprados = _meusItens.where((i) => i.foiComprado).length;

    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.redAccent,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('🍖 Lista do Churrasco',
                style: TextStyle(color: Colors.white, fontSize: 18)),
            Text('$comprados de ${_meusItens.length} itens comprados',
                style: const TextStyle(color: Colors.white70, fontSize: 12)),
          ],
        ),
      ),
      body: ListView(
        children: [
           ChurrasconacontaWidget(
            convidados: _convidados,
            aoAumentar: () => setState(() => _convidados++),
            aoReduzir: () =>
                setState(() { if (_convidados > 1) _convidados--; }),
          ),

          // Resumo financeiro
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            color: Colors.green[50],
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('💰 Total da lista',
                          style: TextStyle(fontSize: 12, color: Colors.grey)),
                      Text('R\$ ${_totalLista.toStringAsFixed(2)}',
                          style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.green)),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text('✅ Já no carrinho',
                          style: TextStyle(fontSize: 12, color: Colors.grey)),
                      Text('R\$ ${_totalCarrinho.toStringAsFixed(2)}',
                          style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.teal)),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Lista por categoria
          ..._categorias.map((cat) {
            final itens = _itensDaCategoria(cat);
            if (itens.isEmpty) return const SizedBox.shrink();
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 14, 14, 4),
                  child: Text(cat.toUpperCase(),
                      style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                          letterSpacing: 1.2)),
                ),
                ...itens.map((item) => Dismissible(
                      key: ValueKey(item.id),
                      direction: DismissDirection.endToStart,
                      background: Container(
                        color: Colors.red,
                        alignment: Alignment.centerRight,
                        padding: const EdgeInsets.only(right: 20),
                        margin: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        child: const Icon(Icons.delete,
                            color: Colors.white, size: 28),
                      ),
                      onDismissed: (_) => _removerItem(item.id),
                      child: ItemWidget(
                        item: item,
                        convidados: _convidados,
                        aoMudarStatus: () =>
                            setState(() => item.foiComprado = !item.foiComprado),
                      ),
                    )),
              ],
            );
          }),

          const SizedBox(height: 80),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _abrirFormulario,
        backgroundColor: Colors.redAccent,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}