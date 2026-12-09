import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'top_resultados_widget.dart' show TopResultadosWidget;
import 'package:flutter/material.dart';

class TopResultadosModel extends FlutterFlowModel<TopResultadosWidget> {
  ///  Local state fields for this page.

  List<EventoRecord> eventos = [];
  void addToEventos(EventoRecord item) => eventos.add(item);
  void removeFromEventos(EventoRecord item) => eventos.remove(item);
  void removeAtIndexFromEventos(int index) => eventos.removeAt(index);
  void insertAtIndexInEventos(int index, EventoRecord item) =>
      eventos.insert(index, item);
  void updateEventosAtIndex(int index, Function(EventoRecord) updateFn) =>
      eventos[index] = updateFn(eventos[index]);

  bool? cargado = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in TopResultados widget.
  List<EventoRecord>? proximos;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
