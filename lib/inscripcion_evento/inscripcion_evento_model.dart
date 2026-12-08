import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'inscripcion_evento_widget.dart' show InscripcionEventoWidget;
import 'package:flutter/material.dart';

class InscripcionEventoModel extends FlutterFlowModel<InscripcionEventoWidget> {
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

  // State field(s) for Categoria widget.
  String? categoriaValue;
  FormFieldController<String>? categoriaValueController;
  // State field(s) for nombreatleta widget.
  FocusNode? nombreatletaFocusNode;
  TextEditingController? nombreatletaTextController;
  String? Function(BuildContext, String?)? nombreatletaTextControllerValidator;
  // State field(s) for parejaInput widget.
  FocusNode? parejaInputFocusNode;
  TextEditingController? parejaInputTextController;
  String? Function(BuildContext, String?)? parejaInputTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nombreatletaFocusNode?.dispose();
    nombreatletaTextController?.dispose();

    parejaInputFocusNode?.dispose();
    parejaInputTextController?.dispose();
  }
}
