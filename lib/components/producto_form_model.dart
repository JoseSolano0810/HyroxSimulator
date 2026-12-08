import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'producto_form_widget.dart' show ProductoFormWidget;
import 'package:flutter/material.dart';

class ProductoFormModel extends FlutterFlowModel<ProductoFormWidget> {
  ///  Local state fields for this component.

  String? imagenUrl;

  ///  State fields for stateful widgets in this component.

  // State field(s) for txtNombreProducto widget.
  FocusNode? txtNombreProductoFocusNode;
  TextEditingController? txtNombreProductoTextController;
  String? Function(BuildContext, String?)?
      txtNombreProductoTextControllerValidator;
  // State field(s) for txtPrecioProducto widget.
  FocusNode? txtPrecioProductoFocusNode;
  TextEditingController? txtPrecioProductoTextController;
  String? Function(BuildContext, String?)?
      txtPrecioProductoTextControllerValidator;
  // State field(s) for txtDescripcionProducto widget.
  FocusNode? txtDescripcionProductoFocusNode;
  TextEditingController? txtDescripcionProductoTextController;
  String? Function(BuildContext, String?)?
      txtDescripcionProductoTextControllerValidator;
  bool isDataUploading_archivoSubido = false;
  FFUploadedFile uploadedLocalFile_archivoSubido =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Backend Call - API (SubirImagen)] action in Subirimagen widget.
  ApiCallResponse? apiResult0o8;
  // State field(s) for switchDisponible widget.
  bool? switchDisponibleValue;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    txtNombreProductoFocusNode?.dispose();
    txtNombreProductoTextController?.dispose();

    txtPrecioProductoFocusNode?.dispose();
    txtPrecioProductoTextController?.dispose();

    txtDescripcionProductoFocusNode?.dispose();
    txtDescripcionProductoTextController?.dispose();
  }
}
