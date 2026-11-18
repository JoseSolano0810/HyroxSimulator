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

  // "tiempo_total_carrera_ms" field.
  int? _tiempoTotalCarreraMs;
  int get tiempoTotalCarreraMs => _tiempoTotalCarreraMs ?? 0;
  bool hasTiempoTotalCarreraMs() => _tiempoTotalCarreraMs != null;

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

  // "tiempo_total_hyrox_ms" field.
  int? _tiempoTotalHyroxMs;
  int get tiempoTotalHyroxMs => _tiempoTotalHyroxMs ?? 0;
  bool hasTiempoTotalHyroxMs() => _tiempoTotalHyroxMs != null;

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

  void _initializeFields() {
    _eventoRef = snapshotData['evento_ref'] as DocumentReference?;
    _usuarioRef = snapshotData['usuario_ref'] as DocumentReference?;
    _tiempoTotalCarreraMs =
        castToType<int>(snapshotData['tiempo_total_carrera_ms']);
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
    _tiempoTotalHyroxMs =
        castToType<int>(snapshotData['tiempo_total_hyrox_ms']);
    _tiempoPenalizacionMs =
        castToType<int>(snapshotData['tiempo_penalizacion_ms']);
    _descripcionPenalizacion =
        snapshotData['descripcion_penalizacion'] as String?;
    _tiempoFinalMs = castToType<int>(snapshotData['tiempo_final_ms']);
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
  int? tiempoTotalCarreraMs,
  int? tiempoSkiErgMs,
  int? tiempoSledPushMs,
  int? tiempoSledPullMs,
  int? tiempoBurpeeBroadJumpsMs,
  int? tiempoRowingMs,
  int? tiempoFarmersCarryMs,
  int? tiempoLungesMs,
  int? tiempoWallBallsMs,
  int? tiempoTotalHyroxMs,
  int? tiempoPenalizacionMs,
  String? descripcionPenalizacion,
  int? tiempoFinalMs,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'evento_ref': eventoRef,
      'usuario_ref': usuarioRef,
      'tiempo_total_carrera_ms': tiempoTotalCarreraMs,
      'tiempo_ski_erg_ms': tiempoSkiErgMs,
      'tiempo_sled_push_ms': tiempoSledPushMs,
      'tiempo_sled_pull_ms': tiempoSledPullMs,
      'tiempo_burpee_broad_jumps_ms': tiempoBurpeeBroadJumpsMs,
      'tiempo_rowing_ms': tiempoRowingMs,
      'tiempo_farmers_carry_ms': tiempoFarmersCarryMs,
      'tiempo_lunges_ms': tiempoLungesMs,
      'tiempo_wall_balls_ms': tiempoWallBallsMs,
      'tiempo_total_hyrox_ms': tiempoTotalHyroxMs,
      'tiempo_penalizacion_ms': tiempoPenalizacionMs,
      'descripcion_penalizacion': descripcionPenalizacion,
      'tiempo_final_ms': tiempoFinalMs,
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
        e1?.tiempoTotalCarreraMs == e2?.tiempoTotalCarreraMs &&
        e1?.tiempoSkiErgMs == e2?.tiempoSkiErgMs &&
        e1?.tiempoSledPushMs == e2?.tiempoSledPushMs &&
        e1?.tiempoSledPullMs == e2?.tiempoSledPullMs &&
        e1?.tiempoBurpeeBroadJumpsMs == e2?.tiempoBurpeeBroadJumpsMs &&
        e1?.tiempoRowingMs == e2?.tiempoRowingMs &&
        e1?.tiempoFarmersCarryMs == e2?.tiempoFarmersCarryMs &&
        e1?.tiempoLungesMs == e2?.tiempoLungesMs &&
        e1?.tiempoWallBallsMs == e2?.tiempoWallBallsMs &&
        e1?.tiempoTotalHyroxMs == e2?.tiempoTotalHyroxMs &&
        e1?.tiempoPenalizacionMs == e2?.tiempoPenalizacionMs &&
        e1?.descripcionPenalizacion == e2?.descripcionPenalizacion &&
        e1?.tiempoFinalMs == e2?.tiempoFinalMs;
  }

  @override
  int hash(WorkoutsRecord? e) => const ListEquality().hash([
        e?.eventoRef,
        e?.usuarioRef,
        e?.tiempoTotalCarreraMs,
        e?.tiempoSkiErgMs,
        e?.tiempoSledPushMs,
        e?.tiempoSledPullMs,
        e?.tiempoBurpeeBroadJumpsMs,
        e?.tiempoRowingMs,
        e?.tiempoFarmersCarryMs,
        e?.tiempoLungesMs,
        e?.tiempoWallBallsMs,
        e?.tiempoTotalHyroxMs,
        e?.tiempoPenalizacionMs,
        e?.descripcionPenalizacion,
        e?.tiempoFinalMs
      ]);

  @override
  bool isValidKey(Object? o) => o is WorkoutsRecord;
}
