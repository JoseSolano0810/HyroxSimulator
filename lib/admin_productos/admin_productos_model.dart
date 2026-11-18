import '/backend/backend.dart';
import '/components/producto_form_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'admin_productos_widget.dart' show AdminProductosWidget;
import 'package:flutter/material.dart';

class AdminProductosModel extends FlutterFlowModel<AdminProductosWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for productosTabs widget.
  TabController? productosTabsController;
  int get productosTabsCurrentIndex =>
      productosTabsController != null ? productosTabsController!.index : 0;
  int get productosTabsPreviousIndex => productosTabsController != null
      ? productosTabsController!.previousIndex
      : 0;

  // Model for ProductoForm component.
  late ProductoFormModel productoFormModel;
  // State field(s) for productoSelector widget.
  String? productoSelectorValue;
  FormFieldController<String>? productoSelectorValueController;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  ProductoRecord? productoElegido;

  @override
  void initState(BuildContext context) {
    productoFormModel = createModel(context, () => ProductoFormModel());
  }

  @override
  void dispose() {
    productosTabsController?.dispose();
    productoFormModel.dispose();
  }
}
