import '/backend/backend.dart';
import '/components/producto_form_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'editar_producto_model.dart';
export 'editar_producto_model.dart';

class EditarProductoWidget extends StatefulWidget {
  const EditarProductoWidget({
    super.key,
    this.productoDoc,
  });

  final ProductoRecord? productoDoc;

  static String routeName = 'EditarProducto';
  static String routePath = '/editarProducto';

  @override
  State<EditarProductoWidget> createState() => _EditarProductoWidgetState();
}

class _EditarProductoWidgetState extends State<EditarProductoWidget> {
  late EditarProductoModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EditarProductoModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).night,
          iconTheme: IconThemeData(color: FlutterFlowTheme.of(context).accent1),
          automaticallyImplyLeading: true,
          title: Text(
            'Productos',
            style: FlutterFlowTheme.of(context).titleLarge.override(
                  font: GoogleFonts.interTight(
                    fontWeight:
                        FlutterFlowTheme.of(context).titleLarge.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleLarge.fontStyle,
                  ),
                  color: FlutterFlowTheme.of(context).ink,
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).titleLarge.fontWeight,
                  fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                ),
          ),
          actions: [],
          centerTitle: true,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: wrapWithModel(
                  model: _model.productoFormModel,
                  updateCallback: () => safeSetState(() {}),
                  child: ProductoFormWidget(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
