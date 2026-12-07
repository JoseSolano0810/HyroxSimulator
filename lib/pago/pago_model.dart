import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'pago_widget.dart' show PagoWidget;
import 'package:flutter/material.dart';

class PagoModel extends FlutterFlowModel<PagoWidget> {
  ///  Local state fields for this page.

  int? cantidad = 1;

  String? metodo = 'Tarjeta';

  bool? procesando = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (PayPalGetToken)] action in Button widget.
  ApiCallResponse? apiResultwx1;
  // Stores action output result for [Backend Call - API (PayPalCreateOrder)] action in Button widget.
  ApiCallResponse? apiResultwdi;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
