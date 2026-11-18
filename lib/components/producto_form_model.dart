import '/flutter_flow/flutter_flow_util.dart';
import 'producto_form_widget.dart' show ProductoFormWidget;
import 'package:flutter/material.dart';

class ProductoFormModel extends FlutterFlowModel<ProductoFormWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for txtNombreProducto widget.
  FocusNode? txtNombreProductoFocusNode;
  TextEditingController? txtNombreProductoTextController;
  String? Function(BuildContext, String?)?
      txtNombreProductoTextControllerValidator;
  // State field(s) for txtDescripcionProducto widget.
  FocusNode? txtDescripcionProductoFocusNode;
  TextEditingController? txtDescripcionProductoTextController;
  String? Function(BuildContext, String?)?
      txtDescripcionProductoTextControllerValidator;
  // State field(s) for txtPrecioProducto widget.
  FocusNode? txtPrecioProductoFocusNode;
  TextEditingController? txtPrecioProductoTextController;
  String? Function(BuildContext, String?)?
      txtPrecioProductoTextControllerValidator;
  // State field(s) for txtImagenProducto widget.
  FocusNode? txtImagenProductoFocusNode;
  TextEditingController? txtImagenProductoTextController;
  String? Function(BuildContext, String?)?
      txtImagenProductoTextControllerValidator;
  // State field(s) for switchDisponible widget.
  bool? switchDisponibleValue;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    txtNombreProductoFocusNode?.dispose();
    txtNombreProductoTextController?.dispose();

    txtDescripcionProductoFocusNode?.dispose();
    txtDescripcionProductoTextController?.dispose();

    txtPrecioProductoFocusNode?.dispose();
    txtPrecioProductoTextController?.dispose();

    txtImagenProductoFocusNode?.dispose();
    txtImagenProductoTextController?.dispose();
  }
}
