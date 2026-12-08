import '/backend/backend.dart';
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
  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;

  @override
  void initState(BuildContext context) {
    eventoFilaModel = createModel(context, () => EventoFilaModel());
  }

  @override
  void dispose() {
    eventoFilaModel.dispose();
  }
}
