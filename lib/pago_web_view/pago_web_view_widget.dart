import '/auth/firebase_auth/auth_util.dart';
import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_web_view.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'pago_web_view_model.dart';
export 'pago_web_view_model.dart';

class PagoWebViewWidget extends StatefulWidget {
  const PagoWebViewWidget({
    super.key,
    required this.paypalOrderId,
    required this.productoDoc,
    required this.productoRef,
    required this.productoNombre,
    required this.productoTotal,
  });

  final String? paypalOrderId;
  final ProductoRecord? productoDoc;
  final DocumentReference? productoRef;
  final String? productoNombre;
  final double? productoTotal;

  static String routeName = 'PagoWebView';
  static String routePath = '/pagoWebView';

  @override
  State<PagoWebViewWidget> createState() => _PagoWebViewWidgetState();
}

class _PagoWebViewWidgetState extends State<PagoWebViewWidget> {
  late PagoWebViewModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PagoWebViewModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primary,
          automaticallyImplyLeading: false,
          title: Text(
            '<-',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  font: GoogleFonts.interTight(
                    fontWeight:
                        FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                    fontStyle:
                        FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                  ),
                  color: Colors.white,
                  fontSize: 22.0,
                  letterSpacing: 0.0,
                  fontWeight:
                      FlutterFlowTheme.of(context).headlineMedium.fontWeight,
                  fontStyle:
                      FlutterFlowTheme.of(context).headlineMedium.fontStyle,
                ),
          ),
          actions: [],
          centerTitle: false,
          elevation: 2.0,
        ),
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              FlutterFlowWebView(
                content:
                    'https://www.sandbox.paypal.com/checkoutnow?token=${widget.paypalOrderId}',
                bypass: true,
                width: MediaQuery.sizeOf(context).width * 1.0,
                height: MediaQuery.sizeOf(context).height * 0.88,
                verticalScroll: false,
                horizontalScroll: false,
              ),
              FFButtonWidget(
                onPressed: () async {
                  _model.apiResultkib = await PayPalCaptureOrderCall.call(
                    accessToken: FFAppState().paypalToken,
                    orderid: widget.paypalOrderId,
                  );

                  if ((_model.apiResultkib?.succeeded ?? true)) {
                    await PedidoRecord.collection
                        .doc()
                        .set(createPedidoRecordData(
                          usuarioRef: currentUserReference,
                          productoRef: widget.productoDoc?.reference,
                          productoNombre: widget.productoDoc?.nombre,
                          total: widget.productoDoc?.precio,
                          fecha: getCurrentTimestamp,
                          estado: 'Pendiente',
                          numeroPedido: widget.paypalOrderId,
                        ));

                    context.pushNamed(
                      MisPedidosWidget.routeName,
                      extra: <String, dynamic>{
                        '__transition_info__': TransitionInfo(
                          hasTransition: true,
                          transitionType: PageTransitionType.fade,
                          duration: Duration(milliseconds: 0),
                        ),
                      },
                    );
                  }

                  safeSetState(() {});
                },
                text: 'Ya Pagué',
                options: FFButtonOptions(
                  width: MediaQuery.sizeOf(context).width * 0.45,
                  height: MediaQuery.sizeOf(context).height * 0.05,
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                  iconPadding:
                      EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                  color: FlutterFlowTheme.of(context).primary,
                  textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                        font: GoogleFonts.interTight(
                          fontWeight: FlutterFlowTheme.of(context)
                              .titleSmall
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleSmall.fontStyle,
                        ),
                        color: Colors.white,
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).titleSmall.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).titleSmall.fontStyle,
                      ),
                  elevation: 0.0,
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
