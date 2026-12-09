import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class WorkoutsRecord extends FirestoreRecord {
  WorkoutsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "evento_ref" field.
  DocumentReference? _eventoRef;
  DocumentReference? get eventoRef => _eventoRef;
  bool hasEventoRef() => _eventoRef != null;

  // "usuario_ref" field.
  DocumentReference? _usuarioRef;
  DocumentReference? get usuarioRef => _usuarioRef;
  bool hasUsuarioRef() => _usuarioRef != null;

  // "tiempo_ski_erg_ms" field.
  int? _tiempoSkiErgMs;
  int get tiempoSkiErgMs => _tiempoSkiErgMs ?? 0;
  bool hasTiempoSkiErgMs() => _tiempoSkiErgMs != null;

  // "tiempo_sled_push_ms" field.
  int? _tiempoSledPushMs;
  int get tiempoSledPushMs => _tiempoSledPushMs ?? 0;
  bool hasTiempoSledPushMs() => _tiempoSledPushMs != null;

  // "tiempo_sled_pull_ms" field.
  int? _tiempoSledPullMs;
  int get tiempoSledPullMs => _tiempoSledPullMs ?? 0;
  bool hasTiempoSledPullMs() => _tiempoSledPullMs != null;

  // "tiempo_burpee_broad_jumps_ms" field.
  int? _tiempoBurpeeBroadJumpsMs;
  int get tiempoBurpeeBroadJumpsMs => _tiempoBurpeeBroadJumpsMs ?? 0;
  bool hasTiempoBurpeeBroadJumpsMs() => _tiempoBurpeeBroadJumpsMs != null;

  // "tiempo_rowing_ms" field.
  int? _tiempoRowingMs;
  int get tiempoRowingMs => _tiempoRowingMs ?? 0;
  bool hasTiempoRowingMs() => _tiempoRowingMs != null;

  // "tiempo_farmers_carry_ms" field.
  int? _tiempoFarmersCarryMs;
  int get tiempoFarmersCarryMs => _tiempoFarmersCarryMs ?? 0;
  bool hasTiempoFarmersCarryMs() => _tiempoFarmersCarryMs != null;

  // "tiempo_lunges_ms" field.
  int? _tiempoLungesMs;
  int get tiempoLungesMs => _tiempoLungesMs ?? 0;
  bool hasTiempoLungesMs() => _tiempoLungesMs != null;

  // "tiempo_wall_balls_ms" field.
  int? _tiempoWallBallsMs;
  int get tiempoWallBallsMs => _tiempoWallBallsMs ?? 0;
  bool hasTiempoWallBallsMs() => _tiempoWallBallsMs != null;

  // "tiempo_penalizacion_ms" field.
  int? _tiempoPenalizacionMs;
  int get tiempoPenalizacionMs => _tiempoPenalizacionMs ?? 0;
  bool hasTiempoPenalizacionMs() => _tiempoPenalizacionMs != null;

  // "descripcion_penalizacion" field.
  String? _descripcionPenalizacion;
  String get descripcionPenalizacion => _descripcionPenalizacion ?? '';
  bool hasDescripcionPenalizacion() => _descripcionPenalizacion != null;

  // "tiempo_final_ms" field.
  int? _tiempoFinalMs;
  int get tiempoFinalMs => _tiempoFinalMs ?? 0;
  bool hasTiempoFinalMs() => _tiempoFinalMs != null;

  // "tiempo_run1_ms" field.
  int? _tiempoRun1Ms;
  int get tiempoRun1Ms => _tiempoRun1Ms ?? 0;
  bool hasTiempoRun1Ms() => _tiempoRun1Ms != null;

  // "tiempo_run2_ms" field.
  int? _tiempoRun2Ms;
  int get tiempoRun2Ms => _tiempoRun2Ms ?? 0;
  bool hasTiempoRun2Ms() => _tiempoRun2Ms != null;

  // "tiempo_run3_ms" field.
  int? _tiempoRun3Ms;
  int get tiempoRun3Ms => _tiempoRun3Ms ?? 0;
  bool hasTiempoRun3Ms() => _tiempoRun3Ms != null;

  // "tiempo_run4_ms" field.
  int? _tiempoRun4Ms;
  int get tiempoRun4Ms => _tiempoRun4Ms ?? 0;
  bool hasTiempoRun4Ms() => _tiempoRun4Ms != null;

  // "tiempo_run5_ms" field.
  int? _tiempoRun5Ms;
  int get tiempoRun5Ms => _tiempoRun5Ms ?? 0;
  bool hasTiempoRun5Ms() => _tiempoRun5Ms != null;

  // "tiempo_run6_ms" field.
  int? _tiempoRun6Ms;
  int get tiempoRun6Ms => _tiempoRun6Ms ?? 0;
  bool hasTiempoRun6Ms() => _tiempoRun6Ms != null;

  // "tiempo_run7_ms" field.
  int? _tiempoRun7Ms;
  int get tiempoRun7Ms => _tiempoRun7Ms ?? 0;
  bool hasTiempoRun7Ms() => _tiempoRun7Ms != null;

  // "tiempo_run8_ms" field.
  int? _tiempoRun8Ms;
  int get tiempoRun8Ms => _tiempoRun8Ms ?? 0;
  bool hasTiempoRun8Ms() => _tiempoRun8Ms != null;

  // "nombre_atleta" field.
  String? _nombreAtleta;
  String get nombreAtleta => _nombreAtleta ?? '';
  bool hasNombreAtleta() => _nombreAtleta != null;

  // "nombre_pareja" field.
  String? _nombrePareja;
  String get nombrePareja => _nombrePareja ?? '';
  bool hasNombrePareja() => _nombrePareja != null;

  // "categoria" field.
  String? _categoria;
  String get categoria => _categoria ?? '';
  bool hasCategoria() => _categoria != null;

  void _initializeFields() {
    _eventoRef = snapshotData['evento_ref'] as DocumentReference?;
    _usuarioRef = snapshotData['usuario_ref'] as DocumentReference?;
    _tiempoSkiErgMs = castToType<int>(snapshotData['tiempo_ski_erg_ms']);
    _tiempoSledPushMs = castToType<int>(snapshotData['tiempo_sled_push_ms']);
    _tiempoSledPullMs = castToType<int>(snapshotData['tiempo_sled_pull_ms']);
    _tiempoBurpeeBroadJumpsMs =
        castToType<int>(snapshotData['tiempo_burpee_broad_jumps_ms']);
    _tiempoRowingMs = castToType<int>(snapshotData['tiempo_rowing_ms']);
    _tiempoFarmersCarryMs =
        castToType<int>(snapshotData['tiempo_farmers_carry_ms']);
    _tiempoLungesMs = castToType<int>(snapshotData['tiempo_lunges_ms']);
    _tiempoWallBallsMs = castToType<int>(snapshotData['tiempo_wall_balls_ms']);
    _tiempoPenalizacionMs =
        castToType<int>(snapshotData['tiempo_penalizacion_ms']);
    _descripcionPenalizacion =
        snapshotData['descripcion_penalizacion'] as String?;
    _tiempoFinalMs = castToType<int>(snapshotData['tiempo_final_ms']);
    _tiempoRun1Ms = castToType<int>(snapshotData['tiempo_run1_ms']);
    _tiempoRun2Ms = castToType<int>(snapshotData['tiempo_run2_ms']);
    _tiempoRun3Ms = castToType<int>(snapshotData['tiempo_run3_ms']);
    _tiempoRun4Ms = castToType<int>(snapshotData['tiempo_run4_ms']);
    _tiempoRun5Ms = castToType<int>(snapshotData['tiempo_run5_ms']);
    _tiempoRun6Ms = castToType<int>(snapshotData['tiempo_run6_ms']);
    _tiempoRun7Ms = castToType<int>(snapshotData['tiempo_run7_ms']);
    _tiempoRun8Ms = castToType<int>(snapshotData['tiempo_run8_ms']);
    _nombreAtleta = snapshotData['nombre_atleta'] as String?;
    _nombrePareja = snapshotData['nombre_pareja'] as String?;
    _categoria = snapshotData['categoria'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('workouts');

  static Stream<WorkoutsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => WorkoutsRecord.fromSnapshot(s));

  static Future<WorkoutsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => WorkoutsRecord.fromSnapshot(s));

  static WorkoutsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      WorkoutsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static WorkoutsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      WorkoutsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'WorkoutsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is WorkoutsRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createWorkoutsRecordData({
  DocumentReference? eventoRef,
  DocumentReference? usuarioRef,
  int? tiempoSkiErgMs,
  int? tiempoSledPushMs,
  int? tiempoSledPullMs,
  int? tiempoBurpeeBroadJumpsMs,
  int? tiempoRowingMs,
  int? tiempoFarmersCarryMs,
  int? tiempoLungesMs,
  int? tiempoWallBallsMs,
  int? tiempoPenalizacionMs,
  String? descripcionPenalizacion,
  int? tiempoFinalMs,
  int? tiempoRun1Ms,
  int? tiempoRun2Ms,
  int? tiempoRun3Ms,
  int? tiempoRun4Ms,
  int? tiempoRun5Ms,
  int? tiempoRun6Ms,
  int? tiempoRun7Ms,
  int? tiempoRun8Ms,
  String? nombreAtleta,
  String? nombrePareja,
  String? categoria,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'evento_ref': eventoRef,
      'usuario_ref': usuarioRef,
      'tiempo_ski_erg_ms': tiempoSkiErgMs,
      'tiempo_sled_push_ms': tiempoSledPushMs,
      'tiempo_sled_pull_ms': tiempoSledPullMs,
      'tiempo_burpee_broad_jumps_ms': tiempoBurpeeBroadJumpsMs,
      'tiempo_rowing_ms': tiempoRowingMs,
      'tiempo_farmers_carry_ms': tiempoFarmersCarryMs,
      'tiempo_lunges_ms': tiempoLungesMs,
      'tiempo_wall_balls_ms': tiempoWallBallsMs,
      'tiempo_penalizacion_ms': tiempoPenalizacionMs,
      'descripcion_penalizacion': descripcionPenalizacion,
      'tiempo_final_ms': tiempoFinalMs,
      'tiempo_run1_ms': tiempoRun1Ms,
      'tiempo_run2_ms': tiempoRun2Ms,
      'tiempo_run3_ms': tiempoRun3Ms,
      'tiempo_run4_ms': tiempoRun4Ms,
      'tiempo_run5_ms': tiempoRun5Ms,
      'tiempo_run6_ms': tiempoRun6Ms,
      'tiempo_run7_ms': tiempoRun7Ms,
      'tiempo_run8_ms': tiempoRun8Ms,
      'nombre_atleta': nombreAtleta,
      'nombre_pareja': nombrePareja,
      'categoria': categoria,
    }.withoutNulls,
  );

  return firestoreData;
}

