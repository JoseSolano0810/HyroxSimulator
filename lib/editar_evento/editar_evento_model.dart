import '/components/evento_form_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'editar_evento_widget.dart' show EditarEventoWidget;
import 'package:flutter/material.dart';

class EditarEventoModel extends FlutterFlowModel<EditarEventoWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for EventoForm.
  late EventoFormModel eventoFormModel;

  @override
  void initState(BuildContext context) {
    eventoFormModel = createModel(context, () => EventoFormModel());
  }

  @override
  void dispose() {
    eventoFormModel.dispose();
  }
}
