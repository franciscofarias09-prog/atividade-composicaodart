import 'cliente.dart';
import 'produto.dart';
import 'venda_item.dart';
import 'venda.dart';

void main() {
  var cliente = Cliente(nome: 'Francisco', cpf: 12345678901);

  var prod1 = Produto(codigo: 1, nome: 'Teclado', preco: 150.0, desconto: 10);
  var prod2 = Produto(codigo: 2, nome: 'Mouse', preco: 100.0);

  var item1 = VendaItem(produto: prod1, quantidade: 2);
  var item2 = VendaItem(produto: prod2);

  var venda = Venda(cliente: cliente, itens: [item1, item2]);

  print(venda);
}