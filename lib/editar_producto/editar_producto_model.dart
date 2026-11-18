import '/components/producto_form_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'editar_producto_widget.dart' show EditarProductoWidget;
import 'package:flutter/material.dart';

class EditarProductoModel extends FlutterFlowModel<EditarProductoWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for ProductoForm component.
  late ProductoFormModel productoFormModel;

  @override
  void initState(BuildContext context) {
    productoFormModel = createModel(context, () => ProductoFormModel());
  }

  @override
  void dispose() {
    productoFormModel.dispose();
  }
}
