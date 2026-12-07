import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'evento_form_model.dart';
export 'evento_form_model.dart';

/// DSL component EventoForm
class EventoFormWidget extends StatefulWidget {
  const EventoFormWidget({
    super.key,
    this.eventoDoc,
  });

  final EventoRecord? eventoDoc;

  @override
  State<EventoFormWidget> createState() => _EventoFormWidgetState();
}

class _EventoFormWidgetState extends State<EventoFormWidget> {
  late EventoFormModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EventoFormModel());

    // On component load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      if (widget.eventoDoc != null) {
        _model.dia = widget.eventoDoc?.diaEvento;
        safeSetState(() {});
        _model.hora = widget.eventoDoc?.horario;
        safeSetState(() {});
      }
    });

    _model.lugarInputTextController ??=
        TextEditingController(text: widget.eventoDoc?.lugar);
    _model.lugarInputFocusNode ??= FocusNode();

    _model.descripcionInputTextController ??=
        TextEditingController(text: widget.eventoDoc?.descripcion);
    _model.descripcionInputFocusNode ??= FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.transparent,
      ),
      child: Form(
        key: _model.formKey,
        autovalidateMode: AutovalidateMode.disabled,
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
              crossAxisAlignment: (FFCrossAxisAlignment.start).flutterValue,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Container(
                  width: double.infinity,
                  child: TextFormField(
                    controller: _model.lugarInputTextController,
                    focusNode: _model.lugarInputFocusNode,
                    obscureText: false,
                    decoration: InputDecoration(
                      labelText: 'Lugar',
                      labelStyle: FlutterFlowTheme.of(context)
                          .appLabel
                          .override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .appLabel
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).fieldLabel,
                            fontSize: 14.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w500,
                            fontStyle:
                                FlutterFlowTheme.of(context).appLabel.fontStyle,
                          ),
                      hintText: 'Ej. Gimnasio Nacional, San José',
                      hintStyle: TextStyle(
                        color: FlutterFlowTheme.of(context).fieldLabel,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: FlutterFlowTheme.of(context).hairline,
                          width: 2.0,
                        ),
                        borderRadius: BorderRadius.circular(40.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: FlutterFlowTheme.of(context).accent1,
                          width: 2.0,
                        ),
                        borderRadius: BorderRadius.circular(40.0),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: FlutterFlowTheme.of(context).error,
                          width: 2.0,
                        ),
                        borderRadius: BorderRadius.circular(40.0),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: FlutterFlowTheme.of(context).error,
                          width: 2.0,
                        ),
                        borderRadius: BorderRadius.circular(40.0),
                      ),
                      filled: true,
                      fillColor: FlutterFlowTheme.of(context).info,
                      contentPadding: EdgeInsets.all(24.0),
                    ),
                    style: FlutterFlowTheme.of(context).appBody.override(
                          font: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontStyle:
                                FlutterFlowTheme.of(context).appBody.fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).night,
                          fontSize: 15.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w500,
                          fontStyle:
                              FlutterFlowTheme.of(context).appBody.fontStyle,
                        ),
                    maxLines: null,
                    cursorColor: FlutterFlowTheme.of(context).night,
                    validator: _model.lugarInputTextControllerValidator
                        .asValidator(context),
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
                  crossAxisAlignment:
                      (FFCrossAxisAlignment.center).flutterValue,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Expanded(
                      child: FFButtonWidget(
                        onPressed: () async {
                          final _datePicked1Date = await showDatePicker(
                            context: context,
                            initialDate: getCurrentTimestamp,
                            firstDate: DateTime(1900),
                            lastDate: DateTime(2050),
                            builder: (context, child) {
                              return wrapInMaterialDatePickerTheme(
                                context,
                                child!,
                                headerBackgroundColor:
                                    FlutterFlowTheme.of(context).night,
                                headerForegroundColor:
                                    FlutterFlowTheme.of(context).accent1,
                                headerTextStyle: TextStyle(),
                                pickerBackgroundColor:
                                    FlutterFlowTheme.of(context).surface,
                                pickerForegroundColor:
                                    FlutterFlowTheme.of(context).ink,
                                selectedDateTimeBackgroundColor:
                                    FlutterFlowTheme.of(context).accent1,
                                selectedDateTimeForegroundColor:
                                    FlutterFlowTheme.of(context).night,
                                actionButtonForegroundColor:
                                    FlutterFlowTheme.of(context).accent1,
                                iconSize: 24,
                              );
                            },
                          );

                          if (_datePicked1Date != null) {
                            safeSetState(() {
                              _model.datePicked1 = DateTime(
                                _datePicked1Date.year,
                                _datePicked1Date.month,
                                _datePicked1Date.day,
                              );
                            });
                          } else if (_model.datePicked1 != null) {
                            safeSetState(() {
                              _model.datePicked1 = getCurrentTimestamp;
                            });
                          }
                          if (_model.datePicked1 != null) {
                            _model.dia = _model.datePicked1;
                            safeSetState(() {});
                          }
                        },
                        text: _model.dia != null
                            ? dateTimeFormat("dd/MM/yyyy", _model.dia)
                            : 'Elegir fecha',
                        icon: Icon(
                          Icons.calendar_today,
                          size: 20.0,
                        ),
                        options: FFButtonOptions(
                          height: 52.0,
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          iconColor: FlutterFlowTheme.of(context).accent1,
                          color: FlutterFlowTheme.of(context).surface,
                          textStyle:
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
                          borderSide: BorderSide(
                            color: FlutterFlowTheme.of(context).accent1,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(40.0),
                        ),
                      ),
                    ),
                    Expanded(
                      child: FFButtonWidget(
                        onPressed: () async {
                          final _datePicked2Time = await showTimePicker(
                            context: context,
                            initialTime:
                                TimeOfDay.fromDateTime(getCurrentTimestamp),
                            builder: (context, child) {
                              return wrapInMaterialTimePickerTheme(
                                context,
                                child!,
                                headerBackgroundColor:
                                    FlutterFlowTheme.of(context).night,
                                headerForegroundColor:
                                    FlutterFlowTheme.of(context).accent1,
                                headerTextStyle: TextStyle(),
                                pickerBackgroundColor:
                                    FlutterFlowTheme.of(context).surface,
                                pickerForegroundColor:
                                    FlutterFlowTheme.of(context).ink,
                                selectedDateTimeBackgroundColor:
                                    FlutterFlowTheme.of(context).accent1,
                                selectedDateTimeForegroundColor:
                                    FlutterFlowTheme.of(context).night,
                                actionButtonForegroundColor:
                                    FlutterFlowTheme.of(context).accent1,
                                iconSize: 24,
                              );
                            },
                          );
                          if (_datePicked2Time != null) {
                            safeSetState(() {
                              _model.datePicked2 = DateTime(
                                getCurrentTimestamp.year,
                                getCurrentTimestamp.month,
                                getCurrentTimestamp.day,
                                _datePicked2Time.hour,
                                _datePicked2Time.minute,
                              );
                            });
                          } else if (_model.datePicked2 != null) {
                            safeSetState(() {
                              _model.datePicked2 = getCurrentTimestamp;
                            });
                          }
                          if (_model.datePicked2 != null) {
                            _model.hora = _model.datePicked2;
                            safeSetState(() {});
                          }
                        },
                        text: _model.hora != null
                            ? dateTimeFormat("HH:mm", _model.hora)
                            : 'Elegir hora',
                        icon: Icon(
                          Icons.schedule,
                          size: 20.0,
                        ),
                        options: FFButtonOptions(
                          height: 52.0,
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          iconPadding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 0.0, 0.0, 0.0),
                          iconColor: FlutterFlowTheme.of(context).accent1,
                          color: FlutterFlowTheme.of(context).surface,
                          textStyle:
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
                          borderSide: BorderSide(
                            color: FlutterFlowTheme.of(context).accent1,
                            width: 1.0,
                          ),
                          borderRadius: BorderRadius.circular(40.0),
                        ),
                      ),
                    ),
                  ].divide(SizedBox(width: 12.0)),
                ),
                Container(
                  width: double.infinity,
                  child: TextFormField(
                    controller: _model.descripcionInputTextController,
                    focusNode: _model.descripcionInputFocusNode,
                    obscureText: false,
                    decoration: InputDecoration(
                      labelText: 'Descripción',
                      labelStyle: FlutterFlowTheme.of(context)
                          .appLabel
                          .override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.w500,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .appLabel
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).fieldLabel,
                            fontSize: 14.0,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w500,
                            fontStyle:
                                FlutterFlowTheme.of(context).appLabel.fontStyle,
                          ),
                      hintText:
                          'Ej. Categorías, horarios de salida y qué llevar',
                      hintStyle: TextStyle(
                        color: FlutterFlowTheme.of(context).fieldLabel,
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: FlutterFlowTheme.of(context).hairline,
                          width: 2.0,
                        ),
                        borderRadius: BorderRadius.circular(24.0),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: FlutterFlowTheme.of(context).accent1,
                          width: 2.0,
                        ),
                        borderRadius: BorderRadius.circular(24.0),
                      ),
                      errorBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: FlutterFlowTheme.of(context).error,
                          width: 2.0,
                        ),
                        borderRadius: BorderRadius.circular(24.0),
                      ),
                      focusedErrorBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: FlutterFlowTheme.of(context).error,
                          width: 2.0,
                        ),
                        borderRadius: BorderRadius.circular(24.0),
                      ),
                      filled: true,
                      fillColor: FlutterFlowTheme.of(context).info,
                      contentPadding: EdgeInsets.all(24.0),
                    ),
                    style: FlutterFlowTheme.of(context).appBody.override(
                          font: GoogleFonts.inter(
                            fontWeight: FontWeight.w500,
                            fontStyle:
                                FlutterFlowTheme.of(context).appBody.fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).night,
                          fontSize: 15.0,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w500,
                          fontStyle:
                              FlutterFlowTheme.of(context).appBody.fontStyle,
                        ),
                    maxLines: 5,
                    minLines: 3,
                    cursorColor: FlutterFlowTheme.of(context).night,
                    validator: _model.descripcionInputTextControllerValidator
                        .asValidator(context),
                  ),
                ),
                FFButtonWidget(
                  onPressed: _model.guardando!
                      ? null
                      : () async {
                          if (_model.formKey.currentState == null ||
                              !_model.formKey.currentState!.validate()) {
                            return;
                          }
                          if ((_model.dia == null) || (_model.hora == null)) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Elige la fecha y la hora del evento',
                                  style: TextStyle(),
                                ),
                                duration: Duration(milliseconds: 4000),
                              ),
                            );
                          } else {
                            _model.guardando = true;
                            safeSetState(() {});
                            if (widget.eventoDoc != null) {
                              await widget.eventoDoc!.reference
                                  .update(createEventoRecordData(
                                lugar: _model.lugarInputTextController.text,
                                diaEvento: _model.dia,
                                horario: _model.hora,
                                descripcion:
                                    _model.descripcionInputTextController.text,
                              ));
                              _model.guardando = false;
                              safeSetState(() {});
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Evento actualizado',
                                    style: TextStyle(),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                ),
                              );
                              context.pop();
                            } else {
                              var eventoRecordReference =
                                  EventoRecord.collection.doc();
                              await eventoRecordReference
                                  .set(createEventoRecordData(
                                lugar: _model.lugarInputTextController.text,
                                diaEvento: _model.dia,
                                horario: _model.hora,
                                descripcion:
                                    _model.descripcionInputTextController.text,
                              ));
                              _model.creado = EventoRecord.getDocumentFromData(
                                  createEventoRecordData(
                                    lugar: _model.lugarInputTextController.text,
                                    diaEvento: _model.dia,
                                    horario: _model.hora,
                                    descripcion: _model
                                        .descripcionInputTextController.text,
                                  ),
                                  eventoRecordReference);
                              safeSetState(() {
                                _model.lugarInputTextController?.clear();
                                _model.descripcionInputTextController?.clear();
                              });
                              _model.dia =
                                  DateTime.fromMicrosecondsSinceEpoch(0);
                              safeSetState(() {});
                              _model.hora =
                                  DateTime.fromMicrosecondsSinceEpoch(0);
                              safeSetState(() {});
                              _model.guardando = false;
                              safeSetState(() {});
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Evento creado',
                                    style: TextStyle(),
                                  ),
                                  duration: Duration(milliseconds: 4000),
                                ),
                              );
                            }
                          }

                          safeSetState(() {});
                        },
                  text: 'Guardar evento',
                  options: FFButtonOptions(
                    width: double.infinity,
                    height: 52.0,
                    padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    iconPadding:
                        EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                    color: FlutterFlowTheme.of(context).accent1,
                    textStyle: FlutterFlowTheme.of(context).titleSmall.override(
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
                          fontStyle:
                              FlutterFlowTheme.of(context).titleSmall.fontStyle,
                        ),
                    borderRadius: BorderRadius.circular(40.0),
                  ),
                ),
              ].divide(SizedBox(height: 16.0)),
            ),
          ),
        ),
      ),
    );
  }
}
