import '/backend/backend.dart';
import '/components/estado_vacio_widget.dart';
import '/components/evento_fila_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'inicio_widget.dart' show InicioWidget;
import 'package:flutter/material.dart';

class InicioModel extends FlutterFlowModel<InicioWidget> {
  ///  Local state fields for this page.

  EventoRecord? proximo;

  bool? cargado = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in Inicio widget.
  UsersRecord? perfil;
  // Stores action output result for [Firestore Query - Query a collection] action in Inicio widget.
  EventoRecord? siguiente;
  // Model for EventoFila.
  late EventoFilaModel eventoFilaModel;
  // Model for EstadoVacio.
  late EstadoVacioModel estadoVacioModel;

  @override
  void initState(BuildContext context) {
    eventoFilaModel = createModel(context, () => EventoFilaModel());
    estadoVacioModel = createModel(context, () => EstadoVacioModel());
  }

  @override
  void dispose() {
    eventoFilaModel.dispose();
    estadoVacioModel.dispose();
  }
}
