import '/backend/backend.dart';
import '/components/evento_fila_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'eventos_lista_model.dart';
export 'eventos_lista_model.dart';

/// DSL page EventosLista
class EventosListaWidget extends StatefulWidget {
  const EventosListaWidget({super.key});

  static String routeName = 'EventosLista';
  static String routePath = '/eventos';

  @override
  State<EventosListaWidget> createState() => _EventosListaWidgetState();
}

class _EventosListaWidgetState extends State<EventosListaWidget> {
  late EventosListaModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EventosListaModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.proximos = await queryEventoRecordOnce(
        queryBuilder: (eventoRecord) => eventoRecord
            .where(
              'dia_evento',
              isGreaterThanOrEqualTo: getCurrentTimestamp,
            )
            .orderBy('dia_evento'),
        limit: 5,
      );
      _model.eventos = _model.proximos!.toList().cast<EventoRecord>();
      safeSetState(() {});
      _model.cargado = true;
      safeSetState(() {});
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
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: StreamBuilder<List<EventoRecord>>(
              stream: queryEventoRecord(
                queryBuilder: (eventoRecord) =>
                    eventoRecord.orderBy('dia_evento'),
              ),
              builder: (context, snapshot) {
                // Customize what your widget looks like when it's loading.
                if (!snapshot.hasData) {
                  return Center(
                    child: SizedBox(
                      width: 50.0,
                      height: 50.0,
                      child: CircularProgressIndicator(
                        valueColor: AlwaysStoppedAnimation<Color>(
                          FlutterFlowTheme.of(context).primary,
                        ),
                      ),
                    ),
                  );
                }
                List<EventoRecord> columnEventoRecordList = snapshot.data!;

                return ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  scrollDirection: Axis.vertical,
                  itemCount: columnEventoRecordList.length,
                  itemBuilder: (context, columnIndex) {
                    final columnEventoRecord =
                        columnEventoRecordList[columnIndex];
                    return Visibility(
                      visible: _model.eventos.length > 0,
                      child: InkWell(
                        splashColor: Colors.transparent,
                        focusColor: Colors.transparent,
                        hoverColor: Colors.transparent,
                        highlightColor: Colors.transparent,
                        onTap: () async {
                          context.pushNamed(
                            DetalleEventoWidget.routeName,
                            queryParameters: {
                              'eventoDoc': serializeParam(
                                _model.eventos.elementAtOrNull(0),
                                ParamType.Document,
                              ),
                            }.withoutNulls,
                            extra: <String, dynamic>{
                              'eventoDoc': _model.eventos.elementAtOrNull(0),
                            },
                          );
                        },
                        child: Container(
                          child: EventoFilaWidget(
                            key: Key(
                                'Key6kf_${columnIndex}_of_${columnEventoRecordList.length}'),
                            eventoDoc: columnEventoRecord,
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
