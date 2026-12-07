import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'mis_pedidos_widget.dart' show MisPedidosWidget;
import 'package:flutter/material.dart';

class MisPedidosModel extends FlutterFlowModel<MisPedidosWidget> {
  ///  Local state fields for this page.

  List<PedidoRecord> pedidos = [];
  void addToPedidos(PedidoRecord item) => pedidos.add(item);
  void removeFromPedidos(PedidoRecord item) => pedidos.remove(item);
  void removeAtIndexFromPedidos(int index) => pedidos.removeAt(index);
  void insertAtIndexInPedidos(int index, PedidoRecord item) =>
      pedidos.insert(index, item);
  void updatePedidosAtIndex(int index, Function(PedidoRecord) updateFn) =>
      pedidos[index] = updateFn(pedidos[index]);

  bool? cargado = false;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
