import '/backend/backend.dart';
import '/components/evento_form_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'admin_eventos_widget.dart' show AdminEventosWidget;
import 'package:flutter/material.dart';

class AdminEventosModel extends FlutterFlowModel<AdminEventosWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for eventosTabs widget.
  TabController? eventosTabsController;
  int get eventosTabsCurrentIndex =>
      eventosTabsController != null ? eventosTabsController!.index : 0;
  int get eventosTabsPreviousIndex =>
      eventosTabsController != null ? eventosTabsController!.previousIndex : 0;

  // Model for EventoForm.
  late EventoFormModel eventoFormModel;
  // State field(s) for eventoSelector widget.
  DocumentReference? eventoSelectorValue;
  FormFieldController<DocumentReference>? eventoSelectorValueController;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  EventoRecord? eventoElegido;

  @override
  void initState(BuildContext context) {
    eventoFormModel = createModel(context, () => EventoFormModel());
  }

  @override
  void dispose() {
    eventosTabsController?.dispose();
    eventoFormModel.dispose();
  }
}
