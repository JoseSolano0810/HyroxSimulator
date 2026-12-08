import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'mis_resultados_widget.dart' show MisResultadosWidget;
import 'package:flutter/material.dart';

class MisResultadosModel extends FlutterFlowModel<MisResultadosWidget> {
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

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
