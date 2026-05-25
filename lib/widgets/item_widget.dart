import 'package:flutter/material.dart';
import '../models/item_compra.dart';

class ItemWidget extends StatelessWidget {
  final ItemCompra item;
  final int convidados;
  final VoidCallback aoMudarStatus;

  const ItemWidget({
    super.key,
    required this.item,
    required this.convidados,
    required this.aoMudarStatus,
  });

  @override
  Widget build(BuildContext context) {
    final qtd = item.calcularQtd(convidados);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      child: ListTile(
        leading: Checkbox(
          value: item.foiComprado,
          activeColor: Colors.redAccent,
          onChanged: (_) => aoMudarStatus(),
        ),
        title: Text(
          item.nome,
          style: TextStyle(
            fontSize: 15,
            decoration: item.foiComprado
                ? TextDecoration.lineThrough
                : TextDecoration.none,
            color: item.foiComprado ? Colors.grey : Colors.black,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                  decoration: BoxDecoration(
                    color: Colors.red[50],
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.red[100]!),
                  ),
                  child: Text(
                    'Qtd: $qtd',
                    style: const TextStyle(fontSize: 11, color: Colors.redAccent),
                  ),
                ),
                if (item.autoQuantidade) ...[
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      'auto',
                      style: TextStyle(fontSize: 10, color: Colors.blue),
                    ),
                  ),
                ],
                const Spacer(),
                Text(
                  'R\$ ${(item.preco * qtd).toStringAsFixed(2)}',
                  style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey),
                ),
              ],
            ),
            if (item.observacao.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  item.observacao,
                  style: const TextStyle(fontSize: 11, color: Colors.orange),
                ),
              ),
          ],
        ),
      ),
    );
  }
}