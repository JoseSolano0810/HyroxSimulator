import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:webviewx_plus/webviewx_plus.dart';
import 'detalle_evento_model.dart';
export 'detalle_evento_model.dart';

/// DSL page DetalleEvento
class DetalleEventoWidget extends StatefulWidget {
  const DetalleEventoWidget({
    super.key,
    this.eventoDoc,
  });

  final EventoRecord? eventoDoc;

  static String routeName = 'DetalleEvento';
  static String routePath = '/detalle-evento';

  @override
  State<DetalleEventoWidget> createState() => _DetalleEventoWidgetState();
}

class _DetalleEventoWidgetState extends State<DetalleEventoWidget> {
  late DetalleEventoModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DetalleEventoModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.registro = await queryEventosRegistroRecordOnce(
        queryBuilder: (eventosRegistroRecord) => eventosRegistroRecord
            .where(
              'evento_ref',
              isEqualTo: widget.eventoDoc?.reference,
            )
            .where(
              'usuario_ref',
              isEqualTo: currentUserReference,
            ),
        singleRecord: true,
      ).then((s) => s.firstOrNull);
      if (_model.registro != null) {
        _model.inscrito = true;
        safeSetState(() {});
      }
    });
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
        backgroundColor: FlutterFlowTheme.of(context).night,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).night,
          iconTheme: IconThemeData(color: FlutterFlowTheme.of(context).accent1),
          automaticallyImplyLeading: true,
          title: Text(
            'Evento',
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
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                crossAxisAlignment: (FFCrossAxisAlignment.start).flutterValue,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                    crossAxisAlignment:
                        (FFCrossAxisAlignment.start).flutterValue,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        valueOrDefault<String>(
                          widget.eventoDoc?.lugar,
                          'Lugar',
                        ),
                        style:
                            FlutterFlowTheme.of(context).headlineSmall.override(
                                  font: GoogleFonts.interTight(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .headlineSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .headlineSmall
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context).ink,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .fontStyle,
                                ),
                      ),
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment:
                            (FFMainAxisAlignment.start).flutterValue,
                        crossAxisAlignment:
                            (FFCrossAxisAlignment.center).flutterValue,
                        textBaseline: TextBaseline.alphabetic,
                        children: [
                          Icon(
                            Icons.calendar_today,
                            color: FlutterFlowTheme.of(context).accent1,
                            size: 20.0,
                          ),
                          Text(
                            dateTimeFormat(
                                "MMMMEEEEd", widget.eventoDoc!.diaEvento!),
                            style:
                                FlutterFlowTheme.of(context).appBody.override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FontWeight.w500,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .appBody
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context).ink,
                                      fontSize: 15.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .appBody
                                          .fontStyle,
                                    ),
                          ),
                          Icon(
                            Icons.schedule,
                            color: FlutterFlowTheme.of(context).accent1,
                            size: 20.0,
                          ),
                          Text(
                            dateTimeFormat(
                                "M/d h:mm a", widget.eventoDoc!.horario!),
                            style:
                                FlutterFlowTheme.of(context).appBody.override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FontWeight.w500,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .appBody
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context).ink,
                                      fontSize: 15.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .appBody
                                          .fontStyle,
                                    ),
                          ),
                        ].divide(SizedBox(width: 8.0)),
                      ),
                    ].divide(SizedBox(height: 12.0)),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                    crossAxisAlignment:
                        (FFCrossAxisAlignment.start).flutterValue,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        'Detalles',
                        style:
                            FlutterFlowTheme.of(context).titleMedium.override(
                                  font: GoogleFonts.interTight(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context).accent1,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .fontStyle,
                                ),
                      ),
                      Text(
                        valueOrDefault<String>(
                          widget.eventoDoc?.descripcion,
                          'Descripción',
                        ),
                        style: FlutterFlowTheme.of(context).appBody.override(
                              font: GoogleFonts.inter(
                                fontWeight: FontWeight.w500,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .appBody
                                    .fontStyle,
                              ),
                              color: FlutterFlowTheme.of(context).ink,
                              fontSize: 15.0,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .appBody
                                  .fontStyle,
                            ),
                      ),
                    ].divide(SizedBox(height: 8.0)),
                  ),
                  if (_model.inscrito ?? true)
                    Text(
                      'Ya estás inscrito en este evento',
                      style: FlutterFlowTheme.of(context).titleSmall.override(
                            font: GoogleFonts.interTight(
                              fontWeight: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleSmall
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).accent1,
                            letterSpacing: 0.0,
                            fontWeight: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .fontStyle,
                          ),
                    ),
                  if (!_model.inscrito!)
                    FFButtonWidget(
                      onPressed: _model.guardando!
                          ? null
                          : () async {
                              _model.guardando = true;
                              safeSetState(() {});
                              _model.perfil = await UsersRecord.getDocumentOnce(
                                  currentUserReference!);
                              if (_model.perfil?.fechaNacimiento == null) {
                                _model.guardando = false;
                                safeSetState(() {});
                                await showDialog(
                                  context: context,
                                  builder: (alertDialogContext) {
                                    return WebViewAware(
                                      child: AlertDialog(
                                        title: Text(
                                            'Falta tu fecha de nacimiento'),
                                        content: Text(
                                            'Pide a un administrador que la registre para poder inscribirte.'),
                                        actions: [
                                          TextButton(
                                            onPressed: () => Navigator.pop(
                                                alertDialogContext),
                                            child: Text('Entendido'),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                );
                              } else {
                                _model.edad = functions.edadEnFecha(
                                    _model.perfil!.fechaNacimiento!,
                                    widget.eventoDoc!.diaEvento!);
                                safeSetState(() {});
                                _model.rango = await queryConfigRecordOnce(
                                  queryBuilder: (configRecord) => configRecord
                                      .where(
                                        'min',
                                        isLessThanOrEqualTo: _model.edad,
                                      )
                                      .orderBy('min', descending: true),
                                  singleRecord: true,
                                ).then((s) => s.firstOrNull);
                                if ((_model.rango == null) ||
                                    (_model.edad! > _model.rango!.max)) {
                                  _model.guardando = false;
                                  safeSetState(() {});
                                  await showDialog(
                                    context: context,
                                    builder: (alertDialogContext) {
                                      return WebViewAware(
                                        child: AlertDialog(
                                          title: Text('Sin categoría de edad'),
                                          content: Text(
                                              'Tu edad en la fecha del evento no entra en ningún rango disponible.'),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Navigator.pop(
                                                  alertDialogContext),
                                              child: Text('Entendido'),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                } else {
                                  var eventosRegistroRecordReference =
                                      EventosRegistroRecord.collection.doc();
                                  await eventosRegistroRecordReference.set({
                                    ...createEventosRegistroRecordData(
                                      eventoRef: widget.eventoDoc?.reference,
                                      usuarioRef: currentUserReference,
                                      nombreCompetidor:
                                          _model.perfil!.displayName ??
                                              _model.perfil!.email,
                                      rangoEdad: _model.rango?.label,
                                    ),
                                    ...mapToFirestore(
                                      {
                                        'integrantes': [currentUserReference],
                                      },
                                    ),
                                  });
                                  _model.document = EventosRegistroRecord
                                      .getDocumentFromData({
                                    ...createEventosRegistroRecordData(
                                      eventoRef: widget.eventoDoc?.reference,
                                      usuarioRef: currentUserReference,
                                      nombreCompetidor:
                                          _model.perfil!.displayName ??
                                              _model.perfil!.email,
                                      rangoEdad: _model.rango?.label,
                                    ),
                                    ...mapToFirestore(
                                      {
                                        'integrantes': [currentUserReference],
                                      },
                                    ),
                                  }, eventosRegistroRecordReference);
                                  _model.guardando = false;
                                  safeSetState(() {});
                                  _model.inscrito = true;
                                  safeSetState(() {});
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Inscripción confirmada',
                                        style: TextStyle(),
                                      ),
                                      duration: Duration(milliseconds: 4000),
                                    ),
                                  );
                                }
                              }

                              safeSetState(() {});
                            },
                      text: 'Inscribirme',
                      options: FFButtonOptions(
                        width: double.infinity,
                        height: 52.0,
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        color: FlutterFlowTheme.of(context).accent1,
                        textStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                                  font: GoogleFonts.interTight(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context).night,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                        borderRadius: BorderRadius.circular(40.0),
                      ),
                    ),
                ].divide(SizedBox(height: 24.0)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