class WorkoutsRecordDocumentEquality implements Equality<WorkoutsRecord> {
  const WorkoutsRecordDocumentEquality();

  @override
  bool equals(WorkoutsRecord? e1, WorkoutsRecord? e2) {
    return e1?.eventoRef == e2?.eventoRef &&
        e1?.usuarioRef == e2?.usuarioRef &&
        e1?.tiempoSkiErgMs == e2?.tiempoSkiErgMs &&
        e1?.tiempoSledPushMs == e2?.tiempoSledPushMs &&
        e1?.tiempoSledPullMs == e2?.tiempoSledPullMs &&
        e1?.tiempoBurpeeBroadJumpsMs == e2?.tiempoBurpeeBroadJumpsMs &&
        e1?.tiempoRowingMs == e2?.tiempoRowingMs &&
        e1?.tiempoFarmersCarryMs == e2?.tiempoFarmersCarryMs &&
        e1?.tiempoLungesMs == e2?.tiempoLungesMs &&
        e1?.tiempoWallBallsMs == e2?.tiempoWallBallsMs &&
        e1?.tiempoPenalizacionMs == e2?.tiempoPenalizacionMs &&
        e1?.descripcionPenalizacion == e2?.descripcionPenalizacion &&
        e1?.tiempoFinalMs == e2?.tiempoFinalMs &&
        e1?.tiempoRun1Ms == e2?.tiempoRun1Ms &&
        e1?.tiempoRun2Ms == e2?.tiempoRun2Ms &&
        e1?.tiempoRun3Ms == e2?.tiempoRun3Ms &&
        e1?.tiempoRun4Ms == e2?.tiempoRun4Ms &&
        e1?.tiempoRun5Ms == e2?.tiempoRun5Ms &&
        e1?.tiempoRun6Ms == e2?.tiempoRun6Ms &&
        e1?.tiempoRun7Ms == e2?.tiempoRun7Ms &&
        e1?.tiempoRun8Ms == e2?.tiempoRun8Ms &&
        e1?.nombreAtleta == e2?.nombreAtleta &&
        e1?.nombrePareja == e2?.nombrePareja &&
        e1?.categoria == e2?.categoria;
  }

  @override
  int hash(WorkoutsRecord? e) => const ListEquality().hash([
        e?.eventoRef,
        e?.usuarioRef,
        e?.tiempoSkiErgMs,
        e?.tiempoSledPushMs,
        e?.tiempoSledPullMs,
        e?.tiempoBurpeeBroadJumpsMs,
        e?.tiempoRowingMs,
        e?.tiempoFarmersCarryMs,
        e?.tiempoLungesMs,
        e?.tiempoWallBallsMs,
        e?.tiempoPenalizacionMs,
        e?.descripcionPenalizacion,
        e?.tiempoFinalMs,
        e?.tiempoRun1Ms,
        e?.tiempoRun2Ms,
        e?.tiempoRun3Ms,
        e?.tiempoRun4Ms,
        e?.tiempoRun5Ms,
        e?.tiempoRun6Ms,
        e?.tiempoRun7Ms,
        e?.tiempoRun8Ms,
        e?.nombreAtleta,
        e?.nombrePareja,
        e?.categoria
      ]);

  @override
  bool isValidKey(Object? o) => o is WorkoutsRecord;
}
