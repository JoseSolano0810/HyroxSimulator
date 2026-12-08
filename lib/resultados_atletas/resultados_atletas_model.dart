import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'resultados_atletas_widget.dart' show ResultadosAtletasWidget;
import 'package:flutter/material.dart';

class ResultadosAtletasModel extends FlutterFlowModel<ResultadosAtletasWidget> {
  ///  Local state fields for this page.

  List<EventoRecord> eventos = [];
  void addToEventos(EventoRecord item) => eventos.add(item);
  void removeFromEventos(EventoRecord item) => eventos.remove(item);
  void removeAtIndexFromEventos(int index) => eventos.removeAt(index);
  void insertAtIndexInEventos(int index, EventoRecord item) =>
      eventos.insert(index, item);
  void updateEventosAtIndex(int index, Function(EventoRecord) updateFn) =>
      eventos[index] = updateFn(eventos[index]);

  bool? cargado = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for Run1_min widget.
  FocusNode? run1MinFocusNode;
  TextEditingController? run1MinTextController;
  String? Function(BuildContext, String?)? run1MinTextControllerValidator;
  // State field(s) for Run1_Seg widget.
  FocusNode? run1SegFocusNode;
  TextEditingController? run1SegTextController;
  String? Function(BuildContext, String?)? run1SegTextControllerValidator;
  // State field(s) for Ski_min widget.
  FocusNode? skiMinFocusNode;
  TextEditingController? skiMinTextController;
  String? Function(BuildContext, String?)? skiMinTextControllerValidator;
  // State field(s) for Ski_Seg widget.
  FocusNode? skiSegFocusNode;
  TextEditingController? skiSegTextController;
  String? Function(BuildContext, String?)? skiSegTextControllerValidator;
  // State field(s) for Run2_Min widget.
  FocusNode? run2MinFocusNode;
  TextEditingController? run2MinTextController;
  String? Function(BuildContext, String?)? run2MinTextControllerValidator;
  // State field(s) for Run2_Seg widget.
  FocusNode? run2SegFocusNode;
  TextEditingController? run2SegTextController;
  String? Function(BuildContext, String?)? run2SegTextControllerValidator;
  // State field(s) for Push_Min widget.
  FocusNode? pushMinFocusNode;
  TextEditingController? pushMinTextController;
  String? Function(BuildContext, String?)? pushMinTextControllerValidator;
  // State field(s) for Push_Seg widget.
  FocusNode? pushSegFocusNode;
  TextEditingController? pushSegTextController;
  String? Function(BuildContext, String?)? pushSegTextControllerValidator;
  // State field(s) for Run3_Min widget.
  FocusNode? run3MinFocusNode;
  TextEditingController? run3MinTextController;
  String? Function(BuildContext, String?)? run3MinTextControllerValidator;
  // State field(s) for Run3_Seg widget.
  FocusNode? run3SegFocusNode;
  TextEditingController? run3SegTextController;
  String? Function(BuildContext, String?)? run3SegTextControllerValidator;
  // State field(s) for Pull_Min widget.
  FocusNode? pullMinFocusNode;
  TextEditingController? pullMinTextController;
  String? Function(BuildContext, String?)? pullMinTextControllerValidator;
  // State field(s) for Pull_Seg widget.
  FocusNode? pullSegFocusNode;
  TextEditingController? pullSegTextController;
  String? Function(BuildContext, String?)? pullSegTextControllerValidator;
  // State field(s) for Run4_Min widget.
  FocusNode? run4MinFocusNode;
  TextEditingController? run4MinTextController;
  String? Function(BuildContext, String?)? run4MinTextControllerValidator;
  // State field(s) for Run4_Seg widget.
  FocusNode? run4SegFocusNode;
  TextEditingController? run4SegTextController;
  String? Function(BuildContext, String?)? run4SegTextControllerValidator;
  // State field(s) for Burpee_Min widget.
  FocusNode? burpeeMinFocusNode;
  TextEditingController? burpeeMinTextController;
  String? Function(BuildContext, String?)? burpeeMinTextControllerValidator;
  // State field(s) for Burpee_Seg widget.
  FocusNode? burpeeSegFocusNode;
  TextEditingController? burpeeSegTextController;
  String? Function(BuildContext, String?)? burpeeSegTextControllerValidator;
  // State field(s) for Run5_Min widget.
  FocusNode? run5MinFocusNode;
  TextEditingController? run5MinTextController;
  String? Function(BuildContext, String?)? run5MinTextControllerValidator;
  // State field(s) for Run5_Seg widget.
  FocusNode? run5SegFocusNode;
  TextEditingController? run5SegTextController;
  String? Function(BuildContext, String?)? run5SegTextControllerValidator;
  // State field(s) for Row_Min widget.
  FocusNode? rowMinFocusNode;
  TextEditingController? rowMinTextController;
  String? Function(BuildContext, String?)? rowMinTextControllerValidator;
  // State field(s) for Row_Seg widget.
  FocusNode? rowSegFocusNode;
  TextEditingController? rowSegTextController;
  String? Function(BuildContext, String?)? rowSegTextControllerValidator;
  // State field(s) for Run6_Min widget.
  FocusNode? run6MinFocusNode;
  TextEditingController? run6MinTextController;
  String? Function(BuildContext, String?)? run6MinTextControllerValidator;
  // State field(s) for Run6_Seg widget.
  FocusNode? run6SegFocusNode;
  TextEditingController? run6SegTextController;
  String? Function(BuildContext, String?)? run6SegTextControllerValidator;
  // State field(s) for Farmer_Min widget.
  FocusNode? farmerMinFocusNode;
  TextEditingController? farmerMinTextController;
  String? Function(BuildContext, String?)? farmerMinTextControllerValidator;
  // State field(s) for Farmer_Seg widget.
  FocusNode? farmerSegFocusNode;
  TextEditingController? farmerSegTextController;
  String? Function(BuildContext, String?)? farmerSegTextControllerValidator;
  // State field(s) for Run7_Min widget.
  FocusNode? run7MinFocusNode;
  TextEditingController? run7MinTextController;
  String? Function(BuildContext, String?)? run7MinTextControllerValidator;
  // State field(s) for Run7_Seg widget.
  FocusNode? run7SegFocusNode;
  TextEditingController? run7SegTextController;
  String? Function(BuildContext, String?)? run7SegTextControllerValidator;
  // State field(s) for Lunges_Min widget.
  FocusNode? lungesMinFocusNode;
  TextEditingController? lungesMinTextController;
  String? Function(BuildContext, String?)? lungesMinTextControllerValidator;
  // State field(s) for Lunges_Seg widget.
  FocusNode? lungesSegFocusNode;
  TextEditingController? lungesSegTextController;
  String? Function(BuildContext, String?)? lungesSegTextControllerValidator;
  // State field(s) for Run8_Min widget.
  FocusNode? run8MinFocusNode;
  TextEditingController? run8MinTextController;
  String? Function(BuildContext, String?)? run8MinTextControllerValidator;
  // State field(s) for Run8_Seg widget.
  FocusNode? run8SegFocusNode;
  TextEditingController? run8SegTextController;
  String? Function(BuildContext, String?)? run8SegTextControllerValidator;
  // State field(s) for WallBall_Min widget.
  FocusNode? wallBallMinFocusNode;
  TextEditingController? wallBallMinTextController;
  String? Function(BuildContext, String?)? wallBallMinTextControllerValidator;
  // State field(s) for WallBall_Seg widget.
  FocusNode? wallBallSegFocusNode;
  TextEditingController? wallBallSegTextController;
  String? Function(BuildContext, String?)? wallBallSegTextControllerValidator;
  // State field(s) for Penalty_Min widget.
  FocusNode? penaltyMinFocusNode;
  TextEditingController? penaltyMinTextController;
  String? Function(BuildContext, String?)? penaltyMinTextControllerValidator;
  // State field(s) for Penalty_Seg widget.
  FocusNode? penaltySegFocusNode;
  TextEditingController? penaltySegTextController;
  String? Function(BuildContext, String?)? penaltySegTextControllerValidator;
  // State field(s) for Penalty_Reason widget.
  FocusNode? penaltyReasonFocusNode;
  TextEditingController? penaltyReasonTextController;
  String? Function(BuildContext, String?)? penaltyReasonTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    run1MinFocusNode?.dispose();
    run1MinTextController?.dispose();

