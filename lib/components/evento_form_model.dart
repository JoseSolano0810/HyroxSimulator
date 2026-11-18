import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'evento_form_widget.dart' show EventoFormWidget;
import 'package:flutter/material.dart';

class EventoFormModel extends FlutterFlowModel<EventoFormWidget> {
  ///  Local state fields for this component.

  DateTime? dia;

  DateTime? hora;

  bool? guardando = false;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for lugarInput widget.
  FocusNode? lugarInputFocusNode;
  TextEditingController? lugarInputTextController;
  String? Function(BuildContext, String?)? lugarInputTextControllerValidator;
  String? _lugarInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Escribe el lugar del evento';
    }

    return null;
  }

  DateTime? datePicked1;
  DateTime? datePicked2;
  // State field(s) for descripcionInput widget.
  FocusNode? descripcionInputFocusNode;
  TextEditingController? descripcionInputTextController;
  String? Function(BuildContext, String?)?
      descripcionInputTextControllerValidator;
  String? _descripcionInputTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Escribe la descripción del evento';
    }

    return null;
  }

  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  EventoRecord? creado;

  @override
  void initState(BuildContext context) {
    lugarInputTextControllerValidator = _lugarInputTextControllerValidator;
    descripcionInputTextControllerValidator =
        _descripcionInputTextControllerValidator;
  }

  @override
  void dispose() {
    lugarInputFocusNode?.dispose();
    lugarInputTextController?.dispose();

    descripcionInputFocusNode?.dispose();
    descripcionInputTextController?.dispose();
  }
}
