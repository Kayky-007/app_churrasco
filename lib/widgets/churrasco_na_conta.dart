import 'package:flutter/material.dart';

class ChurrasconacontaWidget extends StatelessWidget {
  final int convidados;
  final VoidCallback aoAumentar;
  final VoidCallback aoReduzir;

  const ChurrasconacontaWidget({
    super.key,
    required this.convidados,
    required this.aoAumentar,
    required this.aoReduzir,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      color: Colors.red[50],
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '🔥 Churrasco-na-conta',
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.redAccent),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Convidados:', style: TextStyle(fontSize: 14)),
                Row(
                  children: [
                    IconButton(
                      onPressed: aoReduzir,
                      icon: const Icon(Icons.remove_circle_outline,
                          color: Colors.redAccent),
                    ),
                    Text('$convidados',
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold)),
                    IconButton(
                      onPressed: aoAumentar,
                      icon: const Icon(Icons.add_circle_outline,
                          color: Colors.redAccent),
                    ),
                  ],
                ),
              ],
            ),
            const Divider(),
            _linha('🥩 Carne total',
                '${(convidados * 0.4).toStringAsFixed(1)} kg'),
            _linha('🍺 Bebidas',
                '${(convidados * 1.5).toStringAsFixed(1)} L'),
            _linha('🌽 Acompanhamentos',
                '${(convidados * 0.5).ceil()} unidades'),
            _linha('🪵 Carvão',
                '${(convidados * 0.3).toStringAsFixed(1)} kg'),
          ],
        ),
      ),
    );
  }

  Widget _linha(String label, String valor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 13)),
          Text(valor,
              style: const TextStyle(
                  fontSize: 13, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}