    run1SegFocusNode?.dispose();
    run1SegTextController?.dispose();

    skiMinFocusNode?.dispose();
    skiMinTextController?.dispose();

    skiSegFocusNode?.dispose();
    skiSegTextController?.dispose();

    run2MinFocusNode?.dispose();
    run2MinTextController?.dispose();

    run2SegFocusNode?.dispose();
    run2SegTextController?.dispose();

    pushMinFocusNode?.dispose();
    pushMinTextController?.dispose();

    pushSegFocusNode?.dispose();
    pushSegTextController?.dispose();

    run3MinFocusNode?.dispose();
    run3MinTextController?.dispose();

    run3SegFocusNode?.dispose();
    run3SegTextController?.dispose();

    pullMinFocusNode?.dispose();
    pullMinTextController?.dispose();

    pullSegFocusNode?.dispose();
    pullSegTextController?.dispose();

    run4MinFocusNode?.dispose();
    run4MinTextController?.dispose();

    run4SegFocusNode?.dispose();
    run4SegTextController?.dispose();

    burpeeMinFocusNode?.dispose();
    burpeeMinTextController?.dispose();

    burpeeSegFocusNode?.dispose();
    burpeeSegTextController?.dispose();

    run5MinFocusNode?.dispose();
    run5MinTextController?.dispose();

    run5SegFocusNode?.dispose();
    run5SegTextController?.dispose();

    rowMinFocusNode?.dispose();
    rowMinTextController?.dispose();

    rowSegFocusNode?.dispose();
    rowSegTextController?.dispose();

    run6MinFocusNode?.dispose();
    run6MinTextController?.dispose();

    run6SegFocusNode?.dispose();
    run6SegTextController?.dispose();

    farmerMinFocusNode?.dispose();
    farmerMinTextController?.dispose();

    farmerSegFocusNode?.dispose();
    farmerSegTextController?.dispose();

    run7MinFocusNode?.dispose();
    run7MinTextController?.dispose();

    run7SegFocusNode?.dispose();
    run7SegTextController?.dispose();

    lungesMinFocusNode?.dispose();
    lungesMinTextController?.dispose();

    lungesSegFocusNode?.dispose();
    lungesSegTextController?.dispose();

    run8MinFocusNode?.dispose();
    run8MinTextController?.dispose();

    run8SegFocusNode?.dispose();
    run8SegTextController?.dispose();

    wallBallMinFocusNode?.dispose();
    wallBallMinTextController?.dispose();

    wallBallSegFocusNode?.dispose();
    wallBallSegTextController?.dispose();

    penaltyMinFocusNode?.dispose();
    penaltyMinTextController?.dispose();

    penaltySegFocusNode?.dispose();
    penaltySegTextController?.dispose();

    penaltyReasonFocusNode?.dispose();
    penaltyReasonTextController?.dispose();
  }
}
