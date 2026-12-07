import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'detalle_evento_widget.dart' show DetalleEventoWidget;
import 'package:flutter/material.dart';

class DetalleEventoModel extends FlutterFlowModel<DetalleEventoWidget> {
  ///  Local state fields for this page.

  bool? inscrito = false;

  bool? guardando = false;

  int? edad = 0;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in DetalleEvento widget.
  List<EventosRegistroRecord>? registro;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
