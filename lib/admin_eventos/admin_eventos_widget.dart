import '/backend/backend.dart';
import '/components/evento_form_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'admin_eventos_model.dart';
export 'admin_eventos_model.dart';

/// DSL page AdminEventos
class AdminEventosWidget extends StatefulWidget {
  const AdminEventosWidget({super.key});

  static String routeName = 'AdminEventos';
  static String routePath = '/admin-eventos';

  @override
  State<AdminEventosWidget> createState() => _AdminEventosWidgetState();
}

class _AdminEventosWidgetState extends State<AdminEventosWidget>
    with TickerProviderStateMixin {
  late AdminEventosModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AdminEventosModel());

    _model.eventosTabsController = TabController(
      vsync: this,
      length: 2,
      initialIndex: 0,
    )..addListener(() => safeSetState(() {}));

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
        backgroundColor: FlutterFlowTheme.of(context).night,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).night,
          iconTheme: IconThemeData(color: FlutterFlowTheme.of(context).accent1),
          automaticallyImplyLeading: true,
          title: Text(
            'Eventos',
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
            mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
            crossAxisAlignment: (FFCrossAxisAlignment.center).flutterValue,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment(0.0, 0),
                      child: TabBar(
                        labelColor: FlutterFlowTheme.of(context).accent1,
                        unselectedLabelColor:
                            FlutterFlowTheme.of(context).muted,
                        labelStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                                  font: GoogleFonts.interTight(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                        unselectedLabelStyle:
                            FlutterFlowTheme.of(context).titleSmall.override(
                                  font: GoogleFonts.interTight(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                        indicatorColor: FlutterFlowTheme.of(context).accent1,
                        tabs: [
                          Tab(
                            text: 'Crear',
                          ),
                          Tab(
                            text: 'Editar',
                          ),
                        ],
                        controller: _model.eventosTabsController,
                        onTap: (i) async {
                          [() async {}, () async {}][i]();
                        },
                      ),
                    ),
                    Expanded(
                      child: TabBarView(
                        controller: _model.eventosTabsController,
                        children: [
                          wrapWithModel(
                            model: _model.eventoFormModel,
                            updateCallback: () => safeSetState(() {}),
                            child: EventoFormWidget(),
                          ),
                          Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment:
                                  (FFMainAxisAlignment.start).flutterValue,
                              crossAxisAlignment:
                                  (FFCrossAxisAlignment.start).flutterValue,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                StreamBuilder<List<EventoRecord>>(
                                  stream: queryEventoRecord(
                                    queryBuilder: (eventoRecord) =>
                                        eventoRecord.orderBy('dia_evento',
                                            descending: true),
                                  ),
                                  builder: (context, snapshot) {
                                    // Customize what your widget looks like when it's loading.
                                    if (!snapshot.hasData) {
                                      return Center(
                                        child: SizedBox(
                                          width: 50.0,
                                          height: 50.0,
                                          child: CircularProgressIndicator(
                                            valueColor:
                                                AlwaysStoppedAnimation<Color>(
                                              FlutterFlowTheme.of(context)
                                                  .primary,
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                    List<EventoRecord>
                                        eventoSelectorEventoRecordList =
                                        snapshot.data!;

                                    return FlutterFlowDropDown<
                                        DocumentReference>(
                                      controller: _model
                                              .eventoSelectorValueController ??=
                                          FormFieldController<
                                              DocumentReference>(null),
                                      options: List<DocumentReference>.from(
                                          eventoSelectorEventoRecordList
                                              .map((e) => e.reference)
                                              .toList()),
                                      optionLabels:
                                          eventoSelectorEventoRecordList
                                              .map((e) => e.lugar)
                                              .toList(),
                                      onChanged: (val) => safeSetState(() =>
                                          _model.eventoSelectorValue = val),
                                      width: double.infinity,
                                      height: 56.0,
                                      textStyle: FlutterFlowTheme.of(context)
                                          .appBody
                                          .override(
                                            fontFamily:
                                                FlutterFlowTheme.of(context)
                                                    .appBodyFamily,
                                            color: FlutterFlowTheme.of(context)
                                                .night,
                                            letterSpacing: 0.0,
                                            useGoogleFonts:
                                                !FlutterFlowTheme.of(context)
                                                    .appBodyIsCustom,
                                          ),
                                      hintText: 'Selecciona un evento',
                                      icon: Icon(
                                        Icons.keyboard_arrow_down_rounded,
                                        color: FlutterFlowTheme.of(context)
                                            .fieldLabel,
                                        size: 24.0,
                                      ),
                                      fillColor:
                                          FlutterFlowTheme.of(context).info,
                                      elevation: 2.0,
                                      borderColor:
                                          FlutterFlowTheme.of(context).hairline,
                                      focusBorderColor:
                                          FlutterFlowTheme.of(context).accent1,
                                      borderWidth: 2.0,
                                      borderRadius: 40.0,
                                      margin: EdgeInsetsDirectional.fromSTEB(
                                          12.0, 0.0, 12.0, 0.0),
                                      hidesUnderline: true,
                                      isOverButton: false,
                                      isSearchable: false,
                                      isMultiSelect: false,
                                      labelText: 'Evento',
                                      labelTextStyle: FlutterFlowTheme.of(
                                              context)
                                          .appLabel
                                          .override(
                                            fontFamily:
                                                FlutterFlowTheme.of(context)
                                                    .appLabelFamily,
                                            color: FlutterFlowTheme.of(context)
                                                .fieldLabel,
                                            letterSpacing: 0.0,
                                            useGoogleFonts:
                                                !FlutterFlowTheme.of(context)
                                                    .appLabelIsCustom,
                                          ),
                                    );
                                  },
                                ),
                                FFButtonWidget(
                                  onPressed: () async {
                                    if (_model.eventoSelectorValue == null) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            'Selecciona el evento que quieres editar',
                                            style: TextStyle(),
                                          ),
                                          duration:
                                              Duration(milliseconds: 4000),
                                        ),
                                      );
                                    } else {
                                      _model.eventoElegido =
                                          await EventoRecord.getDocumentOnce(
                                              _model.eventoSelectorValue!);

                                      context.pushNamed(
                                        EditarEventoWidget.routeName,
                                        queryParameters: {
                                          'eventoDoc': serializeParam(
                                            _model.eventoElegido,
                                            ParamType.Document,
                                          ),
                                        }.withoutNulls,
                                        extra: <String, dynamic>{
                                          'eventoDoc': _model.eventoElegido,
                                        },
                                      );
                                    }

                                    safeSetState(() {});
                                  },
                                  text: 'Editar evento',
                                  options: FFButtonOptions(
                                    width: double.infinity,
                                    height: 52.0,
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    iconPadding: EdgeInsetsDirectional.fromSTEB(
                                        0.0, 0.0, 0.0, 0.0),
                                    color: FlutterFlowTheme.of(context).accent1,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .override(
                                          font: GoogleFonts.interTight(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .night,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmall
                                                  .fontStyle,
                                        ),
                                    borderRadius: BorderRadius.circular(40.0),
                                  ),
                                ),
                              ].divide(SizedBox(height: 16.0)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
