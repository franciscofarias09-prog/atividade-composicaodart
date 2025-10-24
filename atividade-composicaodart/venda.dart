import 'cliente.dart';
import 'venda_item.dart';

class Venda {
  Cliente cliente;
  List<VendaItem> itens;

  Venda({required this.cliente, List<VendaItem>? itens})
      : itens = itens ?? [];

  double get valorTotal =>
      itens.fold(0, (total, item) => total + item.preco * item.quantidade);

  @override
  String toString() {
    var lista = itens
        .map((i) =>
            '${i.produto.nome} x${i.quantidade} = R\$${(i.preco * i.quantidade).toStringAsFixed(2)}')
        .join('\n');

    return 'Cliente: ${cliente.nome}\nItens:\n$lista\nValor Total: R\$${valorTotal.toStringAsFixed(2)}';
  }
}