import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'estado_vacio_model.dart';
export 'estado_vacio_model.dart';

/// DSL component EstadoVacio
class EstadoVacioWidget extends StatefulWidget {
  const EstadoVacioWidget({
    super.key,
    this.mensaje,
  });

  final String? mensaje;

  @override
  State<EstadoVacioWidget> createState() => _EstadoVacioWidgetState();
}

class _EstadoVacioWidgetState extends State<EstadoVacioWidget> {
  late EstadoVacioModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EstadoVacioModel());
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
      child: Padding(
        padding: EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: (FFMainAxisAlignment.start).flutterValue,
          crossAxisAlignment: (FFCrossAxisAlignment.center).flutterValue,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Icon(
              Icons.event_busy,
              color: FlutterFlowTheme.of(context).accent1,
              size: 32.0,
            ),
            Text(
              widget.mensaje!,
              style: FlutterFlowTheme.of(context).appBody.override(
                    font: GoogleFonts.inter(
                      fontWeight: FontWeight.w500,
                      fontStyle: FlutterFlowTheme.of(context).appBody.fontStyle,
                    ),
                    color: FlutterFlowTheme.of(context).muted,
                    fontSize: 15.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w500,
                    fontStyle: FlutterFlowTheme.of(context).appBody.fontStyle,
                  ),
            ),
          ].divide(SizedBox(height: 8.0)),
        ),
      ),
    );
  }
}
